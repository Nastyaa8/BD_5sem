--1 
DECLARE
    v_name TEACHER.TEACHER_NAME%TYPE;
BEGIN
    SELECT TEACHER_NAME INTO v_name
    FROM TEACHER
    WHERE TEACHER = 'T1';     

    DBMS_OUTPUT.PUT_LINE('Имя преподавателя: ' || v_name);
END;
/
--2
DECLARE
    v_name TEACHER.TEACHER_NAME%TYPE;
BEGIN
    SELECT TEACHER_NAME INTO v_name
    FROM TEACHER
    WHERE PULPIT = 'ISIT';   

    DBMS_OUTPUT.PUT_LINE(v_name);

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Ошибка!');
        DBMS_OUTPUT.PUT_LINE('SQLCODE: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('SQLERRM: ' || SQLERRM);
END;
/

SELECT *
FROM teacher
WHERE pulpit = 'ISIT';
SELECT teacher, teacher_name, pulpit FROM teacher;



--3
DECLARE
    v_name TEACHER.TEACHER_NAME%TYPE;
BEGIN
    SELECT TEACHER_NAME INTO v_name
    FROM TEACHER
    WHERE PULPIT IS NOT NULL;  

EXCEPTION
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('Ошибка: точная выборка вернула больше одной строки');
END;
/
--4
DECLARE
    v_name TEACHER.TEACHER_NAME%TYPE;
BEGIN
    SELECT TEACHER_NAME INTO v_name
    FROM TEACHER
    WHERE TEACHER = '###';   

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Данные не найдены');
END;
/

BEGIN
    UPDATE TEACHER SET TEACHER_NAME = TEACHER_NAME
    WHERE TEACHER = 'T1';

    DBMS_OUTPUT.PUT_LINE('UPDATE завершён; затронуто строк: ' || SQL%ROWCOUNT);
END;
/
--5

DECLARE
    v_oldname TEACHER.TEACHER_NAME%TYPE;
BEGIN
    SELECT TEACHER_NAME INTO v_oldname
    FROM TEACHER
    WHERE TEACHER = 'T1';

    DBMS_OUTPUT.PUT_LINE('Исходное имя: ' || v_oldname);
END;
/
BEGIN
    UPDATE TEACHER
    SET TEACHER_NAME = 'Тестовое имя2'
    WHERE TEACHER = 'T1';

    DBMS_OUTPUT.PUT_LINE('UPDATE выполнён. Затронуто строк: ' || SQL%ROWCOUNT);
END;
/
BEGIN
    ROLLBACK;
    DBMS_OUTPUT.PUT_LINE('ROLLBACK выполнен.');
END;
/
BEGIN
    UPDATE TEACHER
    SET TEACHER_NAME = 'Тестовое имя2'
    WHERE TEACHER = 'T1';

    DBMS_OUTPUT.PUT_LINE('UPDATE повторно. Затронуто строк: ' || SQL%ROWCOUNT);

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('COMMIT выполнен. Изменения сохранены.');
END;
/


--6
BEGIN
    UPDATE TEACHER
    SET PULPIT = 'SS'     
    WHERE TEACHER = 'T2';

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Ошибка целостности!');
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
        ROLLBACK;
END;
/
--7
BEGIN
    
    INSERT INTO TEACHER (TEACHER, TEACHER_NAME, PULPIT)
    VALUES ('TEST2', 'Тестовый учитель', 'POI');

    DBMS_OUTPUT.PUT_LINE('Строка вставлена.');

    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('COMMIT выполнен. Изменения сохранены.');

EXCEPTION
    WHEN OTHERS THEN
        
        DBMS_OUTPUT.PUT_LINE('Ошибка при вставке: ' || SQLERRM);
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('ROLLBACK выполнен.');
END;
/
--8
BEGIN
    INSERT INTO TEACHER (TEACHER, TEACHER_NAME, PULPIT)
    VALUES ('BAD1', 'Ошибочный преподаватель', 'XXX');  

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Ошибка вставки: ' || SQLERRM);
END;
/
--9
BEGIN
    DELETE FROM TEACHER
    WHERE TEACHER = 'T2';   

    DBMS_OUTPUT.PUT_LINE('Удалено строк: ' || SQL%ROWCOUNT);

    ROLLBACK;  
END;
/
--10
BEGIN
    DELETE FROM PULPIT
    WHERE PULPIT = 'ISIT';   

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Ошибка удаления: ' || SQLERRM);
END;
/
--11
DECLARE
    CURSOR c_teach IS
        SELECT teacher, teacher_name, pulpit FROM teacher;

    v_teacher       TEACHER.TEACHER%TYPE;
    v_teacher_name  TEACHER.TEACHER_NAME%TYPE;
    v_pulpit        TEACHER.PULPIT%TYPE;
BEGIN
    OPEN c_teach;
    LOOP
        FETCH c_teach INTO v_teacher, v_teacher_name, v_pulpit;
        EXIT WHEN c_teach%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(v_teacher || ' | ' || v_teacher_name || ' | ' || v_pulpit);
    END LOOP;
    CLOSE c_teach;
END;
/
--12
DECLARE
    CURSOR c_subj IS
        SELECT * FROM SUBJECT;

    v_row SUBJECT%ROWTYPE;
BEGIN
    OPEN c_subj;
    FETCH c_subj INTO v_row;

    WHILE c_subj%FOUND LOOP
        DBMS_OUTPUT.PUT_LINE(
            v_row.subject || ' | ' ||
            v_row.subject_name || ' | ' ||
            v_row.pulpit
        );

        FETCH c_subj INTO v_row;
    END LOOP;

    CLOSE c_subj;
END;
/
--13
DECLARE
    CURSOR c_pulpit_teach IS
        SELECT p.pulpit, p.pulpit_name, t.teacher_name
        FROM pulpit p
        JOIN teacher t ON p.pulpit = t.pulpit;

    v_pulpit       PULPIT.PULPIT%TYPE;
    v_pulpit_name  PULPIT.PULPIT_NAME%TYPE;
    v_teacher_name TEACHER.TEACHER_NAME%TYPE;
BEGIN
    OPEN c_pulpit_teach;

    LOOP
        FETCH c_pulpit_teach INTO v_pulpit, v_pulpit_name, v_teacher_name;
        EXIT WHEN c_pulpit_teach%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
            v_pulpit || ' (' || v_pulpit_name || ') — ' || v_teacher_name
        );
    END LOOP;

    CLOSE c_pulpit_teach;
