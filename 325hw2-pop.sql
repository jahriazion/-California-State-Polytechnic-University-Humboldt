cat > 325hw2-pop.sql <<'SQL'
-- 325hw2-pop.sql
set echo on

prompt === Reset contents ===
delete from rental;
delete from video;
delete from client;

prompt === Insert CLIENT rows ===
insert into client (cli_id, cli_lname, cli_fname, cli_phone) values ('000A','Alpha','Ann','000-0001');
insert into client (cli_id, cli_lname, cli_fname, cli_phone) values ('111B','Beta','Bob','111-1112');
insert into client (cli_id, cli_lname, cli_fname, cli_phone) values ('222B','Beta','Ann','222-2223');
insert into client (cli_id, cli_lname, cli_fname, cli_phone) values ('333C','Carlos','David','333-3334');
insert into client (cli_id, cli_lname, cli_fname, cli_phone) values ('444D','Delta','Edie','111-1112');

prompt === Insert VIDEO rows ===
insert into video (vid_id, vid_format, vid_purchase_date, vid_rental_price, vid_length)
values ('00000D','DVD',    date '2020-01-10', 1.99,  73);
insert into video (vid_id, vid_format, vid_purchase_date, vid_rental_price, vid_length)
values ('11111H','HD-DVD', date '2021-02-20', 4.99,  91);
insert into video (vid_id, vid_format, vid_purchase_date, vid_rental_price, vid_length)
values ('22222B','BluRay', date '2019-03-30', 1.99, 105);
insert into video (vid_id, vid_format, vid_purchase_date, vid_rental_price, vid_length)
values ('33333H','HD-DVD', date '2021-02-20', 3.99,  69);
insert into video (vid_id, vid_format, vid_purchase_date, vid_rental_price, vid_length)
values ('44444B','BluRay', date '2017-04-04', 0.99,  91);

prompt === Insert RENTAL rows ===
insert into rental (cli_id, vid_id) values ('111B','11111H');
insert into rental (cli_id, vid_id) values ('222B','00000D');
insert into rental (cli_id, vid_id) values ('222B','22222B');
insert into rental (cli_id, vid_id) values ('333C','22222B');
insert into rental (cli_id, vid_id) values ('333C','00000D');
insert into rental (cli_id, vid_id) values ('333C','11111H');
insert into rental (cli_id, vid_id) values ('000A','44444B');

prompt === Extra rows (optional) ===
insert into client (cli_id, cli_lname, cli_fname, cli_phone) values ('555E','Echo','Fran','555-5555');
insert into video (vid_id, vid_format, vid_purchase_date, vid_rental_price, vid_length)
values ('55555D','DVD', date '2020-05-05', 2.49, 88);
insert into rental (cli_id, vid_id) values ('555E','55555D');

commit;
prompt Rows inserted.
