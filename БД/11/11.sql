SET SERVEROUTPUT ON;
alter database open;
GRANT CREATE TRIGGER TO SAA_CORE;
GRANT ALTER ANY TRIGGER TO SAA_CORE;
GRANT DROP ANY TRIGGER TO SAA_CORE;
SHOW CON_NAME;
GRANT CREATE TRIGGER TO SAACORE;
GRANT CREATE ANY TRIGGER TO SAACORE;
--1.
DECLARE
    PROCEDURE GET_TEACHERS (PCODE IN TEACHER.PULPIT%TYPE) 
    IS
        v_found BOOLEAN := FALSE;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Список преподавателей кафедры ' || PCODE || ':');
        DBMS_OUTPUT.PUT_LINE('-------------------------------------------');

        FOR rec IN (SELECT teacher_name FROM TEACHER WHERE pulpit = PCODE) 
        LOOP
            DBMS_OUTPUT.PUT_LINE('- ' || rec.teacher_name);
            v_found := TRUE;
        END LOOP;

        IF NOT v_found THEN
            DBMS_OUTPUT.PUT_LINE('На этой кафедре преподавателей нет.');
        END IF;
    END GET_TEACHERS;
--тест
BEGIN
    
    GET_TEACHERS('ISIT');
    GET_TEACHERS('POIT1');
END;
/
--2.
DECLARE
    v_total NUMBER;
    v_dept  TEACHER.PULPIT%TYPE := 'POIT';

    FUNCTION GET_NUM_TEACHERS (PCODE IN TEACHER.PULPIT%TYPE) 
    RETURN NUMBER 
    IS
        v_count NUMBER := 0;
    BEGIN
        SELECT COUNT(*) 
        INTO v_count
        FROM TEACHER
        WHERE pulpit = PCODE;
        
        RETURN v_count;
    END GET_NUM_TEACHERS;

BEGIN
    v_total := GET_NUM_TEACHERS('ISIT');
    DBMS_OUTPUT.PUT_LINE('Количество преподавателей на кафедре ISIT: ' || v_total);
    
    DBMS_OUTPUT.PUT_LINE('Количество преподавателей на кафедре ' || v_dept || ': ' || GET_NUM_TEACHERS(v_dept));
END;
/
--3.
DECLARE 
    PROCEDURE GET_TEACHERS (FCODE IN FACULTY.FACULTY%TYPE) 
    IS
        v_found BOOLEAN := FALSE;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('=== Преподаватели факультета ' || FCODE || ' ===');
        
        FOR rec IN (
            SELECT t.teacher_name, p.pulpit_name
            FROM teacher t
            JOIN pulpit p ON t.pulpit = p.pulpit
            WHERE p.faculty = FCODE
        ) LOOP
            DBMS_OUTPUT.PUT_LINE('Преподаватель: ' || rec.teacher_name || ' (Кафедра: ' || rec.pulpit_name || ')');
            v_found := TRUE;
        END LOOP;

        IF NOT v_found THEN
            DBMS_OUTPUT.PUT_LINE('Преподаватели не найдены для данного факультета.');
        END IF;
        DBMS_OUTPUT.PUT_LINE(' ');
    END GET_TEACHERS;

   
    PROCEDURE GET_SUBJECTS (PCODE IN SUBJECT.PULPIT%TYPE) 
    IS
        v_found BOOLEAN := FALSE;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('=== Дисциплины кафедры ' || PCODE || ' ===');
        
        FOR rec IN (
            SELECT subject_name 
            FROM subject 
            WHERE pulpit = PCODE
        ) LOOP
            DBMS_OUTPUT.PUT_LINE('- ' || rec.subject_name);
            v_found := TRUE;
        END LOOP;

        IF NOT v_found THEN
            DBMS_OUTPUT.PUT_LINE('Дисциплины не найдены для данной кафедры.');
        END IF;
        DBMS_OUTPUT.PUT_LINE(' ');
    END GET_SUBJECTS;

BEGIN
  
    GET_TEACHERS('IT');  
    
    GET_SUBJECTS('ISIT');  
    GET_SUBJECTS('POIT');  
END;
/
--4.
DECLARE
   
    v_num_teachers NUMBER;
    v_num_subjects NUMBER;

 
    FUNCTION GET_NUM_TEACHERS (FCODE IN FACULTY.FACULTY%TYPE) 
    RETURN NUMBER 
    IS
        v_count NUMBER := 0;
    BEGIN
        SELECT COUNT(*) 
        INTO v_count
        FROM teacher t
        JOIN pulpit p ON t.pulpit = p.pulpit
        WHERE p.faculty = FCODE;
        
        RETURN v_count;
    END GET_NUM_TEACHERS;

  
    FUNCTION GET_NUM_SUBJECTS (PCODE IN SUBJECT.PULPIT%TYPE) 
    RETURN NUMBER 
    IS
        v_count NUMBER := 0;
    BEGIN
        SELECT COUNT(*) 
        INTO v_count
        FROM subject
        WHERE pulpit = PCODE;
        
        RETURN v_count;
    END GET_NUM_SUBJECTS;

