alter session set "_oracle_script"=true;
create role manager_role;
grant create session, create user, alter user, grant any privilege to manager_role;
grant select on sys.v_$session to manager_role;
create user manager_user identified by manager_123;
grant manager_role to manager_user; 


SELECT grantee, privilege, admin_option FROM DBA_SYS_PRIVS
WHERE grantee IN ('MANAGER_ROLE','USER1','USER2');

SELECT grantee, granted_role FROM DBA_ROLE_PRIVS WHERE grantee='MANAGER_USER';

SELECT grantee, owner, table_name, privilege, grantable FROM DBA_TAB_PRIVS
WHERE grantee='USER2';