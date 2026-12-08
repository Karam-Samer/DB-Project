INSERT INTO USER1.Claims (ClaimID,PolicyID,ClientID,ClaimDate,Amount,Status)
VALUES (USER1.claims_seq.NEXTVAL,1,1,SYSDATE,1500,'PENDING');
INSERT INTO USER1.Claims (ClaimID,PolicyID,ClientID,ClaimDate,Amount,Status)
VALUES (USER1.claims_seq.NEXTVAL,2,2,SYSDATE,4200,'APPROVED');
INSERT INTO USER1.Claims (ClaimID,PolicyID,ClientID,ClaimDate,Amount,Status)
VALUES (USER1.claims_seq.NEXTVAL,3,3,SYSDATE,3000,'REJECTED');
INSERT INTO USER1.Claims (ClaimID,PolicyID,ClientID,ClaimDate,Amount,Status)
VALUES (USER1.claims_seq.NEXTVAL,1,4,SYSDATE,800,'PENDING');
INSERT INTO USER1.Claims (ClaimID,PolicyID,ClientID,ClaimDate,Amount,Status)
VALUES (USER1.claims_seq.NEXTVAL,4,5,SYSDATE,10000,'APPROVED');
COMMIT;
SELECT * FROM USER1.Claims;

SELECT * FROM USER_TAB_PRIVS_RECD;