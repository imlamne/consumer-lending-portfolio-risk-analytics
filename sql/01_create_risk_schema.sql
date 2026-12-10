-- Create the portfolio risk schema and its source tables.
CREATE SCHEMA risk AUTHORIZATION dbo;
GO
CREATE TABLE risk.Application (
    SK_ID_PREV int NOT NULL PRIMARY KEY,
    SK_ID_CURR int NOT NULL,
    NAME_CONTRACT_TYPE varchar(64) NULL,
    NAME_CONTRACT_STATUS varchar(64) NULL,
    CHANNEL_TYPE varchar(100) NULL
);
CREATE TABLE risk.POS (
    SK_ID_PREV int NOT NULL,
    SK_ID_CURR int NOT NULL,
    MONTHS_BALANCE int NOT NULL,
    SK_DPD int NULL,
    SK_DPD_DEF int NULL,
    NAME_CONTRACT_STATUS varchar(64) NULL,
    PRIMARY KEY (SK_ID_PREV, MONTHS_BALANCE)
);

