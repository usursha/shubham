USE [OPS360]
GO

CREATE TABLE sort_filter_data_CE (
    sort_id int identity(1,1) PRIMARY KEY,
    filter_data VARCHAR(500) NOT NULL
);

INSERT INTO sort_filter_data_CE (filter_data) VALUES
('Down Machines (High - Low)'),
('Down Machines (Low - High)'),
('Assigned No. of ATM (High - Low)'),
('Assigned No. of ATM (Low - High)'),
('MTD Uptime (High - Low)'),
('MTD Uptime (Low - High)');

