  
--exec usp_team_leaderboard_rank 'ajit.das','2025-03'  
alter   procedure usp_team_leaderboard_rank_bkp  
(  
@cm_user_id varchar(100),  
@paramMonthYear varchar(100)  
)  
as  
begin  
  
SELECT [rank], user_login_id into #temp FROM ref_atmceo_monthly_incentive WITH (NOLOCK) WHERE DATEADD(MONTH, +1, CAST([month] AS DATE)) = @paramMonthYear+'-01'  
  
select ROW_NUMBER()over(order by A.user_display_name) as sr_no,dense_RANK()over(order by A.all_india_rank) as [rank],* from(  
select distinct user_display_name,(TT.[rank] - RAMI.[rank]) AS diff_previous_rank,RAMI.[rank] as all_india_rank,CAST(achieved AS varchar) + '/' + CAST([target] AS varchar) AS achieved_target,  
(achieved - [target]) AS diff_achieved_target,incentive_amount as reward,UM.city as [location]  
from ref_atmceo_monthly_incentive RAMI with(nolock)  
join atm_ce_mapping ACM with(nolock) on ACM.ce_user_id=RAMI.user_login_id  
join user_master UM with(nolock) on UM.username=ACM.ce_user_id  
left join #temp TT with(nolock) on TT.user_login_id=RAMI.user_login_id  
where ACM.cm_user_id=@cm_user_id and FORMAT([month], 'yyyy-MM') = @paramMonthYear  
) A  
  
drop table #temp  
end  
  
  
  