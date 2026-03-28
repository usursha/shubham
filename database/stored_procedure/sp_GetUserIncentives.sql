USE [OPS360]
GO

/****** Object:  StoredProcedure [dbo].[sp_GetUserIncentives]    Script Date: 11-06-2025 13:04:45 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_GetUserIncentives]
    @user_login_id VARCHAR(100),
    @year_id INT = NULL,
    @min_achieved INT = NULL, -- Renamed from @min_target for clarity
    @max_achieved INT = NULL,
    @sort_id INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Declare variables for financial year filtering
    DECLARE @financial_year VARCHAR(20) = NULL;
    DECLARE @scm_id VARCHAR(100);
    DECLARE @actual_min_achieved INT;
    DECLARE @actual_max_achieved INT;
    DECLARE @actual_sort_id INT;
    
    -- Set the scm_id based on the user_login_id
    SET @scm_id = (
        SELECT DISTINCT scm_user_id 
        FROM atm_ce_mapping WITH (NOLOCK) 
        WHERE cm_user_id = @user_login_id
    );
    
    -- Determine the actual min achieved if NULL
    IF @min_achieved IS NULL
    BEGIN
        SELECT @actual_min_achieved = MIN(achieved)
        FROM ref_atmceo_monthly_incentive 
        WHERE user_login_id = @user_login_id;
        
        -- If still NULL (no records), default to 0
        IF @actual_min_achieved IS NULL
            SET @actual_min_achieved = 0;
    END
    ELSE
    BEGIN
        SET @actual_min_achieved = @min_achieved;
    END
    
    -- Determine the actual max achieved if NULL
    IF @max_achieved IS NULL
    BEGIN
        SELECT @actual_max_achieved = MAX(achieved)
        FROM ref_atmceo_monthly_incentive 
        WHERE user_login_id = @user_login_id;
        
        -- If still NULL (no records), use a large number
        IF @actual_max_achieved IS NULL
            SET @actual_max_achieved = 999999;
    END
    ELSE
    BEGIN
        SET @actual_max_achieved = @max_achieved;
    END
    
    -- Determine the actual sort_id if NULL
    IF @sort_id IS NULL OR (@sort_id <> 1 AND @sort_id <> 2)
        SET @actual_sort_id = 1; -- Default to high to low
    ELSE
        SET @actual_sort_id = @sort_id;
    
    -- Get the available financial years and their IDs
    CREATE TABLE #FinancialYears (
        year_id INT IDENTITY(1,1),
        financial_year VARCHAR(20)
    );
    
    INSERT INTO #FinancialYears (financial_year)
    SELECT DISTINCT
        CASE     
            WHEN MONTH(ami.month) >= 4 THEN     
                CAST(YEAR(ami.month) AS VARCHAR) + '-' + CAST(YEAR(ami.month) + 1 AS VARCHAR)    
            ELSE     
                CAST(YEAR(ami.month) - 1 AS VARCHAR) + '-' + CAST(YEAR(ami.month) AS VARCHAR)    
        END AS financial_year
    FROM ref_atmceo_monthly_incentive ami    
    WHERE ami.user_login_id = @user_login_id
    ORDER BY financial_year;
    
    -- Get the financial year based on year_id if provided
    IF @year_id IS NOT NULL
    BEGIN
        SELECT @financial_year = financial_year
        FROM #FinancialYears
        WHERE year_id = @year_id;
    END
    
    -- Create a temp table to store the unique data
    CREATE TABLE #UniqueMonthlyData (
        year VARCHAR(4),
        month VARCHAR(20),
        scm_rank_waise INT,
        scm_rank_difference INT,
        all_india_rank INT,
        target INT,
        achieved INT,
        diff_achieved_target INT,
        user_login_id VARCHAR(100),
        month_key VARCHAR(20),
        incentive_amount DECIMAL(18,2),
        financial_year VARCHAR(20),
        sort_date DATE
    );
    
    -- Insert filtered and de-duplicated data into temp table
    ;WITH FilteredData AS (
        SELECT
            RAMI.user_display_name,
            RAMI.[rank],
            RAMI.[month],
            RAMI.[achieved],
            RAMI.[target],
            RAMI.user_login_id,
            RAMI.incentive_amount,
            CASE     
                WHEN MONTH(RAMI.[month]) >= 4 THEN     
                    CAST(YEAR(RAMI.[month]) AS VARCHAR) + '-' + CAST(YEAR(RAMI.[month]) + 1 AS VARCHAR)    
                ELSE     
                    CAST(YEAR(RAMI.[month]) - 1 AS VARCHAR) + '-' + CAST(YEAR(RAMI.[month]) AS VARCHAR)    
            END AS financial_year,
            FORMAT(RAMI.[month], 'yyyy-MM') AS month_key,
            -- Add row number to identify duplicates
            ROW_NUMBER() OVER (
                PARTITION BY 
                    FORMAT(RAMI.[month], 'yyyy-MM'),
                    RAMI.user_login_id
                ORDER BY RAMI.[month]
            ) AS row_num
        FROM 
            ref_atmceo_monthly_incentive RAMI WITH (NOLOCK)
        WHERE 
            RAMI.user_login_id = @user_login_id
            AND RAMI.achieved >= @actual_min_achieved -- Using achieved column with min_achieved parameter
            AND RAMI.achieved <= @actual_max_achieved
            AND (@financial_year IS NULL OR 
                CASE     
                    WHEN MONTH(RAMI.[month]) >= 4 THEN     
                        CAST(YEAR(RAMI.[month]) AS VARCHAR) + '-' + CAST(YEAR(RAMI.[month]) + 1 AS VARCHAR)    
                    ELSE     
                        CAST(YEAR(RAMI.[month]) - 1 AS VARCHAR) + '-' + CAST(YEAR(RAMI.[month]) AS VARCHAR)    
                END = @financial_year)
    ),
    UniqueData AS (
        SELECT
            FORMAT(fd.[month], 'yyyy') AS [year],
            FORMAT(fd.[month], 'MMMM') AS [month],
            fd.user_display_name,
            fd.[rank] AS all_india_rank,
            fd.[achieved],
            fd.[target],
            fd.user_login_id,
            fd.incentive_amount,
            fd.month_key,
            fd.financial_year,
            fd.[month] AS sort_date,
            -- Get SCM rank (using default of 0 if not found)
            ISNULL((
                SELECT TOP 1 DENSE_RANK() OVER (PARTITION BY FORMAT(RAMI.[month], 'yyyy-MM') ORDER BY RAMI.[rank] DESC)
                FROM ref_atmceo_monthly_incentive RAMI WITH (NOLOCK)
                JOIN atm_ce_mapping ACM WITH (NOLOCK) 
                ON ACM.cm_user_id = RAMI.user_login_id
                WHERE 
                    ACM.scm_user_id = @scm_id
                    AND FORMAT(RAMI.[month], 'yyyy-MM') = fd.month_key
                    AND RAMI.user_login_id = fd.user_login_id
            ), 0) AS scm_rank_waise
        FROM FilteredData fd
        WHERE fd.row_num = 1 -- Only select the first occurrence for each month/user
    )
    
    -- Insert into temp table
    INSERT INTO #UniqueMonthlyData (
        year, month, scm_rank_waise, all_india_rank,
        target, achieved, diff_achieved_target,
        user_login_id, month_key, incentive_amount, financial_year, sort_date
    )
    SELECT 
        ud.[year],
        ud.[month],
        ud.scm_rank_waise,
        ud.all_india_rank,
        ud.[target],
        ud.[achieved],
        (ud.[achieved] - ud.[target]) AS diff_achieved_target,
        ud.user_login_id,
        ud.month_key,
        ud.incentive_amount,
        ud.financial_year,
        ud.sort_date
    FROM UniqueData ud;
    
    -- Calculate and update the scm_rank_difference
    -- First, create a table of previous months
    WITH PrevMonths AS (
        SELECT 
            t1.month_key,
            t1.user_login_id,
            t1.scm_rank_waise,
            (
                SELECT TOP 1 t2.month_key
                FROM #UniqueMonthlyData t2
                WHERE 
                    t2.user_login_id = t1.user_login_id
                    AND t2.month_key < t1.month_key
                ORDER BY t2.month_key DESC
            ) AS prev_month_key
        FROM #UniqueMonthlyData t1
    )
    
    -- Update rank difference
    UPDATE t
    SET scm_rank_difference = prev.scm_rank_waise - t.scm_rank_waise
    FROM #UniqueMonthlyData t
    JOIN PrevMonths pm ON t.month_key = pm.month_key AND t.user_login_id = pm.user_login_id
    JOIN #UniqueMonthlyData prev ON prev.month_key = pm.prev_month_key AND prev.user_login_id = pm.user_login_id
    WHERE pm.prev_month_key IS NOT NULL;
    
    -- Return the final result with the requested sort order
    IF @actual_sort_id = 1
    BEGIN
        -- Target (High to Low)
        SELECT 
            year, month, scm_rank_waise, scm_rank_difference, 
            all_india_rank, target, achieved, diff_achieved_target,
            user_login_id, month_key,
	--FORMAT(CAST(incentive_amount AS INT), '#,0')  AS incentive_amount,
			incentive_amount,
			financial_year
        FROM #UniqueMonthlyData
        -- First by target descending, then by achieved descending
        ORDER BY 
            target DESC, 
            achieved DESC,
            sort_date DESC; -- Most recent first
    END
    ELSE
    BEGIN
        -- Target (Low to High)
        SELECT 
            year, month, scm_rank_waise, scm_rank_difference, 
            all_india_rank, target, achieved, diff_achieved_target,
            user_login_id, month_key,
			--FORMAT(CAST(incentive_amount AS INT), '#,0')  AS incentive_amount,
			incentive_amount, 
			financial_year
        FROM #UniqueMonthlyData
        -- First by target ascending, then by achieved ascending
        ORDER BY 
            target ASC, 
            achieved ASC,
            sort_date ASC; -- Oldest first
    END
    
    -- Clean up
    DROP TABLE #UniqueMonthlyData;
    DROP TABLE #FinancialYears;
END
GO

