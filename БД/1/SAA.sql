create table SAA_t(x number(3), s varchar(50));

insert into SAA_t(x,s)
values(1,'Book1');

insert into SAA_t(x,s)
values(2,'Book2');

insert into SAA_t(x,s)
values(3,'Book3');
commit;
delete from SAA_t1 where
id=3;
select * from SAA_t;

UPDATE SAA_t
set s='UpdateBook1'
where x=1;
update SAA_t
set s='UpdateBook2'
where x=2;
commit;
--
select *
from SAA_t
where x>1;
--
select count(*) as count_rows
from SAA_t;

select sum(x) as sum_rows
from SAA_t;

select max(x) as max_rows
from SAA_t;

delete from SAA_t
where x=1;
commit;

create table SAA_t1(
id number(3) primary key,
SAA_id number(3) references SAA_t(x),
discr varchar(50));

select * from SAA_t1;

insert into SAA_t1(id,SAA_id,discr)
values (1,1,'DescriptionBook1');

insert into SAA_t1(id,SAA_id,discr)
values (2,2,'DescriptionBook2');

insert into SAA_t1(id,SAA_id,discr)
values(3,3,'DescriptionBook3');
commit;

alter table SAA_t
add constraint pk_key primary key(x);

select t.x,t.s,t1.SAA_id,t1.discr
from SAA_t t
inner join SAA_t1 t1
on t.x=t1.SAA_id;

select t.x,t.s,t1.SAA_id,t1.discr
from SAA_t t
right join SAA_t1 t1
on t.x=t1.SAA_id;

select t.x,t.s,t1.SAA_id,t1.discr
from SAA_t t
left join SAA_t1 t1
on t.x=t1.SAA_id;

drop table SAA_t1;
drop table SAA_t;
