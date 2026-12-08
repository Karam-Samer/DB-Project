
SET SERVEROUTPUT ON

-- 1) Same joined query as the report, shown as a table for comparison
SELECT c.ClaimID, cl.Name AS ClientName, p.Type AS PolicyType, p.Category,
       TO_CHAR(c.ClaimDate, 'YYYY-MM-DD') AS ClaimDate, c.Amount, c.Status
  FROM Claims c
  JOIN Clients  cl ON cl.ClientID = c.ClientID
  JOIN Policies p  ON p.PolicyID  = c.PolicyID
 ORDER BY c.ClaimID;

-- 2) Number of claims per status (each one gets a different label)
SELECT Status, COUNT(*) AS Num_Claims
  FROM Claims
 GROUP BY Status
 ORDER BY Status;

-- 3) Automatic check: every claim is joined and >= 2 statuses exist
DECLARE
    v_claims   NUMBER;
    v_joined   NUMBER;
    v_statuses NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_claims FROM Claims;

    SELECT COUNT(*) INTO v_joined
      FROM Claims c
      JOIN Clients  cl ON cl.ClientID = c.ClientID
      JOIN Policies p  ON p.PolicyID  = c.PolicyID;

    SELECT COUNT(DISTINCT Status) INTO v_statuses FROM Claims;

    IF v_claims = v_joined THEN
        DBMS_OUTPUT.PUT_LINE('PASS: report covers all ' || v_claims || ' claims.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || v_claims || ' claims but only ' || v_joined || ' joined.');
    END IF;

    IF v_statuses >= 2 THEN
        DBMS_OUTPUT.PUT_LINE('PASS: ' || v_statuses || ' different status labels appear.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('FAIL: fewer than 2 statuses in the data.');
    END IF;
END;
/
