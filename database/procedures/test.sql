
SET SERVEROUTPUT ON

-- Test 1: SUCCESSFUL call (active policy + existing client)
DECLARE
    v_policy Policies.PolicyID%TYPE;
    v_client Clients.ClientID%TYPE;
BEGIN
    SELECT MIN(PolicyID) INTO v_policy FROM Policies WHERE IsActive = 1;
    SELECT MIN(ClientID) INTO v_client FROM Clients;
    DBMS_OUTPUT.PUT_LINE('Test 1 - active policy ' || v_policy || ', client ' || v_client);
    FILE_CLAIM(v_policy, v_client, 2500);
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
        ROLLBACK;
END;
/

-- Test 2: FAILING call -20001 (inactive policy)
DECLARE
    v_policy Policies.PolicyID%TYPE;
    v_client Clients.ClientID%TYPE;
BEGIN
    SELECT MIN(PolicyID) INTO v_policy FROM Policies WHERE IsActive = 0;
    SELECT MIN(ClientID) INTO v_client FROM Clients;
    DBMS_OUTPUT.PUT_LINE('Test 2 - inactive policy ' || v_policy);
    FILE_CLAIM(v_policy, v_client, 1000);
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
        ROLLBACK;
END;
/

-- Test 3: FAILING call -20002 (policy does not exist)
BEGIN
    DBMS_OUTPUT.PUT_LINE('Test 3 - non-existing policy 99999');
    FILE_CLAIM(99999, 1, 1000);
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
        ROLLBACK;
END;
/

-- Test 4: FAILING call -20003 (client does not exist)
DECLARE
    v_policy Policies.PolicyID%TYPE;
BEGIN
    SELECT MIN(PolicyID) INTO v_policy FROM Policies WHERE IsActive = 1;
    DBMS_OUTPUT.PUT_LINE('Test 4 - non-existing client 99999');
    FILE_CLAIM(v_policy, 99999, 1000);
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
        ROLLBACK;
END;
/

-- Test 5: FAILING call -20004 (amount <= 0)
DECLARE
    v_policy Policies.PolicyID%TYPE;
    v_client Clients.ClientID%TYPE;
BEGIN
    SELECT MIN(PolicyID) INTO v_policy FROM Policies WHERE IsActive = 1;
    SELECT MIN(ClientID) INTO v_client FROM Clients;
    DBMS_OUTPUT.PUT_LINE('Test 5 - negative amount');
    FILE_CLAIM(v_policy, v_client, -500);
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
        ROLLBACK;
END;
/

-- Show the claim inserted by Test 1
SELECT ClaimID, PolicyID, ClientID,
       TO_CHAR(ClaimDate, 'YYYY-MM-DD HH24:MI') AS ClaimDate,
       Amount, Status
  FROM Claims
 ORDER BY ClaimID;

-- Procedure is VALID and USER2 has EXECUTE
SELECT object_name, object_type, status
  FROM user_objects
 WHERE object_name = 'FILE_CLAIM';

SELECT grantee, table_name, privilege, grantable
  FROM user_tab_privs_made
 WHERE table_name = 'FILE_CLAIM';
