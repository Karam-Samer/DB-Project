-- -----------------------------------------------------
-- Part 1 - Run as: MANAGER_USER connection
-- USER1 can log in AND pass CREATE SESSION on to others
-- -----------------------------------------------------
grant create session to user1 with admin option;


-- -----------------------------------------------------
-- Part 2 - Run as: USER1 connection
-- USER1 uses its ADMIN OPTION to let USER2 log in
-- -----------------------------------------------------
GRANT CREATE SESSION TO USER2;
