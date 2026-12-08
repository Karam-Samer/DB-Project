-- Run as: USER1 connection

-- -----------------------------------------------------
-- Sample data (needed for USER2's claim inserts)
-- -----------------------------------------------------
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

-- -----------------------------------------------------
-- Object privileges given to USER2 (no grant option)
-- -----------------------------------------------------
GRANT SELECT ON Clients    TO USER2;
GRANT SELECT ON Claims_LOG TO USER2;
GRANT SELECT, INSERT, UPDATE ON Claims TO USER2;
GRANT UPDATE ON Policies TO USER2;
GRANT SELECT ON claims_seq TO USER2;
