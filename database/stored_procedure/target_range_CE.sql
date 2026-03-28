USE [OPS360]
GO


CREATE TABLE [dbo].target_range_CE(
	[srno] [int] IDENTITY(1,1) NOT NULL,
	target_start [int] NOT NULL,
	target_end [int] NOT NULL,
	);


INSERT INTO target_range_CE (target_start, target_end) VALUES 
(0, 200);

