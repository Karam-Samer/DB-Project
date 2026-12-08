
CREATE OR REPLACE PROCEDURE FILE_CLAIM (
    p_policy_id IN Claims.PolicyID%TYPE,
    p_client_id IN Claims.ClientID%TYPE,
    p_amount    IN Claims.Amount%TYPE
) IS
    v_is_active  Policies.IsActive%TYPE;
    v_client_cnt NUMBER;
    v_claim_id   Claims.ClaimID%TYPE;
BEGIN
    -- Rule: amount must be positive
    IF p_amount IS NULL OR p_amount <= 0 THEN
        RAISE_APPLICATION_ERROR(-20004,
            'Invalid amount: claim Amount must be greater than 0.');
    END IF;

    -- Rule: policy must exist
    BEGIN
        SELECT IsActive
          INTO v_is_active
          FROM Policies
         WHERE PolicyID = p_policy_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20002,
                'Policy ' || p_policy_id || ' does not exist.');
    END;

    -- Rule: policy must be active 
    IF v_is_active = 0 THEN
        RAISE_APPLICATION_ERROR(-20001,
            'Policy ' || p_policy_id || ' is expired/inactive. Claim rejected.');
    END IF;

    -- Rule: client must exist
    SELECT COUNT(*)
      INTO v_client_cnt
      FROM Clients
     WHERE ClientID = p_client_id;

    IF v_client_cnt = 0 THEN
        RAISE_APPLICATION_ERROR(-20003,
            'Client ' || p_client_id || ' does not exist.');
    END IF;

    -- All checks passed: insert the claim
    INSERT INTO Claims (ClaimID, PolicyID, ClientID, ClaimDate, Amount, Status)
    VALUES (CLAIMS_SEQ.NEXTVAL, p_policy_id, p_client_id, SYSDATE, p_amount, 'PENDING')
    RETURNING ClaimID INTO v_claim_id;

    DBMS_OUTPUT.PUT_LINE('Claim ' || v_claim_id || ' filed successfully (PENDING).');
END FILE_CLAIM;
/

SHOW ERRORS PROCEDURE FILE_CLAIM

-- Object privilege: let USER2 run the procedure 
GRANT EXECUTE ON FILE_CLAIM TO USER2;
