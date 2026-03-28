--exec usp_team_leaderboard_rank 'nitin.waghmare','Feb 2025',2,0,120
--exec usp_team_leaderboard_rank 'nitin.waghmare','MAR 2025',2,0,200 
ALTER PROCEDURE usp_team_leaderboard_rank      
(      
     
    @user_id VARCHAR(100),      
    @paramMonthYear VARCHAR(100),    
 @sort_type VARCHAR(100),    
 @target_achieved_min int,    
 @target_achieved_max int    
)      
AS      
BEGIN      
    
 DECLARE @RoleCode VARCHAR(10)      
 DECLARE @OrderBy NVARCHAR(4);    
 DECLARE @SQL  NVARCHAR(MAX);    
    
    -- Determine sorting order (Default: ASC)    
    SET @OrderBy = CASE     
        WHEN @sort_type = '1' THEN 'ASC'     
        WHEN @sort_type = '2' THEN 'DESC'     
        ELSE 'ASC' -- Default case (Low to High)    
    END;    
    
  SELECT      
   @RoleCode =rm.RoleCode      
  FROM      
   user_mast (NOLOCK) um      
  INNER JOIN role_mast (NOLOCK) rm ON um.iRole = rm.iRole      
  WHERE      
   um.username = @user_id    
    
    -- Convert 'MMM yyyy' to 'yyyy-MM'    
    DECLARE @paramMonthYearConverted VARCHAR(100);    
    SET @paramMonthYearConverted = FORMAT(CAST('01 ' + @paramMonthYear AS DATE), 'yyyy-MM');    
    
 SELECT [rank], user_login_id     
  INTO #temp     
  FROM ref_atmceo_monthly_incentive WITH (NOLOCK)     
  WHERE DATEADD(MONTH, +1, CAST([month] AS DATE)) = @paramMonthYearConverted + '-01';    
    
 IF @RoleCode = 'CM'      
 BEGIN    
  -- Dynamic SQL for CM (Sorting applied dynamically)    
     
  SET @SQL = N'
            ;WITH BaseCurrent AS (
                SELECT DISTINCT
                    UM.username,
                    user_display_name,
                    RAMI.rank,
                    RAMI.achieved,
                    RAMI.target,
                    RAMI.incentive_amount,
                    RAMI.consistency_bonus_amount,
                    RAMI.total_incentive_amount,
                    UM.city AS location,
                    cm_user.full_name AS cm_fullname,
                    scm_user.full_name AS scm_fullname,
                    rcm_user.full_name AS rcm_fullname
                FROM ref_atmceo_monthly_incentive RAMI
                JOIN atm_ce_mapping ACM ON ACM.ce_user_id = RAMI.user_login_id
                JOIN user_master UM ON UM.username = ACM.ce_user_id
                LEFT JOIN user_master cm_user ON ACM.cm_user_id = cm_user.username
                LEFT JOIN user_master scm_user ON ACM.scm_user_id = scm_user.username
                LEFT JOIN user_master rcm_user ON ACM.rcm_user_id = rcm_user.username
                WHERE ACM.cm_user_id = @user_id
                    AND FORMAT(RAMI.[month], ''yyyy-MM'') = @paramMonthYearConverted
            ),
            RankedCurrent AS (
                SELECT
                    username,
                    DENSE_RANK() OVER (ORDER BY rank) AS dense_rank_current
                FROM BaseCurrent
            ),
            BasePrevious AS (
                SELECT DISTINCT
                    UM.username,
                    RAMI.rank
                FROM ref_atmceo_monthly_incentive RAMI
                JOIN atm_ce_mapping ACM ON ACM.ce_user_id = RAMI.user_login_id
                JOIN user_master UM ON UM.username = ACM.ce_user_id
                WHERE ACM.cm_user_id = @user_id
                    AND FORMAT(RAMI.[month], ''yyyy-MM'') = FORMAT(DATEADD(MONTH, -1, CAST(@paramMonthYearConverted + ''-01'' AS DATE)), ''yyyy-MM'')
            ),
            RankedPrevious AS (
                SELECT
                    username,
                    DENSE_RANK() OVER (ORDER BY rank) AS dense_rank_previous
                FROM BasePrevious
            )
            SELECT
                ROW_NUMBER() OVER (ORDER BY BC.user_display_name) AS sr_no,
                DENSE_RANK() OVER (ORDER BY BC.rank) AS [rank],
                BC.user_display_name,
                BC.username,
                ISNULL(RP.dense_rank_previous - RC.dense_rank_current, 0) AS diff_previous_rank,
                BC.rank AS all_india_rank,
                BC.achieved,
                BC.target,
                (BC.achieved - BC.target) AS diff_achieved_target,
                BC.incentive_amount,
                BC.consistency_bonus_amount AS consistency_bonus,
                BC.total_incentive_amount AS reward,
                BC.location,
                BC.cm_fullname,
                BC.scm_fullname,
                BC.rcm_fullname,
                ''Nand Kishor Gupta'' AS national_head
            FROM BaseCurrent BC
            LEFT JOIN RankedCurrent RC ON BC.username = RC.username
            LEFT JOIN RankedPrevious RP ON BC.username = RP.username
            WHERE (@target_achieved_min IS NULL OR BC.achieved >= @target_achieved_min)
                AND (@target_achieved_max IS NULL OR BC.achieved <= @target_achieved_max)
            ORDER BY [rank] ' + @OrderBy;
    
    
   EXEC sp_executesql @SQL,     
            N'@user_id VARCHAR(100), @paramMonthYearConverted VARCHAR(100), @target_achieved_min INT, @target_achieved_max INT',    
            @user_id, @paramMonthYearConverted, @target_achieved_min, @target_achieved_max;    
  --DROP TABLE #temp;      
 END    
    
 IF @RoleCode = 'CE'      
 BEGIN
    ;WITH BaseCurrent AS (
        SELECT DISTINCT
            UM.username,
            user_display_name,
            RAMI.rank,
            RAMI.achieved,
            RAMI.target,
            RAMI.incentive_amount,
            RAMI.consistency_bonus_amount,
            RAMI.total_incentive_amount,
            UM.city AS location,
            cm_user.full_name AS cm_fullname,
            scm_user.full_name AS scm_fullname,
            rcm_user.full_name AS rcm_fullname
        FROM ref_atmceo_monthly_incentive RAMI WITH (NOLOCK)
        JOIN atm_ce_mapping ACM WITH (NOLOCK) ON ACM.ce_user_id = RAMI.user_login_id
        JOIN user_master UM WITH (NOLOCK) ON UM.username = ACM.ce_user_id
        LEFT JOIN user_master cm_user ON ACM.cm_user_id = cm_user.username
        LEFT JOIN user_master scm_user ON ACM.scm_user_id = scm_user.username
        LEFT JOIN user_master rcm_user ON ACM.rcm_user_id = rcm_user.username
        WHERE ACM.cm_user_id = (SELECT TOP 1 cm_user_id FROM atm_ce_mapping WHERE ce_user_id = @user_id)
          AND FORMAT(RAMI.[month], 'yyyy-MM') = @paramMonthYearConverted
    ),
    RankedCurrent AS (
        SELECT
            username,
            DENSE_RANK() OVER (ORDER BY rank) AS dense_rank_current
        FROM BaseCurrent
    ),
    BasePrevious AS (
        SELECT DISTINCT
            UM.username,
            RAMI.rank
        FROM ref_atmceo_monthly_incentive RAMI WITH (NOLOCK)
        JOIN atm_ce_mapping ACM WITH (NOLOCK) ON ACM.ce_user_id = RAMI.user_login_id
        JOIN user_master UM WITH (NOLOCK) ON UM.username = ACM.ce_user_id
        WHERE ACM.cm_user_id = (SELECT TOP 1 cm_user_id FROM atm_ce_mapping WHERE ce_user_id = @user_id)
          AND FORMAT(RAMI.[month], 'yyyy-MM') = FORMAT(DATEADD(MONTH, -1, CAST(@paramMonthYearConverted + '-01' AS DATE)), 'yyyy-MM')
    ),
    RankedPrevious AS (
        SELECT
            username,
            DENSE_RANK() OVER (ORDER BY rank) AS dense_rank_previous
        FROM BasePrevious
    )
    SELECT
        ROW_NUMBER() OVER (ORDER BY BC.user_display_name) AS sr_no,
        DENSE_RANK() OVER (ORDER BY BC.rank) AS [rank],
        BC.user_display_name,
        BC.username,
        ISNULL(RP.dense_rank_previous - RC.dense_rank_current, 0) AS diff_previous_rank,
        BC.rank AS all_india_rank,
        BC.achieved,
        BC.target,
        (BC.achieved - BC.target) AS diff_achieved_target,
        BC.incentive_amount,
        BC.consistency_bonus_amount AS consistency_bonus,
        BC.total_incentive_amount AS reward,
        BC.location,
        BC.cm_fullname,
        BC.scm_fullname,
        BC.rcm_fullname,
        'Nand Kishor Gupta' AS national_head
    FROM BaseCurrent BC
    LEFT JOIN RankedCurrent RC ON BC.username = RC.username
    LEFT JOIN RankedPrevious RP ON BC.username = RP.username
    WHERE BC.username = @user_id;
END        
 DROP TABLE #temp;    
END;  
  
  
  



