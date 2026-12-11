-- Run as: USER1 (Session A)
SELECT SYS_CONTEXT('USERENV','SESSION_USER') AS username,
       SYS_CONTEXT('USERENV','SID')          AS sid
FROM DUAL;

-- Run as: USER1 (Session A)
SELECT ClaimID, Amount, Status FROM Claims WHERE ClaimID = 1;

-- Run as: USER1 (Session A)
UPDATE Claims
   SET Amount = 6000
 WHERE ClaimID = 1;

-- Run as: USER2 (Session B)
SELECT SYS_CONTEXT('USERENV','SESSION_USER') AS username,
       SYS_CONTEXT('USERENV','SID')          AS sid
FROM DUAL;

-- Run as: USER2 (Session B)
UPDATE USER1.Claims
   SET Amount = 7000
 WHERE ClaimID = 1;

-- Run as: MANAGER_USER (Session C)
SELECT username, sid, serial#, event, blocking_session
FROM   v$session
WHERE  username IN ('USER1','USER2')
ORDER BY username;

-- Run as: MANAGER_USER (Session C)
SELECT b.username         AS blocker_user,
       b.sid              AS blocker_sid,
       b.serial#          AS blocker_serial,
       w.username         AS waiting_user,
       w.sid              AS waiting_sid,
       w.serial#          AS waiting_serial,
       w.event            AS waiting_event,
       w.blocking_session
FROM   v$session w
JOIN   v$session b ON b.sid = w.blocking_session
WHERE  w.blocking_session IS NOT NULL;

-- Run as: USER1 (Session A)
COMMIT;

-- Run as: MANAGER_USER (Session C)
SELECT username, sid, serial#, event, blocking_session
FROM   v$session
WHERE  username IN ('USER1','USER2')
ORDER BY username;

-- Run as: USER2 (Session B)
ROLLBACK;

-- Run as: USER1 (Session A)
UPDATE Claims SET Amount = 1500 WHERE ClaimID = 1;
COMMIT;

-- Run as: USER1 (Session A)
SELECT ClaimID, Amount FROM Claims WHERE ClaimID = 1;
