-- Run as: USER1 connection

-- -----------------------------------------------------
-- Object privileges given to USER2 (no grant option)
-- -----------------------------------------------------
GRANT SELECT ON Clients    TO USER2;
GRANT SELECT ON Claims_LOG TO USER2;
GRANT SELECT, INSERT, UPDATE ON Claims TO USER2;
GRANT UPDATE ON Policies TO USER2;
GRANT SELECT ON claims_seq TO USER2;
