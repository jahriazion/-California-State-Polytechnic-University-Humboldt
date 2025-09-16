cat > 325hw2-use.sql <<'SQL'
-- 325hw2-use.sql
set echo on

spool 325hw2-out.txt

prompt ===== CS 325 HW02 — Jahria Zion =====
prompt Run date: &&_DATE

prompt === Client structure ===
describe client
prompt === Client contents ===
select * from client order by cli_id;

prompt === Video structure ===
describe video
prompt === Video contents ===
select * from video order by vid_id;

prompt === Rental structure ===
describe rental
prompt === Rental contents ===
select * from rental order by cli_id, vid_id;

spool off
