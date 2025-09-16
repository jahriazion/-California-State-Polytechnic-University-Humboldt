-- Jahria Zion & Petrita Rodriguez
-- CS 325 Lab 1
-- Aug 28, 2025

spool 325lab1-out.txt

drop table myitems cascade constraints;

create table myitems (
  item_id integer primary key,
  name varchar2(50),
  category varchar2(30)
);

insert into myitems values (1, 'Laptop', 'Electronics');
insert into myitems values (2, 'Chair', 'Furniture');
insert into myitems values (3, 'Backpack', 'School');
insert into myitems values (4, 'Shoes', 'Clothing');
insert into myitems values (5, 'Coffee', 'Food');
insert into myitems values (6, 'Phone', 'Electronics');
-- Optional: add a row for fun with both your names
insert into myitems values (7, 'Petrita Rodriguez', 'Partner');
insert into myitems values (8, 'Jahria Zion', 'Partner');

select * from myitems;

spool off
start 325lab1.sql
