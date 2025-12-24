SET SERVEROUTPUT ON;
alter database open;            
SELECT file_name 
FROM dba_data_files;
-- 1. Создаем Tablespaces 
CREATE TABLESPACE TS_RANGE_1 
DATAFILE 'D:\APP\HASEE\ORADATA\ORCL\E1A8092E174040F781F81501B407E34A\DATAFILE\range_1.dat' 
SIZE 10M AUTOEXTEND ON MAXSIZE 100M;

CREATE TABLESPACE TS_RANGE_2 
DATAFILE 'D:\APP\HASEE\ORADATA\ORCL\E1A8092E174040F781F81501B407E34A\DATAFILE\range_2.dat' 
SIZE 10M AUTOEXTEND ON MAXSIZE 100M;

CREATE TABLESPACE TS_RANGE_3 
DATAFILE 'D:\APP\HASEE\ORADATA\ORCL\E1A8092E174040F781F81501B407E34A\DATAFILE\range_3.dat' 
SIZE 10M AUTOEXTEND ON MAXSIZE 100M;

CREATE TABLESPACE TS_RANGE_MAX 
DATAFILE 'D:\APP\HASEE\ORADATA\ORCL\E1A8092E174040F781F81501B407E34A\DATAFILE\range_max.dat' 
SIZE 10M AUTOEXTEND ON MAXSIZE 100M;
-------------------------------------------------------------
-- ЗАДАНИЕ 1: T_RANGE (Диапазонное)
-------------------------------------------------------------
DROP TABLE T_RANGE;

CREATE TABLE T_RANGE (
    num NUMBER,
    time DATE
)
PARTITION BY RANGE (num) (
    PARTITION p_range_20 VALUES LESS THAN (20),
    PARTITION p_range_40 VALUES LESS THAN (40),
    PARTITION p_range_60 VALUES LESS THAN (60),
    PARTITION p_range_80 VALUES LESS THAN (80),
    PARTITION p_max      VALUES LESS THAN (MAXVALUE)
);

-- Проверка структуры
SELECT table_name, partition_name, high_value 
FROM user_tab_partitions WHERE table_name = 'T_RANGE';
-- вставка
INSERT INTO T_RANGE VALUES (55, SYSDATE);
SELECT 'Секция 40-60' as info, num FROM T_RANGE PARTITION (p_range_60);
-------------------------------------------------------------
-- ЗАДАНИЕ 2: T_INTERVAL (Интервальное)
-------------------------------------------------------------
DROP TABLE T_INTERVAL;

CREATE TABLE T_INTERVAL (
    num NUMBER,
    time DATE
)
PARTITION BY RANGE (time)
INTERVAL (INTERVAL '1' MONTH)
(
    PARTITION p_old VALUES LESS THAN (TO_DATE('01-01-2025', 'DD-MM-YYYY')),
    PARTITION p_jan_25 VALUES LESS THAN (TO_DATE('01-02-2025', 'DD-MM-YYYY')),
    PARTITION p_feb_25 VALUES LESS THAN (TO_DATE('01-03-2025', 'DD-MM-YYYY'))
);

-- Проверка
SELECT table_name, partition_name, high_value 
FROM user_tab_partitions WHERE table_name = 'T_INTERVAL';
--вставка
INSERT INTO T_INTERVAL VALUES (20, TO_DATE('15.02.2025', 'DD.MM.YYYY'));
SELECT * FROM T_INTERVAL PARTITION (P_FEB_25);
INSERT INTO T_INTERVAL VALUES (40, TO_DATE('01.04.2025', 'DD.MM.YYYY'));
-------------------------------------------------------------
-- ЗАДАНИЕ 3: T_HASH (Хэш)
-------------------------------------------------------------
DROP TABLE T_HASH;

CREATE TABLE T_HASH (
    num NUMBER,
    vstr VARCHAR2(200)
)
PARTITION BY HASH (vstr)
(
    PARTITION p_hash_1,
    PARTITION p_hash_2,
    PARTITION p_hash_3,
    PARTITION p_hash_4
);

-- Проверка
SELECT table_name, partition_name 
FROM user_tab_partitions WHERE table_name = 'T_HASH';
--вставка
INSERT INTO T_HASH VALUES (1, 'sometext');
INSERT INTO T_HASH VALUES (2, 'othertext');
INSERT INTO T_HASH VALUES (3, 'moretext');
INSERT INTO T_HASH VALUES (4, 'texttext');
INSERT INTO T_HASH VALUES (5, 'oracle');
INSERT INTO T_HASH VALUES (6, 'java');
INSERT INTO T_HASH VALUES (7, 'sql');
INSERT INTO T_HASH VALUES (8, 'data');
COMMIT;
--проверка
SELECT 'P_HASH_1' as Partition, count(*) FROM T_HASH PARTITION (P_HASH_1)
UNION ALL
SELECT 'P_HASH_2', count(*) FROM T_HASH PARTITION (P_HASH_2)
UNION ALL
SELECT 'P_HASH_3', count(*) FROM T_HASH PARTITION (P_HASH_3)
UNION ALL
SELECT 'P_HASH_4', count(*) FROM T_HASH PARTITION (P_HASH_4);
-------------------------------------------------------------
-- ЗАДАНИЕ 4: T_LIST (Списочное)
-------------------------------------------------------------
DROP TABLE T_LIST;

CREATE TABLE T_LIST (
    num NUMBER,
    ch CHAR(1) 
)
PARTITION BY LIST (ch)
(
    PARTITION p_list_a_e VALUES ('a', 'e'),
    PARTITION p_list_f_j VALUES ('f', 'j'),
    PARTITION p_list_k_o VALUES ('k', 'o'),
    PARTITION p_list_def VALUES (DEFAULT)
);

