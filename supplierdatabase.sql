create database supplier;

create table supplier (supplier_id int, name varchar(40), city varchar(30), primary key(supplier_id));
create table part(part_id int, pname varchar(40), color varchar(10), primary key(part_id));
create table catalog(sid int, pid int, cost int, foreign key(sid) references supplier(supplier_id), foreign key(pid) references part(part_id));

INSERT INTO supplier VALUES (1, 'Acme Widget', 'New York');
INSERT INTO supplier VALUES (2, 'ABC Traders', 'Chicago');
INSERT INTO supplier VALUES (3, 'XYZ Supplies', 'Boston');
INSERT INTO supplier VALUES (4, 'Delta', 'Seattle');

INSERT INTO part VALUES (104, 'Washer', 'Yellow');
INSERT INTO part VALUES (101, 'Bolt', 'Red');
INSERT INTO part VALUES (102, 'Nut', 'Blue');
INSERT INTO part VALUES (103, 'Screw', 'Green');

INSERT INTO catalog VALUES (1, 101, 50);
INSERT INTO catalog VALUES (1, 102, 30);
INSERT INTO catalog VALUES (2, 103, 40);
INSERT INTO catalog VALUES (3, 101, 60);
INSERT INTO catalog VALUES (3, 103, 25);

select * from supplier;
select * from part;
select * from catalog;

select pname from part where part_id= some(select pid from catalog);
select name from supplier s where(select COUNT(distinct pid) FROM catalog c WHERE c.sid = s.supplier_id) = (SELECT COUNT(*) FROM part);

select name from supplier where supplier_id in (select sid from catalog where pid in (select part_id from part where color = 'Red'));
select p.pname from part p join catalog c on c.pid = p.part_id where c.sid = (select supplier_id from supplier where name = 'acme widget') group by p.part_id, p.pname having count(distinct c.sid) = 1;   

select sid from catalog c where cost > (select avg(cost) from catalog ca where c.pid = ca.pid) group by sid;
select sid, cost from catalog c where cost in (select max(cost) from catalog ca group by pid having ca.pid = c.pid) group by pid;

select p.pname, s.name from part p join supplier s join catalog c on s.supplier_id = c.sid and p.part_id = c.pid and c.cost = (select max(cost) from catalog);
select name from supplier where not exists(select sid from catalog where pid in (select part_id from part where color = 'RED') and sid = supplier.supplier_id);