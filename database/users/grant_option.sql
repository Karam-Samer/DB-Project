-- Run as: USER1 connection

-- USER2 can read Policies AND pass SELECT on it to other users
GRANT SELECT ON Policies TO USER2 WITH GRANT OPTION;