-- Проверка
SELECT table_name, partition_name, high_value 
FROM user_tab_partitions WHERE table_name = 'T_LIST';

-------------------------------------------------------------
-- ЗАДАНИЕ 5: ВСТАВКА ДАННЫХ (INSERT)
-------------------------------------------------------------

-- 1. T_RANGE
TRUNCATE TABLE T_RANGE;
INSERT INTO T_RANGE VALUES (10, TO_DATE('02.01.2025', 'DD.MM.YYYY'));
INSERT INTO T_RANGE VALUES (30, TO_DATE('02.02.2025', 'DD.MM.YYYY'));
INSERT INTO T_RANGE VALUES (50, TO_DATE('02.03.2025', 'DD.MM.YYYY'));
INSERT INTO T_RANGE VALUES (70, TO_DATE('02.04.2025', 'DD.MM.YYYY'));
INSERT INTO T_RANGE VALUES (90, TO_DATE('02.05.2025', 'DD.MM.YYYY'));
COMMIT;

SELECT * FROM T_RANGE PARTITION (p_range_20);
SELECT * FROM T_RANGE PARTITION (p_max);

-- 2. T_INTERVAL 
INSERT INTO T_INTERVAL VALUES (1, TO_DATE('15.12.2024', 'DD.MM.YYYY')); -- В старое
INSERT INTO T_INTERVAL VALUES (2, TO_DATE('15.04.2025', 'DD.MM.YYYY')); -- В новую (Апрель)
INSERT INTO T_INTERVAL VALUES (3, TO_DATE('15.05.2025', 'DD.MM.YYYY')); -- В новую (Май)
COMMIT;

--системные имена 
SELECT partition_name, high_value FROM user_tab_partitions WHERE table_name = 'T_INTERVAL';


-- 4. T_LIST
INSERT INTO T_LIST VALUES (1, 'a');
INSERT INTO T_LIST VALUES (2, 'j');
INSERT INTO T_LIST VALUES (3, 'z'); -- Попадет в DEFAULT
COMMIT;

SELECT * FROM T_LIST PARTITION (p_list_def);

-------------------------------------------------------------
-- ЗАДАНИЕ 6: ROW MOVEMENT (UPDATE ключа)
-------------------------------------------------------------

-- T_RANGE
ALTER TABLE T_RANGE ENABLE ROW MOVEMENT;
UPDATE T_RANGE SET num = 10 WHERE num = 50;
COMMIT;

SELECT * FROM T_RANGE PARTITION (p_range_20); -- Пусто
SELECT * FROM T_RANGE PARTITION (p_range_60); -- Появилась строка

-- T_INTERVAL
ALTER TABLE T_INTERVAL ENABLE ROW MOVEMENT;
UPDATE T_INTERVAL SET time = TO_DATE('15.02.2025', 'DD.MM.YYYY') 
WHERE time = TO_DATE('15.04.2025', 'DD.MM.YYYY');
COMMIT;

--новая
SELECT * FROM T_INTERVAL PARTITION (P_FEB_25);
--старая
SELECT * FROM T_INTERVAL PARTITION (SYS_P1092);



-- T_HASH
ALTER TABLE T_HASH ENABLE ROW MOVEMENT;
UPDATE T_HASH SET vstr = 'python' WHERE vstr = 'java';
COMMIT;

SELECT 'P_HASH_1' as p, vstr FROM T_HASH PARTITION (P_HASH_1) WHERE vstr = 'java'
UNION ALL
SELECT 'P_HASH_2', vstr FROM T_HASH PARTITION (P_HASH_2) WHERE vstr = 'java'
UNION ALL
SELECT 'P_HASH_3', vstr FROM T_HASH PARTITION (P_HASH_3) WHERE vstr = 'java'
UNION ALL
SELECT 'P_HASH_4', vstr FROM T_HASH PARTITION (P_HASH_4) WHERE vstr = 'java';




-- T_LIST
ALTER TABLE T_LIST ENABLE ROW MOVEMENT;
UPDATE T_LIST SET ch = 'z' WHERE ch = 'a';
COMMIT;


SELECT * FROM T_LIST PARTITION (p_list_a_e);--старое

SELECT * FROM T_LIST PARTITION (p_list_def);--новое

-------------------------------------------------------------
-- ЗАДАНИЕ 7: MERGE (Объединение секций)
-------------------------------------------------------------
-- Объединяем секции <20 и <40 в одну
ALTER TABLE T_RANGE 
MERGE PARTITIONS p_range_20, p_range_40 INTO PARTITION p_range_merged;

SELECT partition_name FROM user_tab_partitions WHERE table_name = 'T_RANGE';

-------------------------------------------------------------
-- ЗАДАНИЕ 8: SPLIT (Разделение секций)
-------------------------------------------------------------
-- Разделяем p_range_merged обратно (по границе 20)
ALTER TABLE T_RANGE 
SPLIT PARTITION p_range_merged AT (20) 
INTO (PARTITION p_range_20, PARTITION p_range_40);

SELECT partition_name FROM user_tab_partitions WHERE table_name = 'T_RANGE';

-------------------------------------------------------------
-- ЗАДАНИЕ 9: EXCHANGE (Обмен с таблицей)
-------------------------------------------------------------

DROP TABLE T_BUF;
CREATE TABLE T_BUF (
    num NUMBER,
    time DATE
);

INSERT INTO T_BUF VALUES (555, SYSDATE);
COMMIT;

ALTER TABLE T_RANGE 
EXCHANGE PARTITION p_range_20 
WITH TABLE T_BUF WITHOUT VALIDATION;


SELECT * FROM T_RANGE PARTITION (p_range_20); 
SELECT * FROM T_BUF; 
