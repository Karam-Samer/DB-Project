-- Run as: USER1 connection

CREATE TABLE Policies (
  PolicyID NUMBER,
  Type     VARCHAR2(50) NOT NULL,
  Category VARCHAR2(50) NOT NULL,
  Premium  NUMBER(10,2) NOT NULL,
  IsActive NUMBER(1) DEFAULT 1 NOT NULL
);

CREATE TABLE Clients (
  ClientID NUMBER,
  Name     VARCHAR2(100) NOT NULL,
  Phone    VARCHAR2(20)
);

CREATE TABLE Claims (
  ClaimID   NUMBER,
  PolicyID  NUMBER NOT NULL,
  ClientID  NUMBER NOT NULL,
  ClaimDate DATE DEFAULT SYSDATE NOT NULL,
  Amount    NUMBER(10,2) NOT NULL,
  Status    VARCHAR2(10) DEFAULT 'PENDING' NOT NULL
);

CREATE TABLE Claims_LOG (
  LogID      NUMBER,
  ClaimID    NUMBER,
  ActionType VARCHAR2(10),
  ActionTime TIMESTAMP DEFAULT SYSTIMESTAMP
);
