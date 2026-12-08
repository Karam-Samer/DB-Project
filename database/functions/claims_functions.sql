-- 1) Average claim Amount for a given Policy Category
CREATE OR REPLACE FUNCTION get_avg_claim_amount (p_category VARCHAR2)
RETURN NUMBER
IS
    v_avg NUMBER;
BEGIN
    SELECT NVL(AVG(c.Amount), 0)
    INTO v_avg
    FROM Claims c
    JOIN Policies p ON p.PolicyID = c.PolicyID
    WHERE p.Category = p_category;

    RETURN v_avg;
END;
/

-- 2) Total claims Amount for a given Client
CREATE OR REPLACE FUNCTION get_total_claims_amount (p_client_id NUMBER)
RETURN NUMBER
IS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(Amount), 0)
    INTO v_total
    FROM Claims
    WHERE ClientID = p_client_id;

    RETURN v_total;
END;
/

-- 3) Policy with the highest number of claims (returns PolicyID, ties: smallest ID)
CREATE OR REPLACE FUNCTION get_policy_max_claims
RETURN NUMBER
IS
    v_policy_id NUMBER;
BEGIN
    SELECT PolicyID
    INTO v_policy_id
    FROM (
        SELECT PolicyID, COUNT(*) AS claim_count
        FROM Claims
        GROUP BY PolicyID
        ORDER BY claim_count DESC, PolicyID ASC
    )
    WHERE ROWNUM = 1;

    RETURN v_policy_id;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
END;
/

