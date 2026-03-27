-- ==========================================
-- 1. Create Dimension Tables (Targets of FKs)
-- ==========================================

CREATE TABLE [Timeline] (
    [Date] DATE NOT NULL,
    [Year] INT,
    [Qtr-YY] VARCHAR(7),
    [Mmm-YY] VARCHAR(6),
    CONSTRAINT PK_Timeline PRIMARY KEY NONCLUSTERED ([Date]) NOT ENFORCED
);

CREATE TABLE [Scenario] (
    [ScenarioID] INT NOT NULL,
    [Name] VARCHAR(35),
    CONSTRAINT PK_Scenario PRIMARY KEY NONCLUSTERED ([ScenarioID]) NOT ENFORCED
);

CREATE TABLE [Unit] (
    [UnitID] INT NOT NULL,
    [Abbreviation] VARCHAR(7),
    [Name] VARCHAR(35),
    [Address] VARCHAR(35),
    [State] VARCHAR(35),
    [Country] VARCHAR(35),
    CONSTRAINT PK_Unit PRIMARY KEY NONCLUSTERED ([UnitID]) NOT ENFORCED
);

CREATE TABLE [Product] (
    [ProductID] INT NOT NULL,
    [Name] VARCHAR(35),
    [Group] VARCHAR(35),
    [Category] VARCHAR(35),
    [Segment] VARCHAR(35),
    CONSTRAINT PK_Product PRIMARY KEY NONCLUSTERED ([ProductID]) NOT ENFORCED
);

CREATE TABLE [Chart Of Accounts] (
    [AccountID] INT NOT NULL,
    [Account] VARCHAR(35) NOT NULL,
    [Reporting Line] VARCHAR(35) NOT NULL,
    [Reporting Subcategory] VARCHAR(35) NOT NULL,
    [Reporting Category] VARCHAR(35) NOT NULL,
    [Reporting Subgroup] VARCHAR(35) NOT NULL,
    [Reporting Group] VARCHAR(35) NOT NULL,
    [Reporting] VARCHAR(35) NOT NULL,
    [All Items] VARCHAR(35) NOT NULL,
    CONSTRAINT PK_ChartOfAccounts PRIMARY KEY NONCLUSTERED ([AccountID]) NOT ENFORCED
);

CREATE TABLE [Unit Of Measure] (
    [UOM] INT NOT NULL,
    [Name] VARCHAR(7),
    CONSTRAINT PK_UnitOfMeasure PRIMARY KEY NONCLUSTERED ([UOM]) NOT ENFORCED
);

-- ==========================================
-- 2. Create Fact Tables (Containing FKs)
-- ==========================================

CREATE TABLE [Data] (
    [Date] DATE,
    [UnitID] INT,
    [ScenarioID] INT,
    [ProductID] INT,
    [Account] INT,
    [UOM] INT,
    [Amount] DECIMAL(11,2),
    CONSTRAINT FK_Data_Timeline FOREIGN KEY ([Date]) REFERENCES [Timeline]([Date]) NOT ENFORCED,
    CONSTRAINT FK_Data_Unit FOREIGN KEY ([UnitID]) REFERENCES [Unit]([UnitID]) NOT ENFORCED,
    CONSTRAINT FK_Data_Scenario FOREIGN KEY ([ScenarioID]) REFERENCES [Scenario]([ScenarioID]) NOT ENFORCED,
    CONSTRAINT FK_Data_Product FOREIGN KEY ([ProductID]) REFERENCES [Product]([ProductID]) NOT ENFORCED,
    CONSTRAINT FK_Data_Account FOREIGN KEY ([AccountID]) REFERENCES [Chart Of Accounts]([AccountID]) NOT ENFORCED,
    CONSTRAINT FK_Data_UOM FOREIGN KEY ([UOM]) REFERENCES [Unit Of Measure]([UOM]) NOT ENFORCED
);

CREATE TABLE [FX] (
    [ScenarioID] INT,
    [From] VARCHAR(6),
    [To] VARCHAR(6),
    [Date] DATE,
    [Rate] DECIMAL(11,2),
    CONSTRAINT FK_FX_Scenario FOREIGN KEY ([ScenarioID]) REFERENCES [Scenario]([ScenarioID]) NOT ENFORCED,
    CONSTRAINT FK_FX_Timeline FOREIGN KEY ([Date]) REFERENCES [Timeline]([Date]) NOT ENFORCED
);