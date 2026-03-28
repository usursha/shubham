create or alter procedure get_atm_uptime
(
@atmid varchar(50)
)
As
begin
	select top 1 1 srno, atmid,monthtotilldateuptime mtd,lastmonthuptime from atm_uptime_data
	WHERE CAST(date AS DATE) = CAST(DATEADD(DAY, -1, GETDATE()) AS DATE) and atmid=@atmid
end

--EXEC get_atm_uptime 'CPRH69803'
--select * from atm_uptime_data where atmid='T1BY000032069' order by date desc