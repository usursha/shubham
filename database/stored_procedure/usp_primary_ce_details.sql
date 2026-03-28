

create or alter procedure usp_primary_ce_details
@ce_user varchar(50)

as
begin
set nocount on;

select
row_number() over (order by v.fullname, max(lr.custom_start_time) desc) as id,
v.fullname as ce_name,
'' as ce_profile,
cast(v.username as varchar)as ce_id,
v.employee_code as employee_id,
format(max(lr.custom_start_time), 'dd mmm yyyy') as exited_date,
v.address as address,
(
   select count(distinct atm_id)
   from vw_ce_atm_user_details sub
   where sub.ce_id = v.ce_id
) as assigned_atm,
(
   select count(distinct atm_id)
   from vw_ce_atm_user_details sub
   where sub.atm_id in (
                         select atm_id
                         from vw_ce_atm_user_details orig
                         where orig.ce_id = v.ce_id
                       )
and sub.ce_id != v.ce_id ) as mapped_atm,
format(
        case
        when (
              select count(distinct atm_id)
              from vw_ce_atm_user_details sub
              where sub.ce_id = v.ce_id
             ) > 0
                then round(
                   (
                    select count(distinct atm_id)
                    from vw_ce_atm_user_details sub
                    where sub.atm_id in (
                                         select atm_id
                                         from vw_ce_atm_user_details orig
                                         where orig.ce_id = v.ce_id
                                        )
                    and sub.ce_id != v.ce_id
                   ) * 100.0 /
                    (
                        select count(distinct atm_id)
                        from vw_ce_atm_user_details sub
                        where sub.ce_id = v.ce_id
                    ),

                1  )
                else 0
            end, 'n1'
        ) as mapped_atm_percentage
from vw_ce_atm_user_details v
inner join leave_requests_copy lr on v.ce_id = lr.user_id
where v.username = @ce_user
and lr.remarks in ('exited', 'exiting', 'terminated')
group by v.ce_id, v.fullname, v.username, v.employee_code, v.address, v.email_id
having (
        select count(distinct atm_id)
        from vw_ce_atm_user_details sub
        where sub.ce_id = v.ce_id
       ) > 0
order by v.fullname, max(lr.custom_start_time) desc;
end

-- exec usp_primary_ce_details 'mahesh.patil'




