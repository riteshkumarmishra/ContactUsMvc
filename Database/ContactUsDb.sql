CREATE DATABASE ContactUsDb;
GO
USE ContactUsDb;
GO
CREATE TABLE dbo.Contacts(ContactId INT IDENTITY(1,1) PRIMARY KEY,FullName NVARCHAR(100) NOT NULL,Email NVARCHAR(150) NOT NULL,Phone NVARCHAR(20) NULL,Subject NVARCHAR(150) NOT NULL,Message NVARCHAR(2000) NOT NULL,CreatedOn DATETIME2 NOT NULL CONSTRAINT DF_Contacts_CreatedOn DEFAULT SYSUTCDATETIME());
GO
CREATE OR ALTER PROCEDURE dbo.usp_Contact_GetAll AS BEGIN SET NOCOUNT ON; SELECT ContactId,FullName,Email,Phone,Subject,Message,CreatedOn FROM dbo.Contacts ORDER BY ContactId DESC; END;
GO
CREATE OR ALTER PROCEDURE dbo.usp_Contact_GetById @ContactId INT AS BEGIN SET NOCOUNT ON; SELECT ContactId,FullName,Email,Phone,Subject,Message,CreatedOn FROM dbo.Contacts WHERE ContactId=@ContactId; END;
GO
CREATE OR ALTER PROCEDURE dbo.usp_Contact_Insert @FullName NVARCHAR(100),@Email NVARCHAR(150),@Phone NVARCHAR(20)=NULL,@Subject NVARCHAR(150),@Message NVARCHAR(2000),@NewContactId INT OUTPUT AS BEGIN SET NOCOUNT ON; INSERT dbo.Contacts(FullName,Email,Phone,Subject,Message) VALUES(@FullName,@Email,@Phone,@Subject,@Message); SET @NewContactId=CONVERT(INT,SCOPE_IDENTITY()); END;
GO
CREATE OR ALTER PROCEDURE dbo.usp_Contact_Update @ContactId INT,@FullName NVARCHAR(100),@Email NVARCHAR(150),@Phone NVARCHAR(20)=NULL,@Subject NVARCHAR(150),@Message NVARCHAR(2000) AS BEGIN SET NOCOUNT ON; UPDATE dbo.Contacts SET FullName=@FullName,Email=@Email,Phone=@Phone,Subject=@Subject,Message=@Message WHERE ContactId=@ContactId; END;
GO
CREATE OR ALTER PROCEDURE dbo.usp_Contact_Delete @ContactId INT AS BEGIN SET NOCOUNT ON; DELETE dbo.Contacts WHERE ContactId=@ContactId; END;
GO