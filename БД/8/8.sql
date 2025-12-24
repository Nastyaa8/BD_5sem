--подключение
SET SERVEROUTPUT ON;

--создание таблиц
CREATE TABLE auditorium_type (
    auditorium_type     VARCHAR2(20) PRIMARY KEY,
    auditorium_typename VARCHAR2(100)
);

INSERT INTO auditorium_type VALUES ('LECT', 'Лекционная');
INSERT INTO auditorium_type VALUES ('LAB',  'Лабораторная');
INSERT INTO auditorium_type VALUES ('COMP', 'Компьютерный класс');
COMMIT;

CREATE TABLE auditorium (
    auditorium          VARCHAR2(20) PRIMARY KEY,
    auditorium_name     VARCHAR2(100),
    auditorium_capacity NUMBER,
    auditorium_type     VARCHAR2(20),
    CONSTRAINT fk_aud_type FOREIGN KEY (auditorium_type)
        REFERENCES auditorium_type(auditorium_type)
);

INSERT INTO auditorium VALUES ('A101', 'Аудитория 101', 120, 'LECT');
INSERT INTO auditorium VALUES ('A202', 'Аудитория 202', 30,  'LAB');
INSERT INTO auditorium VALUES ('A303', 'Компьютерный класс 303', 25, 'COMP');
INSERT INTO auditorium VALUES ('A304', 'Компьютерный класс 303', 45, 'COMP');INSERT INTO auditorium VALUES ('A305', 'Компьютерный класс 303', 50, 'COMP');
INSERT INTO auditorium VALUES ('A306', 'Компьютерный класс 303', 67, 'COMP');
INSERT INTO auditorium VALUES ('A307', 'Компьютерный класс 303', 72, 'COMP');
INSERT INTO auditorium VALUES ('A308', 'Компьютерный класс 303', 12, 'COMP');
INSERT INTO auditorium VALUES ('A309', 'Компьютерный класс 303', 17, 'COMP');
COMMIT;

CREATE TABLE faculty (
    faculty      VARCHAR2(20) PRIMARY KEY,
    faculty_name VARCHAR2(100)
);

INSERT INTO faculty VALUES ('IT', 'Факультет информационных технологий');
INSERT INTO faculty VALUES ('HTIT', 'Факультет химических технологий и техники');
COMMIT;

CREATE TABLE pulpit (
    pulpit      VARCHAR2(20) PRIMARY KEY,
    pulpit_name VARCHAR2(100),
    faculty     VARCHAR2(20),
    CONSTRAINT fk_pulpit_faculty FOREIGN KEY (faculty)
        REFERENCES faculty(faculty)
);

INSERT INTO pulpit VALUES ('ISIT', 'Кафедра ИСиТ', 'IT');
INSERT INTO pulpit VALUES ('POIT', 'Кафедра ПОИТ', 'IT');

COMMIT;

CREATE TABLE teacher (
    teacher      VARCHAR2(20) PRIMARY KEY,
    teacher_name VARCHAR2(100),
    pulpit       VARCHAR2(20),
    pulpit_name  VARCHAR2(100),
    CONSTRAINT fk_teacher_pulpit FOREIGN KEY (pulpit)
        REFERENCES pulpit(pulpit)
);

INSERT INTO teacher VALUES ('T1', 'Иванов И.И.', 'ISIT', 'Кафедра ИСиТ');
INSERT INTO teacher VALUES ('T3', 'Иванова А.А.', 'ISIT', 'Кафедра ИСиТ');
INSERT INTO teacher VALUES ('T2', 'Петров П.П.', 'POIT', 'Кафедра ПОИТ');
INSERT INTO teacher VALUES ('T4', 'Петров П.П.', 'POIT', 'Кафедра ПОИТ');
INSERT INTO teacher VALUES ('T5', 'Петров П.П.', 'POIT', 'Кафедра ПОИТ');
INSERT INTO teacher VALUES ('T6', 'Петров П.П.', 'POIT', 'Кафедра ПОИТ');
COMMIT;

CREATE TABLE subject (
    subject      VARCHAR2(20) PRIMARY KEY,
    subject_name VARCHAR2(100),
    pulpit       VARCHAR2(20),
    pulpit_name  VARCHAR2(100),
    CONSTRAINT fk_subject_pulpit FOREIGN KEY (pulpit)
        REFERENCES pulpit(pulpit)
);

INSERT INTO subject VALUES ('DB', 'Базы данных', 'ISIT', 'Кафедра ИСиТ');
INSERT INTO subject VALUES ('OOP', 'Объектно-ориентированное программирование', 'POIT', 'Кафедра ПОИТ');
COMMIT;

-- 1. Минимальный блок
BEGIN
  NULL; 
END;

-- 2. 
BEGIN
  DBMS_OUTPUT.PUT_LINE('Hello World!');
END;
-- 3. 
BEGIN
  DECLARE
    v_num NUMBER := 1;
    v_den NUMBER := 0;
    v_result NUMBER;
  BEGIN
    v_result := v_num / v_den;
  EXCEPTION
    WHEN OTHERS THEN
      DBMS_OUTPUT.PUT_LINE('Сообщение об ошибке: ' || SQLCODE);
      DBMS_OUTPUT.PUT_LINE('Номер ошибки: ' || SQLERRM);
  END;
END;

--4
BEGIN
    
    DBMS_OUTPUT.PUT_LINE('Внешний блок начинается');

    BEGIN 
        DBMS_OUTPUT.PUT_LINE('  Внутренний блок начинается');

        DECLARE
            x NUMBER;
        BEGIN
            
            x := 1 / 0;
        EXCEPTION
            WHEN ZERO_DIVIDE THEN
                DBMS_OUTPUT.PUT_LINE('  Внутренний блок: поймано деление на ноль');
        END;

        DBMS_OUTPUT.PUT_LINE('  Внутренний блок продолжается после обработки исключения');
    END;

    DBMS_OUTPUT.PUT_LINE('Внешний блок продолжается после внутреннего блока');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Внешний блок: поймано другое исключение');
