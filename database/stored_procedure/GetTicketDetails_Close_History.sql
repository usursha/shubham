
CREATE TABLE [dbo].[GetTicketDetails_Close_History](
	[srno] [varchar](50) NULL,
	[customer] [nvarchar](100) NULL,
	[equipmentid] [nvarchar](50) NULL,
	[model] [nvarchar](50) NULL,
	[atmcategory] [nvarchar](50) NULL,
	[atmclassification] [nvarchar](50) NULL,
	[calldate] [datetime] NULL,
	[createddate] [datetime] NULL,
	[calltype] [nvarchar](50) NULL,
	[subcalltype] [nvarchar](100) NULL,
	[completiondatewithtime] [datetime] NULL,
	[downtimeinmins] [int] NULL,
	[vendor] [nvarchar](100) NULL,
	[servicecode] [nvarchar](50) NULL,
	[diagnosis] [nvarchar](max) NULL,
	[eventcode] [nvarchar](50) NULL,
	[helpdeskname] [nvarchar](100) NULL,
	[lastallocatedtime] [datetime] NULL,
	[lastcomment] [nvarchar](max) NULL,
	[lastactivity] [nvarchar](100) NULL,
	[status] [nvarchar](50) NULL,
	[substatus] [nvarchar](50) NULL,
	[ro] [nvarchar](100) NULL,
	[site] [nvarchar](100) NULL,
	[address] [nvarchar](max) NULL,
	[city] [nvarchar](100) NULL,
	[locationname] [nvarchar](100) NULL,
	[state] [nvarchar](100) NULL,
	[nextfollowup] [datetime] NULL,
	[etadatetime] [datetime] NULL,
	[owner] [nvarchar](100) NULL,
	[customerRemark] [nvarchar](max) NULL,
	[insertdate] [datetime] NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO


