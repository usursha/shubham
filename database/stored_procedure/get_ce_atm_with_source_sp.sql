create or alter procedure get_ce_atm_with_source
(
@ce_user_id varchar(100)
)
As
begin
	select ROW_NUMBER() over (order by am.id desc) srno,atm_code,source from atm_master am 
	join atm_ce_mappings acm on am.id=acm.atm_id
	join user_master um on um.id=acm.ce_id
	where um.username=@ce_user_id
end

--exec get_ce_atm_with_source 'mahesh.patil'
--select atm_id from atm_ce_mapping where ce_user_id='mahesh.patil'