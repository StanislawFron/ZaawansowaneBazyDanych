CREATE TABLE [dbo].[Grades] (
    [GradeID]     INT           NOT NULL,
    [StudentName] VARCHAR (100) NULL,
    [Gender]      VARCHAR (20)  NULL,
    [Subject]     VARCHAR (20)  NULL,
    [Grade]       INT           NULL,
    PRIMARY KEY CLUSTERED ([GradeID] ASC)
);

