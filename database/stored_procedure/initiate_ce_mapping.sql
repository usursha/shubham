
create procedure initiate_ce_mapping
@cm_user varchar(50)
as
begin
set nocount on;

select
row_number() over (order by v.fullname, max(lr.custom_start_time) desc) as id,
v.fullname as ce_name,
'' as ce_profile,
cast(v.ce_id as varchar) as ce_id,
format(max(lr.custom_start_time), 'dd mmm yyyy') as exited_date,
v.address as address,
        (
        select count(distinct atm_id)
        from vw_ce_atm_user_details sub
        where sub.ce_id = v.ce_id
        and sub.manager_id = (select id from user_master where username = @cm_user)) as assigned_atm,
        (
          select count(distinct atm_id)
          from vw_ce_atm_user_details sub
          where sub.atm_id in (
                                select atm_id
                                from vw_ce_atm_user_details orig
                                where orig.ce_id = v.ce_id
                                and orig.manager_id = (select id from user_master where username = @cm_user)
                              )
         and sub.ce_id != v.ce_id) as mapped_atm,
         format(case
                when (select count(distinct atm_id)
                     from vw_ce_atm_user_details sub
                     where sub.ce_id = v.ce_id
                     and sub.manager_id = (select id from user_master where username = @cm_user)) > 0
               then round(
                (
                select count(distinct atm_id)
                from vw_ce_atm_user_details sub
                where sub.atm_id in (
                                      select atm_id
                                      from vw_ce_atm_user_details orig
                                      where orig.ce_id = v.ce_id
                                      and orig.manager_id = (select id from user_master where username = @cm_user)
                                    )
                 and sub.ce_id != v.ce_id) * 100.0 /
                (
                 select count(distinct atm_id)
                 from vw_ce_atm_user_details sub
                 where sub.ce_id = v.ce_id
                 and sub.manager_id = (select id from user_master where username = @cm_user)), 1)
              else 0
        end, 'n1') as mapped_atm_percentage
    from vw_ce_atm_user_details v
    inner join user_master um on v.manager_id = um.id
    inner join leave_requests_copy lr on v.ce_id = lr.user_id
    where um.username = @cm_user
    and lr.remarks in ('exited', 'exiting', 'terminated')
    group by v.ce_id, v.fullname, v.employee_code, v.address, v.email_id
    having (select count(distinct atm_id)
            from vw_ce_atm_user_details sub
            where sub.ce_id = v.ce_id
            and sub.manager_id = (select id from user_master where username = @cm_user)) > 0
    order by v.fullname, max(lr.custom_start_time) desc;
end;

--exec initiate_ce_mapping 'nitin.waghmare'