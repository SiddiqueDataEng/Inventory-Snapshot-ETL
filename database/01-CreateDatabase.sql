/*
 * Inventory Snapshot ETL
 * Project #69 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: SSIS
 * Created: 2013
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'InventoryETL')
BEGIN
    ALTER DATABASE InventoryETL SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE InventoryETL;
END
GO

CREATE DATABASE InventoryETL
ON PRIMARY
(
    NAME = 'InventoryETL_Data',
    FILENAME = 'C:\SQLData\InventoryETL_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'InventoryETL_Log',
    FILENAME = 'C:\SQLData\InventoryETL_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE InventoryETL SET RECOVERY SIMPLE;
ALTER DATABASE InventoryETL SET AUTO_UPDATE_STATISTICS ON;
GO

USE InventoryETL;
GO

PRINT 'Database InventoryETL created successfully';
PRINT 'Project: Inventory Snapshot ETL';
PRINT 'Description: Daily inventory state capture';
GO