BEGIN
   
    v_num_teachers := GET_NUM_TEACHERS('IT');
    DBMS_OUTPUT.PUT_LINE('Всего преподавателей на факультете IT: ' || v_num_teachers);

   
    DBMS_OUTPUT.PUT_LINE('Дисциплин на кафедре ISIT: ' || GET_NUM_SUBJECTS('ISIT'));
    DBMS_OUTPUT.PUT_LINE('Дисциплин на кафедре POIT: ' || GET_NUM_SUBJECTS('POIT'));
    
  
    DBMS_OUTPUT.PUT_LINE('Дисциплин на неизвестной кафедре: ' || GET_NUM_SUBJECTS('NONE'));
END;
/
--5.
CREATE OR REPLACE PACKAGE TEACHERS AS
   
    PROCEDURE GET_TEACHERS (FCODE FACULTY.FACULTY%TYPE);
    
   
    PROCEDURE GET_SUBJECTS (PCODE SUBJECT.PULPIT%TYPE);
    
    
    FUNCTION GET_NUM_TEACHERS (FCODE FACULTY.FACULTY%TYPE) RETURN NUMBER;
    
    
    FUNCTION GET_NUM_SUBJECTS (PCODE SUBJECT.PULPIT%TYPE) RETURN NUMBER;
END TEACHERS;
/
--тело пакета 
CREATE OR REPLACE PACKAGE BODY TEACHERS AS

    -- Реализация процедуры из задания №3
    PROCEDURE GET_TEACHERS (FCODE FACULTY.FACULTY%TYPE) IS
        v_found BOOLEAN := FALSE;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('=== Преподаватели факультета ' || FCODE || ' ===');
        FOR rec IN (
            SELECT t.teacher_name, p.pulpit_name
            FROM teacher t
            JOIN pulpit p ON t.pulpit = p.pulpit
            WHERE p.faculty = FCODE
        ) LOOP
            DBMS_OUTPUT.PUT_LINE('Преподаватель: ' || rec.teacher_name || ' (Кафедра: ' || rec.pulpit_name || ')');
            v_found := TRUE;
        END LOOP;

        IF NOT v_found THEN
            DBMS_OUTPUT.PUT_LINE('Преподаватели не найдены для данного факультета.');
        END IF;
        DBMS_OUTPUT.PUT_LINE(' '); -- Пустая строка как в задании
    END GET_TEACHERS;

    -- Реализация второй процедуры из задания №3
    PROCEDURE GET_SUBJECTS (PCODE SUBJECT.PULPIT%TYPE) IS
        v_found BOOLEAN := FALSE;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('=== Дисциплины кафедры ' || PCODE || ' ===');
        FOR rec IN (SELECT subject_name FROM subject WHERE pulpit = PCODE) LOOP
            DBMS_OUTPUT.PUT_LINE('- ' || rec.subject_name);
            v_found := TRUE;
        END LOOP;

        IF NOT v_found THEN
            DBMS_OUTPUT.PUT_LINE('Дисциплины не найдены для данной кафедры.');
        END IF;
        DBMS_OUTPUT.PUT_LINE(' ');
    END GET_SUBJECTS;

    -- Функция из задания №4
    FUNCTION GET_NUM_TEACHERS (FCODE FACULTY.FACULTY%TYPE) RETURN NUMBER IS
        v_count NUMBER := 0;
    BEGIN
        SELECT COUNT(*) INTO v_count
        FROM teacher t JOIN pulpit p ON t.pulpit = p.pulpit
        WHERE p.faculty = FCODE;
        RETURN v_count;
    END GET_NUM_TEACHERS;

    -- Функция из задания №4
    FUNCTION GET_NUM_SUBJECTS (PCODE SUBJECT.PULPIT%TYPE) RETURN NUMBER IS
        v_count NUMBER := 0;
    BEGIN
        SELECT COUNT(*) INTO v_count
        FROM subject WHERE pulpit = PCODE;
        RETURN v_count;
    END GET_NUM_SUBJECTS;

END TEACHERS;
/
BEGIN
    
    TEACHERS.GET_TEACHERS('IT');
    TEACHERS.GET_SUBJECTS('ISIT');
    TEACHERS.GET_SUBJECTS('POIT');

    
    DBMS_OUTPUT.PUT_LINE('Всего преподавателей на факультете IT: ' || TEACHERS.GET_NUM_TEACHERS('IT'));
    DBMS_OUTPUT.PUT_LINE('Дисциплин на кафедре ISIT: ' || TEACHERS.GET_NUM_SUBJECTS('ISIT'));
    DBMS_OUTPUT.PUT_LINE('Дисциплин на кафедре POIT: ' || TEACHERS.GET_NUM_SUBJECTS('POIT'));
    DBMS_OUTPUT.PUT_LINE('Дисциплин на неизвестной кафедре: ' || TEACHERS.GET_NUM_SUBJECTS('NONE'));
END;
/