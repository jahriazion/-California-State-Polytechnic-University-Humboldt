-- Week 3 Practice: Relational Model demo
-- Name: Jahria Zion
-- Last modified: 2025-09-09

prompt === Drop old tables (ok if they don't exist) ===
drop table enrollments cascade constraints;
drop table courses     cascade constraints;
drop table students    cascade constraints;

prompt === Define relations (tables) with keys ===
create table students (
  sid    integer primary key,
  sname  varchar2(40) not null,
  major  varchar2(20)
);

create table courses (
  cid    integer primary key,
  title  varchar2(60) not null,
  dept   varchar2(10) not null
);

create table enrollments (
  sid     integer not null,
  cid     integer not null,
  grade   varchar2(2),
  constraint pk_enrollments primary key (sid, cid),
  constraint fk_enrollments_sid foreign key (sid) references students(sid),
  constraint fk_enrollments_cid foreign key (cid) references courses(cid)
);

prompt === Load a few tuples (rows) ===
insert into students values (1,'Ava Torres','CS');
insert into students values (2,'Ben Kim','Math');
insert into students values (3,'Cara Lee','CS');

insert into courses  values (101,'Databases','CS');
insert into courses  values (102,'Discrete Math','MATH');
insert into courses  values (103,'Networks','CS');

insert into enrollments values (1,101,'A');
insert into enrollments values (1,102,'B');
insert into enrollments values (2,102,'A');
insert into enrollments values (3,101,'B');
insert into enrollments values (3,103,null);

prompt === Selection: only CS students ===
select * from students
where major = 'CS';

prompt === Projection: just student names (distinct) ===
select distinct sname
from students;

prompt === Join: who takes which course (PK/FK join) ===
select s.sname, c.title, e.grade
from   enrollments e
join   students s on s.sid = e.sid
join   courses  c on c.cid = e.cid
order  by s.sname, c.title;

prompt === Natural join taste (works when names match) ===
create or replace view v_enroll as
select sid, cid, grade from enrollments;

select s.sname, c.title, v.grade
from   (students s natural join v_enroll v)
       join courses c on c.cid = v.cid
order  by s.sname, c.title;

