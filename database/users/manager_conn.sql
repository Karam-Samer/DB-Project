alter session set "_oracle_script"=true;
create user user1 identified by user1_123 default tablespace users;
create user user2 identified by user2_123 default tablespace users;
grant create session to user1 with admin option;
grant create table, create sequence, create view, create procedure, create trigger to user1;
alter user user1 quota unlimited on users;