END;
/
--5
show parameter plsql_warnings; 
--6

select keyword from v_$reserved_words
where length = 1 and keyword != 'A';

--7

select keyword from v_$reserved_words
where length > 1 and keyword != 'A' order by keyword;

--8
SELECT name, value
FROM v$parameter
WHERE name LIKE '%plsql%'
ORDER BY name;
 SHOW PARAMETER plsql;
 --9
BEGIN
    DBMS_OUTPUT.PUT_LINE('Привет, PL/SQL!');
    
END;
/
--10
DECLARE
    v_capacity NUMBER := 120;
    v_used     NUMBER := 30;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Всего мест: ' || v_capacity || ', использовано: ' || v_used);
END;
/
--11
DECLARE
    v_capacity NUMBER := 120;
    v_used     NUMBER := 30;
    v_free     NUMBER;
    v_rem      NUMBER;
BEGIN
    v_free := v_capacity - v_used;
    v_rem := MOD(v_capacity, v_used);  
    DBMS_OUTPUT.PUT_LINE('Свободных мест: ' || v_free);
    DBMS_OUTPUT.PUT_LINE('Остаток при делении: ' || v_rem);
END;
/
--12
DECLARE
    v_price NUMBER(6,2) := 1234.56;  
BEGIN
    DBMS_OUTPUT.PUT_LINE('Цена: ' || v_price);
END;
/
--13
DECLARE
    v_num1 NUMBER(6,-1) := 12345; 
    v_num2 NUMBER(6,-2) := 12345;  
BEGIN
    DBMS_OUTPUT.PUT_LINE('v_num1 = ' || v_num1);  
    DBMS_OUTPUT.PUT_LINE('v_num2 = ' || v_num2);  
END;
/
--14
DECLARE
    v_float BINARY_FLOAT := 3.14; 
BEGIN
    DBMS_OUTPUT.PUT_LINE('v_float = ' || v_float);
END;
/
--15
DECLARE
    v_double BINARY_DOUBLE := 3.1415926535;  
BEGIN
    DBMS_OUTPUT.PUT_LINE('v_double = ' || v_double);
END;
/
--16
DECLARE
    v_big NUMBER := 1.2E3;   -- 1200
    v_small NUMBER := 4.5E-2; -- 0.045
BEGIN
    DBMS_OUTPUT.PUT_LINE('Большое число: ' || v_big);
    DBMS_OUTPUT.PUT_LINE('Малое число: ' || v_small);
END;
/
--17
DECLARE
    v_is_lab BOOLEAN := TRUE;  -- флаг лабораторной аудитории
BEGIN
    DBMS_OUTPUT.PUT_LINE('v_is_lab = ' || CASE WHEN v_is_lab THEN 'TRUE' ELSE 'FALSE' END);
END;
/
--18
DECLARE
    c_type     CONSTANT VARCHAR2(20) := 'LECT';
    c_letter   CONSTANT CHAR(1)     := 'L';
    c_capacity CONSTANT NUMBER      := 120;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Тип: ' || c_type || ', буква: ' || c_letter || ', вместимость: ' || (c_capacity + 0));
END;
/
--19
DECLARE
    v_capacity auditorium.auditorium_capacity%TYPE;  -- тип как у столбца auditorium_capacity
BEGIN
    v_capacity := 50;
    DBMS_OUTPUT.PUT_LINE('Вместимость аудитории = ' || v_capacity);
END;
/
--20
DECLARE
    v_auditorium auditorium%ROWTYPE;  -- вся строка таблицы auditorium
BEGIN
    v_auditorium.auditorium      := 'A404';
    v_auditorium.auditorium_name := 'Новая аудитория';
    v_auditorium.auditorium_capacity := 40;
    v_auditorium.auditorium_type := 'LECT';

    DBMS_OUTPUT.PUT_LINE(
        v_auditorium.auditorium || ' ' || 
        v_auditorium.auditorium_name || ' ' || 
        v_auditorium.auditorium_capacity || ' ' || 
        v_auditorium.auditorium_type
    );
END;
/
--22
DECLARE
    v_num NUMBER := 5;
BEGIN
    IF v_num > 10 THEN
        DBMS_OUTPUT.PUT_LINE('v_num > 10');
    ELSIF v_num = 5 THEN
        DBMS_OUTPUT.PUT_LINE('v_num = 5');
    ELSE
        DBMS_OUTPUT.PUT_LINE('v_num <= 10 и не равно 5');
    END IF;
END;
/
--23
DECLARE
    v_day NUMBER := 3;
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        CASE v_day
            WHEN 1 THEN 'Понедельник'
            WHEN 2 THEN 'Вторник'
            WHEN 3 THEN 'Среда'
            ELSE 'Другое'
        END
    );
END;
/
--24
DECLARE
    v_count NUMBER := 1;
BEGIN
    LOOP
        DBMS_OUTPUT.PUT_LINE('Шаг ' || v_count);
        v_count := v_count + 1;
        EXIT WHEN v_count > 3;  -- условие выхода
    END LOOP;
END;
/
--25
DECLARE
    v_count NUMBER := 1;
BEGIN
    WHILE v_count <= 3 LOOP
        DBMS_OUTPUT.PUT_LINE('Шаг ' || v_count);
        v_count := v_count + 1;
    END LOOP;
END;
/
--26
BEGIN
    FOR i IN 1..3 LOOP
        DBMS_OUTPUT.PUT_LINE('Шаг ' || i);
    END LOOP;
END;
/