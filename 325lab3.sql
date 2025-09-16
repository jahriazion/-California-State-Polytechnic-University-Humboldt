-- CS 325 - Lab 3
-- Name: Jahria Zion
-- Date: 2025-09-11

-- Run the (fixed) lecture script first (do NOT capture its output here)
start 325lect02-2-new.sql

-- Now capture our Lab 3 work
spool 325lab3-out.txt
set echo on
set pagesize 200
set linesize 200

prompt === Lab 3: Jahria Zion ===

-- At least ONE valid parts row (fits schema)
insert into parts
values (10606, 'hammer', 50, 12.99, 'TOO', sysdate);

-- At least THREE valid part_orders rows (FK -> parts.part_num)
insert into part_orders
values ('333333', '33333333', 10604, sysdate, 2, 'G', 'F');

insert into part_orders
values ('444444', '44444444', 10605, sysdate, 1, 'I', 'U');

insert into part_orders
values ('555555', '55555555', 10606, sysdate, 5, 'B', 'P');

-- Two SELECTs to show final contents
select * from parts order by part_num;
select * from part_orders order by order_num;

spool off