END;
/

--14
DECLARE
    CURSOR c_aud(p_min NUMBER, p_max NUMBER) IS
        SELECT auditorium, auditorium_capacity
        FROM auditorium
        WHERE auditorium_capacity BETWEEN p_min AND p_max
        ORDER BY auditorium_capacity;

    v_aud   AUDITORIUM.AUDITORIUM%TYPE;
    v_cap   AUDITORIUM.AUDITORIUM_CAPACITY%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== < 20 ===');

    OPEN c_aud(0, 19);
    LOOP
        FETCH c_aud INTO v_aud, v_cap;
        EXIT WHEN c_aud%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_aud || ' | ' || v_cap);
    END LOOP;
    CLOSE c_aud;

    DBMS_OUTPUT.PUT_LINE('=== 21–30 ===');
    -- WHILE
    OPEN c_aud(21, 30);
    FETCH c_aud INTO v_aud, v_cap;
    WHILE c_aud%FOUND LOOP
        DBMS_OUTPUT.PUT_LINE(v_aud || ' | ' || v_cap);
        FETCH c_aud INTO v_aud, v_cap;
    END LOOP;
    CLOSE c_aud;

    DBMS_OUTPUT.PUT_LINE('=== 31–60 ===');
    -- FOR
    FOR rec IN c_aud(31, 60) LOOP
        DBMS_OUTPUT.PUT_LINE(rec.auditorium || ' | ' || rec.auditorium_capacity);
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('=== 61–80 ===');
    FOR rec IN c_aud(61, 80) LOOP
        DBMS_OUTPUT.PUT_LINE(rec.auditorium || ' | ' || rec.auditorium_capacity);
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('=== > 80 ===');
    FOR rec IN c_aud(81, 999) LOOP
        DBMS_OUTPUT.PUT_LINE(rec.auditorium || ' | ' || rec.auditorium_capacity);
    END LOOP;
