create or alter procedure get_atm_uptime_hims
(
@atmid varchar(50)
)
As
begin
	select top 1 1 srno, atmid,monthtotilldateuptime mtd,lastmonthuptime from atm_uptime_data
	where atmid=@atmid and date = CONVERT(DATE, DATEADD(DAY, -1, GETDATE()));
end
--EXEC get_atm_uptime_hims 'T1BH006240426'
--select * from atm_uptime_data where atmid='T1BH006240426' and date = CONVERT(DATE, DATEADD(DAY, -1, GETDATE()));