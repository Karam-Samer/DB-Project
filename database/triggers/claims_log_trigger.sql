-- Run as: USER1
CREATE OR REPLACE TRIGGER trg_claims_log
AFTER INSERT OR UPDATE ON Claims
FOR EACH ROW
BEGIN
  IF INSERTING THEN
    INSERT INTO Claims_LOG (LogID, ClaimID, ActionType)
    VALUES (claims_log_seq.NEXTVAL, :NEW.ClaimID, 'INSERT');
  ELSIF UPDATING THEN
    INSERT INTO Claims_LOG (LogID, ClaimID, ActionType)
    VALUES (claims_log_seq.NEXTVAL, :NEW.ClaimID, 'UPDATE');
  END IF;
END;
/

SHOW ERRORS TRIGGER trg_claims_log

-- Run as: USER1
SELECT LogID, ClaimID, ActionType, ActionTime FROM Claims_LOG ORDER BY LogID;

-- Run as: USER2
INSERT INTO USER1.Claims (ClaimID, PolicyID, ClientID, ClaimDate, Amount, Status)
VALUES (101, 1, 6, SYSDATE, 1200, 'PENDING');
COMMIT;

-- Run as: USER2
UPDATE USER1.Claims SET Status = 'APPROVED' WHERE ClaimID = 101;
COMMIT;

-- Run as: USER2
SELECT * FROM USER1.Claims_LOG;

-- Run as: USER1
SELECT LogID, ClaimID, ActionType, ActionTime
FROM   Claims_LOG
WHERE  ClaimID = 101
ORDER BY LogID;
