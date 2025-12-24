
------------------2--------------------
CREATE SEQUENCE S1
START WITH 1000
INCREMENT BY 10
NOMINVALUE
NOMAXVALUE
NOCYCLE
NOCACHE
NOORDER;

SELECT S1.NEXTVAL FROM DUAL;
SELECT S1.NEXTVAL FROM DUAL;
SELECT S1.NEXTVAL FROM DUAL;

SELECT S1.CURRVAL FROM DUAL;

------------------3--------------------
CREATE SEQUENCE S2
START WITH 10
INCREMENT BY 10
MAXVALUE 100
NOCYCLE;

SELECT S2.NEXTVAL FROM DUAL CONNECT BY LEVEL <= 10;

SELECT S2.NEXTVAL FROM DUAL; 

------------------4--------------------
DROP SEQUENCE S3;
create sequence S3
start with 10
increment by -10
minvalue -100
maxvalue 10
nocycle
order

select S3.nextval from dual connect by level <=12;
SELECT S3.CURRVAL FROM DUAL;
select S3.nextval FROM DUAL; 
------------------5--------------------
create sequence S4
start with 10
increment by 1
minvalue 10
maxvalue 16
cycle
cache 5
noorder;

select S4.nextval from dual connect by level <=7;

select S4.nextval FROM DUAL; 

------------------6--------------------
select * from user_sequences;

------------------7--------------------

drop sequence S1;
drop sequence S2;
drop sequence S3;
drop sequence S4;

CREATE TABLE T1 (
    N1 NUMBER(20),
    N2 NUMBER(20),
    N3 NUMBER(20),
    N4 NUMBER(20)
);

INSERT INTO T1 VALUES (S1.NEXTVAL, S2.NEXTVAL, S3.NEXTVAL, S4.NEXTVAL);
INSERT INTO T1 VALUES (S1.NEXTVAL, S2.NEXTVAL, S3.NEXTVAL, S4.NEXTVAL);
INSERT INTO T1 VALUES (S1.NEXTVAL, S2.NEXTVAL, S3.NEXTVAL, S4.NEXTVAL);
INSERT INTO T1 VALUES (S1.NEXTVAL, S2.NEXTVAL, S3.NEXTVAL, S4.NEXTVAL);
INSERT INTO T1 VALUES (S1.NEXTVAL, S2.NEXTVAL, S3.NEXTVAL, S4.NEXTVAL);
INSERT INTO T1 VALUES (S1.NEXTVAL, S2.NEXTVAL, S3.NEXTVAL, S4.NEXTVAL);
INSERT INTO T1 VALUES (S1.NEXTVAL, S2.NEXTVAL, S3.NEXTVAL, S4.NEXTVAL);
COMMIT;
select * from T1;
------------------8--------------------
CREATE CLUSTER ABC (
    X NUMBER(10),
    V VARCHAR2(12)
) HASHKEYS 200 SIZE 200;
------------------9--------------------
CREATE TABLE A (
    XA NUMBER(10),
    VA VARCHAR2(12),
    SA VARCHAR2(50)
) CLUSTER ABC(XA, VA);

------------------10--------------------
CREATE TABLE B (
    XB NUMBER(10),
    VB VARCHAR2(12),
    SB NUMBER(5)
) CLUSTER ABC(XB, VB);
------------------11--------------------
CREATE TABLE C (
    XC NUMBER(10),
    VC VARCHAR2(12),
    SC DATE
) CLUSTER ABC(XC, VC);

INSERT INTO A VALUES (10, 'Test1', 'Data A');
INSERT INTO B VALUES (10, 'Test1', 999);
INSERT INTO C VALUES (10, 'Test1', SYSDATE);
COMMIT;


SELECT A.XA, A.VA, A.SA, B.SB, C.SC
FROM A, B, C
WHERE A.XA = B.XB AND A.VA = B.VB
AND A.XA = C.XC AND A.VA = C.VC
AND A.XA = 10 AND A.VA = 'Test1';
------------------12--------------------
select * from user_tables where TABLE_NAME IN('T1', 'A', 'B', 'C');
select * from user_clusters;
------------------13--------------------
CREATE SYNONYM MY_C FOR SAA_CORE.C;
SELECT * FROM MY_C; 
------------------14--------------------
CREATE PUBLIC SYNONYM PUBLIC_B FOR SAA_CORE.B;
select * from PUBLIC_B;
------------------15--------------------
drop table A;
drop table B;
CREATE TABLE A (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(50),
    department_id NUMBER
);

CREATE TABLE B (
    dept_id NUMBER PRIMARY KEY,
    dept_name VARCHAR2(50)
);

ALTER TABLE A ADD CONSTRAINT fk_dept 
FOREIGN KEY (department_id) REFERENCES B(dept_id);

INSERT INTO B VALUES (1, 'IT');
INSERT INTO B VALUES (2, 'HR');
INSERT INTO B VALUES (3, 'Finance');

INSERT INTO A VALUES (1, 'Марго', 1);
INSERT INTO A VALUES (2, 'Вика', 2);
INSERT INTO A VALUES (3, 'Настя', 1);
INSERT INTO A VALUES (4, 'Даша', 3);

COMMIT;

CREATE VIEW V1 AS
SELECT A.id, A.name, B.dept_name
FROM A
INNER JOIN B ON A.department_id = B.dept_id;


SELECT * FROM V1;
------------------16--------------------
CREATE MATERIALIZED VIEW MV
REFRESH COMPLETE NEXT SYSDATE + 2/1440
AS
SELECT A.id, A.name, B.dept_name
FROM A
INNER JOIN B ON A.department_id = B.dept_id;

SELECT * FROM MV;

SELECT mview_name, last_refresh_type, last_refresh_date 
FROM user_mviews;





commit;



DROP MATERIALIZED VIEW MV;
DROP VIEW V1;

DROP SYNONYM MY_C;
DROP PUBLIC SYNONYM PUBLIC_B;

DROP TABLE C;
DROP TABLE B;
DROP TABLE A;

DROP TABLE T1;

DROP SEQUENCE S1;
DROP SEQUENCE S2;
DROP SEQUENCE S3;
DROP SEQUENCE S4;

DROP CLUSTER ABC INCLUDING TABLES;

