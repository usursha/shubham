USE [OPS360]
GO

/****** Object:  StoredProcedure [dbo].[sp_GetIncentiveByMonthforCm]    Script Date: 11-06-2025 13:05:33 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_GetIncentiveByMonthforCm]
    @user_login_id VARCHAR(100) = NULL,
    @sort_id INT = 1,
    @report_type INT = 0
AS
BEGIN
    SET NOCOUNT ON;
    
    IF @report_type = 0
    BEGIN
        -- Result Set 1: Financial Year Summary
        SELECT     
            ROW_NUMBER() OVER(ORDER BY     
                CASE     
                    WHEN MONTH(ami.month) >= 4 THEN     
                        CAST(YEAR(ami.month) AS VARCHAR) + '-' + CAST(YEAR(ami.month) + 1 AS VARCHAR)    
                    ELSE     
                        CAST(YEAR(ami.month) - 1 AS VARCHAR) + '-' + CAST(YEAR(ami.month) AS VARCHAR)    
                END    
            ) AS year_id,    
            CASE     
                WHEN MONTH(ami.month) >= 4 THEN     
                    CAST(YEAR(ami.month) AS VARCHAR) + '-' + CAST(YEAR(ami.month) + 1 AS VARCHAR)    
                ELSE     
                    CAST(YEAR(ami.month) - 1 AS VARCHAR) + '-' + CAST(YEAR(ami.month) AS VARCHAR)    
                END AS financial_year,    
            SUM(ami.incentive_amount) AS total_incentive_amount   
			--FORMAT(SUM(ami.incentive_amount), '#,0') AS total_incentive_amount
        FROM ref_atmceo_monthly_incentive ami    
        WHERE ami.user_login_id = @user_login_id
        GROUP BY     
            CASE     
                WHEN MONTH(ami.month) >= 4 THEN     
                    CAST(YEAR(ami.month) AS VARCHAR) + '-' + CAST(YEAR(ami.month) + 1 AS VARCHAR)    
                ELSE     
                    CAST(YEAR(ami.month) - 1 AS VARCHAR) + '-' + CAST(YEAR(ami.month) AS VARCHAR)    
            END    
        ORDER BY financial_year;

        -- Result Set 2: Min Target and Max Achieved
        SELECT 
            MIN(0) AS min_achieved,
           -- MAX(achieved) AS max_achieved 
		    200 AS max_achieved
        FROM ref_atmceo_monthly_incentive WHERE user_login_id = @user_login_id;
        
        -- Result Set 3: User sorting 1) high-low  2) low to high 
        SELECT 1 AS sort_id, 'Target (High to Low)' AS filter_data
        UNION ALL
        SELECT 2 AS sort_id, 'Target (Low to high)' AS filter_data;
        
        -- Result Set 4: User Incentives with updated logic
        DECLARE @scm_id VARCHAR(100);
        
        -- Set the scm_id based on the user_login_id
        SET @scm_id = (
            SELECT DISTINCT scm_user_id 
            FROM atm_ce_mapping WITH (NOLOCK) 
            WHERE cm_user_id = @user_login_id
        );
        
        -- Start the CTE with a semicolon
        ;WITH RankedData AS (
            SELECT 
                FORMAT(A.[month], 'yyyy') AS [year],
                FORMAT(A.[month], 'MMMM') AS [month],
                A.user_display_name,
                DENSE_RANK() OVER (PARTITION BY FORMAT(A.[month], 'yyyy-MM') ORDER BY A.[rank] DESC) AS scm_rank_waise,
                A.[rank],
                A.achieved,
                A.[target],
                A.user_login_id,
                A.incentive_amount, 
                FORMAT(A.[month], 'yyyy-MM') AS month_key,
                CAST(FORMAT(A.[month], 'yyyy-MM') + '-01' AS DATE) AS month_date
            FROM (
                SELECT DISTINCT 
                    RAMI.user_display_name, 
                    RAMI.[rank],
                    RAMI.[month],
                    RAMI.[achieved],
                    RAMI.[target],
                    RAMI.user_login_id,
                    RAMI.incentive_amount 
                FROM 
                    ref_atmceo_monthly_incentive RAMI WITH (NOLOCK)
                JOIN 
                    atm_ce_mapping ACM WITH (NOLOCK) 
                    ON ACM.cm_user_id = RAMI.user_login_id
                WHERE 
                    ACM.scm_user_id = @scm_id
            ) A
        ),
        MonthComparison AS (
            SELECT 
                curr.[year],
                curr.[month],
                curr.user_display_name,
                curr.scm_rank_waise,
                curr.month_key,
                curr.month_date,
                curr.[rank] AS all_india_rank,
                curr.[achieved],
                curr.[target],
                curr.user_login_id,
                curr.incentive_amount, 
                COALESCE(prev.scm_rank_waise, (
                    SELECT TOP 1 scm_rank_waise 
                    FROM RankedData prev_r 
                    WHERE prev_r.month_key < curr.month_key 
                    AND prev_r.user_display_name = curr.user_display_name 
                    ORDER BY prev_r.month_key DESC
                )) AS previous_month_scm_rank_waise,
                CASE 
                    WHEN prev.scm_rank_waise IS NOT NULL 
                    THEN prev.scm_rank_waise - curr.scm_rank_waise
                    ELSE NULL
                END AS scm_rank_difference
            FROM RankedData curr
            LEFT JOIN RankedData prev
                ON curr.user_display_name = prev.user_display_name
                AND prev.month_key = (
                    SELECT MAX(month_key) 
                    FROM RankedData 
                    WHERE month_key < curr.month_key 
                    AND user_display_name = curr.user_display_name
                )
        )
        
        SELECT 
            [year],
            [month],
            scm_rank_waise,
            scm_rank_difference,
            all_india_rank,
            --CAST(achieved AS varchar) + '/' + CAST([target] AS varchar) AS achieved_target,
			target,
			achieved,
            (achieved - [target]) AS diff_achieved_target,
            user_login_id,
            month_key,
            incentive_amount 

        INTO #TEMP
        FROM MonthComparison
        ORDER BY year DESC, month_key DESC, user_display_name;
        
        SELECT * FROM #TEMP WITH(NOLOCK) WHERE user_login_id = @user_login_id ORDER BY month_key DESC;
        DROP TABLE #TEMP;
        
        RETURN;
    END
    ---------------------------------------------------------------------------------------------------REPORT 1
END
GO

