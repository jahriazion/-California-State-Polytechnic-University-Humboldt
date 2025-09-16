cat > 325hw2-create.sql <<'SQL'
-- 325hw2-create.sql
set echo on
set pagesize 200
set linesize 200

prompt === Drop old tables (OK if they don't exist) ===
begin execute immediate 'drop table rental cascade constraints'; exception when others then null; end;
/
begin execute immediate 'drop table video  cascade constraints'; exception when others then null; end;
/
begin execute immediate 'drop table client cascade constraints'; exception when others then null; end;
/

prompt === Create Client ===
create table client (
  cli_id     char(4)      primary key,
  cli_lname  varchar2(20) not null,
  cli_fname  varchar2(20) not null,
  cli_phone  char(8)
);

prompt === Create Video ===
create table video (
  vid_id            char(6)       primary key,
  vid_format        varchar2(10)  not null,
  vid_purchase_date date          not null,
  vid_rental_price  number(6,2)   not null,
  vid_length        number(4)     not null,
  constraint ck_vid_format check (vid_format in ('DVD','HD-DVD','BluRay'))
);

prompt === Create Rental (composite PK) ===
create table rental (
  cli_id char(4) not null,
  vid_id char(6) not null,
  constraint pk_rental primary key (cli_id, vid_id),
  constraint fk_rental_client foreign key (cli_id) references client(cli_id),
  constraint fk_rental_video  foreign key (vid_id)  references video(vid_id)
);

prompt Tables created.
