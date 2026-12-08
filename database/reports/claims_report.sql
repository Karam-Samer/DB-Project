
SET SERVEROUTPUT ON

DECLARE
    v_label VARCHAR2(40);
    v_count NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('================ INSURANCE CLAIMS REPORT ================');

    FOR rec IN (
        SELECT c.ClaimID,
               cl.Name     AS ClientName,
               p.Type      AS PolicyType,
               p.Category,
               c.ClaimDate,
               c.Amount,
               c.Status
          FROM Claims   c
          JOIN Clients  cl ON cl.ClientID = c.ClientID
          JOIN Policies p  ON p.PolicyID  = c.PolicyID
         ORDER BY c.ClaimID
    ) LOOP
        IF rec.Status = 'PENDING' THEN
            v_label := '[ WAITING FOR REVIEW ]';
        ELSIF rec.Status = 'APPROVED' THEN
            v_label := '[ APPROVED - TO BE PAID ]';
        ELSIF rec.Status = 'REJECTED' THEN
            v_label := '[ REJECTED - NOT PAID ]';
        ELSE
            v_label := '[ UNKNOWN STATUS ]';
        END IF;

        v_count := v_count + 1;

        DBMS_OUTPUT.PUT_LINE(
            'Claim '      || rec.ClaimID ||
            ' | Client: ' || rec.ClientName ||
            ' | Policy: ' || rec.PolicyType ||
            ' | Category: '|| rec.Category ||
            ' | Date: '   || TO_CHAR(rec.ClaimDate, 'YYYY-MM-DD') ||
            ' | Amount: ' || TO_CHAR(rec.Amount, 'FM999,999,990.00') ||
            ' | Status: ' || rec.Status || ' ' || v_label);
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('=========================================================');
    DBMS_OUTPUT.PUT_LINE('Total claims listed: ' || v_count);
END;
/
