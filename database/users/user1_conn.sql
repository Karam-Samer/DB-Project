GRANT CREATE SESSION TO USER2;

CREATE TABLE Policies (
  PolicyID NUMBER PRIMARY KEY,
  Type     VARCHAR2(50) NOT NULL,
  Category VARCHAR2(50) NOT NULL,
  Premium  NUMBER(10,2) NOT NULL CHECK (Premium > 0),
  IsActive NUMBER(1) DEFAULT 1 NOT NULL CHECK (IsActive IN (0,1))
);

CREATE TABLE Clients (
  ClientID NUMBER PRIMARY KEY,
  Name     VARCHAR2(100) NOT NULL,
  Phone    VARCHAR2(20) UNIQUE
);

CREATE TABLE Claims (
  ClaimID   NUMBER PRIMARY KEY,
  PolicyID  NUMBER NOT NULL REFERENCES Policies(PolicyID),
  ClientID  NUMBER NOT NULL REFERENCES Clients(ClientID),
  ClaimDate DATE DEFAULT SYSDATE NOT NULL,
  Amount    NUMBER(10,2) NOT NULL CHECK (Amount > 0),
  Status    VARCHAR2(10) DEFAULT 'PENDING' NOT NULL
            CHECK (Status IN ('PENDING','APPROVED','REJECTED'))
);

CREATE TABLE Claims_LOG (
  LogID      NUMBER PRIMARY KEY,
  ClaimID    NUMBER,
  ActionType VARCHAR2(10) CHECK (ActionType IN ('INSERT','UPDATE')),
  ActionTime TIMESTAMP DEFAULT SYSTIMESTAMP
);

CREATE SEQUENCE policies_seq;
CREATE SEQUENCE clients_seq;
CREATE SEQUENCE claims_seq;
CREATE SEQUENCE claims_log_seq;

INSERT INTO Policies VALUES (policies_seq.NEXTVAL,'Health','Medical',500,1);
INSERT INTO Policies VALUES (policies_seq.NEXTVAL,'Vehicle','Motor',800,1);
INSERT INTO Policies VALUES (policies_seq.NEXTVAL,'Home','Property',650,1);
INSERT INTO Policies VALUES (policies_seq.NEXTVAL,'Life','Life',900,1);
INSERT INTO Policies VALUES (policies_seq.NEXTVAL,'Travel','Medical',200,0);

INSERT INTO Clients VALUES (clients_seq.NEXTVAL,'Ahmed Ali','0100000001');
INSERT INTO Clients VALUES (clients_seq.NEXTVAL,'Sara Hassan','0100000002');
INSERT INTO Clients VALUES (clients_seq.NEXTVAL,'Omar Khaled','0100000003');
INSERT INTO Clients VALUES (clients_seq.NEXTVAL,'Mona Samir','0100000004');
INSERT INTO Clients VALUES (clients_seq.NEXTVAL,'Youssef Adel','0100000005');
COMMIT;
GRANT SELECT ON Policies TO USER2 WITH GRANT OPTION;
GRANT SELECT ON Clients    TO USER2;
GRANT SELECT ON Claims_LOG TO USER2;
GRANT SELECT, INSERT, UPDATE ON Claims TO USER2;
GRANT UPDATE ON Policies TO USER2;
GRANT SELECT ON claims_seq TO USER2;

SELECT * FROM USER_TAB_PRIVS_MADE; 













