-- -----------------------------------------------------
-- Part 1 - Run as: ADMIN (SYS / SYSTEM connection)
-- -----------------------------------------------------
alter session set "_oracle_script"=true;

create user manager_user identified by manager_123;
grant manager_role to manager_user;


-- -----------------------------------------------------
-- Part 2 - Run as: MANAGER_USER connection
-- -----------------------------------------------------
alter session set "_oracle_script"=true;

create user user1 identified by user1_123 default tablespace users;
create user user2 identified by user2_123 default tablespace users;

-- USER1 owns the tables, so it needs space on USERS
alter user user1 quota unlimited on users;
