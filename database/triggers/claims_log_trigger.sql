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

