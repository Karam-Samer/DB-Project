-- -----------------------------------------------------
-- Test 1 - Run as: USER1 connection
-- Object privileges USER1 has given out
-- -----------------------------------------------------
SELECT * FROM USER_TAB_PRIVS_MADE;


-- -----------------------------------------------------
-- Test 2 - Run as: USER2 connection
-- USER2 inserts a claim into USER1's table (privilege test)
-- -----------------------------------------------------
INSERT INTO USER1.Claims (ClaimID,PolicyID,ClientID,ClaimDate,Amount,Status)
VALUES (USER1.claims_seq.NEXTVAL,1,1,SYSDATE,1500,'PENDING');
COMMIT;

SELECT * FROM USER1.Claims;

-- Object privileges USER2 has received
SELECT * FROM USER_TAB_PRIVS_RECD;


-- -----------------------------------------------------
-- Test 3 - Run as: ADMIN (SYS / SYSTEM connection)
-- Verify everything from the dictionary
-- -----------------------------------------------------
-- System privileges (+ admin option)
SELECT grantee, privilege, admin_option FROM DBA_SYS_PRIVS
WHERE grantee IN ('MANAGER_ROLE','USER1','USER2');

-- Roles granted to the manager
SELECT grantee, granted_role FROM DBA_ROLE_PRIVS WHERE grantee='MANAGER_USER';

-- Object privileges on USER2 (+ grant option)
SELECT grantee, owner, table_name, privilege, grantable FROM DBA_TAB_PRIVS
WHERE grantee='USER2';

-- Object privileges on USER2 (+ grant option)
SELECT grantee, owner, table_name, privilege, grantable FROM DBA_TAB_PRIVS
WHERE grantee='USER2';
