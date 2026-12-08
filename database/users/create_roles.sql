-- Run as: ADMIN (SYS / SYSTEM connection)

alter session set "_oracle_script"=true;

-- Role for the manager account
create role manager_role;

-- System privileges given to the role
grant create session, create user, alter user, grant any privilege to manager_role;

-- Object privilege on a dictionary view given to the role
grant select on sys.v_$session to manager_role;
