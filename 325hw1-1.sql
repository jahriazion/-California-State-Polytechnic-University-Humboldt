-- Jahria Zion
-- 325 HW 1 – My First Table
-- Last modified: 2025-09-04

prompt === Dropping old table (if any) ===
drop table mycars cascade constraints;

prompt === Creating table ===
create table mycars (
    car_id integer primary key,
    make varchar2(30),
    model varchar2(30),
    year integer,
    category varchar2(20)
);

prompt === Inserting rows ===
insert into mycars values (1, 'Infiniti', 'Q70', 2016, 'Sedan');
insert into mycars values (2, 'Nissan', 'GT-R', 2020, 'Sports');
insert into mycars values (3, 'Toyota', 'Supra', 1998, 'Sports');
insert into mycars values (4, 'Honda', 'Civic', 2019, 'Compact');
insert into mycars values (5, 'Ford', 'F-150', 2022, 'Truck');
insert into mycars values (6, 'Chevrolet', 'Tahoe', 2021, 'SUV');

prompt === Selecting rows ===
select * from mycars;

spool off

