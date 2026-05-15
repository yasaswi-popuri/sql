create database k;
use k;
create table sailors (
    sid int primary key,
    name varchar(255),
    rating int,
    age decimal(4, 1)
);
insert into sailors (sid, name, rating, age) values
(1, 'dustin', 7, 45.0),
(2, 'brutus', 1, 33.0),
(3, 'laura', 8, 55.5),
(4, 'andy', 8, 25.5),
(5, 'rusty', 10, 35.5),
(6, 'horatio', 7, 35.0),
(7, 'zelda', 10, 16.0),
(8, 'horatio', 9, 35.0),
(9, 'amy', 3, 25.5),
(10, 'bob', 3, 63.5);

create table boats (
    bid int primary key,
    name varchar(255),
    color varchar(255)
);

insert into boats (bid, name, color) values
(1, 'interlake', 'blue'),
(2, 'interlake', 'red'),
(3, 'clipper', 'green'),
(4, 'marine', 'red');

create table reservation (
    rid int primary key,
    sid int,
    bid int,
    date date,
    duration int,
    foreign key (sid) references sailors(sid),
    foreign key (bid) references boats(bid)
);

insert into reservation (rid, sid, bid, date, duration) values
(1, 1, 1, '2007-10-10', 60),
(2, 1, 2, '2007-10-10', 60),
(3, 1, 3, '2007-10-08', 60),
(4, 1, 4, '2007-10-07', 90),
(5, 3, 2, '2007-11-10', 90),
(6, 3, 3, '2007-11-06', 60),
(7, 3, 4, '2007-11-12', 90),
(8, 6, 1, '2007-09-05', 60),
(9, 6, 2, '2007-09-08', 60),
(10, 7, 3, '2007-09-08', 60);
select * from sailors;
select *from boats;
select *from reservation;
select age,name from sailors;
select name from sailors where rating>8;
alter table sailors add column income float(10);
set sql_safe_updates=0;
update sailors set income='1000'where sid=1;
select *from sailors;
update boats set color='indigo'where color='blue';
select name from sailors where name="distinct";
desc sailors;
select name from sailors where sid in (select sid from reservation where bid=1);
select name from sailors where sid in (select sid from reservation where bid 
in (select bid from boats where color='red'));
select color from boats where bid in (select bid from reservation where sid 
in(select sid from sailors where name= 'Zelda'));
select name from sailors where sid in(select sid from reservation where rdate='11/10/07');
select bid from reservation where sid in(select sid from sailors where name='dustin');
select name from sailors where sid in (select sid from reservation where bid between 1 and 4);
select name from sailors where sid in(select sid from reservation where bid 
in(select bid from boats where color in('red','green')));
select sid from sailors where rating=10 or sid in(select sid from reservation where bid=1);
select name from sailors where sid in(select sid from reservation where bid 
in(select bid from boats where color='red'))and sid in(select sid from reservation where bid 
in(select bid from boats where color='green'));
select sid from sailors where sid in(select sid from reservation where bid 
in(select bid from boats where color='red'))and sid not in(select sid from reservation where bid 
in(select bid from boats where color='green'));
