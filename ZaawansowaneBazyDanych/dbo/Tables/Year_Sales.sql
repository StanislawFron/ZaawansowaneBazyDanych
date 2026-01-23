CREATE TABLE [dbo].[Year_Sales] (
    [SaleID]      INT             NOT NULL,
    [ShopName]    VARCHAR (100)   NULL,
    [Voivodeship] VARCHAR (100)   NULL,
    [January]     DECIMAL (12, 2) NULL,
    [February]    DECIMAL (12, 2) NULL,
    [March]       DECIMAL (12, 2) NULL,
    [April]       DECIMAL (12, 2) NULL,
    [May]         DECIMAL (12, 2) NULL,
    [June]        DECIMAL (12, 2) NULL,
    [July]        DECIMAL (12, 2) NULL,
    [August]      DECIMAL (12, 2) NULL,
    [September]   DECIMAL (12, 2) NULL,
    [October]     DECIMAL (12, 2) NULL,
    [November]    DECIMAL (12, 2) NULL,
    [December]    DECIMAL (12, 2) NULL,
    PRIMARY KEY CLUSTERED ([SaleID] ASC)
);