END;
/
--15
DECLARE
    TYPE t_refcur IS REF CURSOR;

    c_var t_refcur;
    v_sub SUBJECT%ROWTYPE;
BEGIN
    OPEN c_var FOR
        SELECT * FROM SUBJECT WHERE pulpit = 'ISIT';

    LOOP
        FETCH c_var INTO v_sub;
        EXIT WHEN c_var%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_sub.subject || ' | ' || v_sub.subject_name);
    END LOOP;

    CLOSE c_var;
END;
/
--16
DECLARE
    CURSOR c_teach IS
        SELECT teacher,
               (SELECT pulpit_name FROM pulpit p
                WHERE p.pulpit = t.pulpit) AS pulpit_title
        FROM teacher t;
BEGIN
    FOR rec IN c_teach LOOP
        DBMS_OUTPUT.PUT_LINE(rec.teacher || ' — ' || rec.pulpit_title);
    END LOOP;
END;
/
--17
DECLARE
    CURSOR c_aud(p_min NUMBER, p_max NUMBER) IS
        SELECT auditorium, auditorium_capacity
        FROM auditorium
        WHERE auditorium_capacity BETWEEN p_min AND p_max
        FOR UPDATE;
BEGIN
    FOR rec IN c_aud(40, 80) LOOP
        -- Выводим текущую вместимость
        DBMS_OUTPUT.PUT_LINE(
            'Аудитория: ' || rec.auditorium ||
            ', старая вместимость: ' || rec.auditorium_capacity
        );

        -- Обновляем вместимость на 10% меньше
        UPDATE auditorium
        SET auditorium_capacity = rec.auditorium_capacity * 0.9
        WHERE CURRENT OF c_aud;

        -- Выводим новую вместимость
        DBMS_OUTPUT.PUT_LINE(
            'Аудитория: ' || rec.auditorium ||
            ', новая вместимость: ' || rec.auditorium_capacity * 0.9
        );

        DBMS_OUTPUT.PUT_LINE('--------------------------');
    END LOOP;

  
END;
/
SELECT auditorium, auditorium_capacity
FROM auditorium
ORDER BY auditorium;

--18
DECLARE
    CURSOR c_del(p_min NUMBER, p_max NUMBER) IS
        SELECT rowid
        FROM auditorium
        WHERE auditorium_capacity BETWEEN p_min AND p_max
        FOR UPDATE;

    v_rowid ROWID;
BEGIN
    OPEN c_del(0, 20);
    FETCH c_del INTO v_rowid;

    WHILE c_del%FOUND LOOP
        DELETE FROM auditorium
        WHERE CURRENT OF c_del;

        FETCH c_del INTO v_rowid;
    END LOOP;

    CLOSE c_del;
END;
/
--19
DECLARE
    v_rowid ROWID;
BEGIN
    SELECT rowid INTO v_rowid
    FROM teacher
    WHERE teacher = 'T1';

    UPDATE teacher
    SET teacher_name = teacher_name || ' (обновл.)'
    WHERE rowid = v_rowid;

    DELETE FROM teacher
    WHERE rowid = v_rowid;  
END;
/
--20
DECLARE
    CURSOR c_teach IS
        SELECT teacher_name FROM teacher ORDER BY teacher_name;

    v_name TEACHER.TEACHER_NAME%TYPE;
    counter NUMBER := 0;
BEGIN
    OPEN c_teach;
    LOOP
        FETCH c_teach INTO v_name;
        EXIT WHEN c_teach%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(v_name);
        counter := counter + 1;

        IF counter = 3 THEN
            DBMS_OUTPUT.PUT_LINE('-------------');
            counter := 0;
        END IF;
    END LOOP;
    CLOSE c_teach;
END;
/

