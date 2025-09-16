-- CS 325 Fall 2025 – Week 2 Lab
-- Names: Jahria Zion & Petrita Rodriguez
-- Last modified: 2025-09-04

spool 325lab2-out.txt
set echo on
set pagesize 200
set linesize 200

prompt === Jahria Zion & Petrita Rodriguez ===

-- Drop in dependency order (or use CASCADE to be safe)
drop table gearloans cascade constraints;
drop table mygear    cascade constraints;

-- First table: things that can be borrowed (≥ 4 columns; char + numeric)
create table mygear (
  gear_id    integer primary key,
  name       varchar2(40),
  category   varchar2(20),
  value_usd  number(7,2)
);

-- Insert ≥ 6 rows
insert into mygear values (1,'Canon T7','Camera',449.00);
insert into mygear values (2,'Nikon D3500','Camera',499.00);
insert into mygear values (3,'GoPro Hero 12','Camera',399.99);
insert into mygear values (4,'DJI Mini 2','Drone',449.99);
insert into mygear values (5,'Blue Yeti','Audio',129.99);
insert into mygear values (6,'Rode Wireless GO','Audio',199.99);

-- Describe & show contents
describe mygear;
select * from mygear order by gear_id;

-- Second table: loans of a SINGLE item; include foreign key to mygear
create table gearloans (
  loan_id     integer primary key,
  gear_id     integer,
  loan_start  date    not null,
  loan_return date,
  constraint fk_gearloans_gear
    foreign key (gear_id) references mygear(gear_id)
);

-- Insert ≥ 4 loan rows (≥1 returned, ≥1 not yet returned)
insert into gearloans values (101, 1, date '2025-09-01', date '2025-09-02'); -- completed
insert into gearloans values (102, 3, date '2025-09-03', null);             -- open
insert into gearloans values (103, 5, date '2025-09-02', date '2025-09-04');
insert into gearloans values (104, 2, date '2025-09-04', null);             -- open

-- Describe & show contents
describe gearloans;
select * from gearloans order by loan_id;

spool off

