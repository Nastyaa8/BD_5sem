alter database open

--1

ALTER TABLE teacher ADD birthday DATE;
ALTER TABLE teacher ADD salary NUMBER(10, 2);


UPDATE teacher SET birthday = TO_DATE('1980-05-12', 'YYYY-MM-DD'), salary = 1500 WHERE teacher = 'T1';
UPDATE teacher SET birthday = TO_DATE('1985-09-20', 'YYYY-MM-DD'), salary = 1700 WHERE teacher = 'T2';
UPDATE teacher SET birthday = TO_DATE('1978-11-03', 'YYYY-MM-DD'), salary = 2000 WHERE teacher = 'T3';
UPDATE teacher SET birthday = TO_DATE('1990-01-15', 'YYYY-MM-DD'), salary = 1450 WHERE teacher = 'T4';
UPDATE teacher SET birthday = TO_DATE('1982-03-22', 'YYYY-MM-DD'), salary = 1600 WHERE teacher = 'T5';
UPDATE teacher SET birthday = TO_DATE('1975-07-07', 'YYYY-MM-DD'), salary = 1900 WHERE teacher = 'T6';

COMMIT;

--2
SELECT 
    teacher,
    SUBSTR(teacher_name, 1, INSTR(teacher_name, ' ')) || 
    SUBSTR(teacher_name, INSTR(teacher_name, ' ') + 1, 1) || '.' || 
    SUBSTR(teacher_name, INSTR(teacher_name, ' ', 1, 2) + 1, 1) || '.' as teacher_short_name
FROM teacher;
--3
SELECT teacher_name, birthday
FROM teacher
WHERE TO_CHAR(birthday, 'DAY', 'NLS_DATE_LANGUAGE = Russian') = 'ПОНЕДЕЛЬНИК';


SELECT 
    teacher_name, 
    birthday, 
    TO_CHAR(birthday, 'Day', 'NLS_DATE_LANGUAGE = Russian') AS day_of_week_rus
FROM teacher;
-- 4 
CREATE OR REPLACE VIEW teachers_next_month_birthday AS
SELECT teacher_name, birthday, pulpit
FROM teacher
WHERE EXTRACT(MONTH FROM birthday) = EXTRACT(MONTH FROM ADD_MONTHS(SYSDATE, 1));


SELECT * FROM teachers_next_month_birthday;
-- 5
CREATE OR REPLACE VIEW teachers_birthday_count_by_month AS
SELECT 
    TO_CHAR(birthday, 'MM') AS month_number,
    TO_CHAR(birthday, 'Month', 'NLS_DATE_LANGUAGE = Russian') AS month_name,
    COUNT(*) AS teachers_count
FROM teacher
GROUP BY TO_CHAR(birthday, 'MM'), TO_CHAR(birthday, 'Month', 'NLS_DATE_LANGUAGE = Russian')
ORDER BY month_number;


SELECT * FROM teachers_birthday_count_by_month;
INSERT INTO teacher (teacher, teacher_name, birthday, salary) 
VALUES ('T7', 'Юбиляр Тестовый', TO_DATE('1986-05-15', 'YYYY-MM-DD'), 2000);
COMMIT;
--6
SET SERVEROUTPUT ON;

DECLARE
    
    CURSOR c_jubilee IS
        SELECT teacher_name, birthday, 
               (EXTRACT(YEAR FROM SYSDATE) + 1 - EXTRACT(YEAR FROM birthday)) as future_age
        FROM teacher;
    
    v_name     teacher.teacher_name%TYPE;
    v_birthday teacher.birthday%TYPE;
    v_age      NUMBER;
BEGIN
    OPEN c_jubilee;
    DBMS_OUTPUT.PUT_LINE('Список учителей с юбилеем  в ' || (EXTRACT(YEAR FROM SYSDATE) + 1) || ' году:');
    DBMS_OUTPUT.PUT_LINE('-------------------------------------------');
    
    LOOP
        FETCH c_jubilee INTO v_name, v_birthday, v_age;
        EXIT WHEN c_jubilee%NOTFOUND;
        
        -- Проверка на юбилей (возраст делится на 5 без остатка)
        IF MOD(v_age, 5) = 0 THEN
            DBMS_OUTPUT.PUT_LINE('Преподаватель: ' || v_name || 
                                 ' | Исполнится: ' || v_age || 
                                 ' | Дата рождения: ' || TO_CHAR(v_birthday, 'DD.MM.YYYY'));
        END IF;
    END LOOP; -- Исправлено: END LOOP вместо LOOP
    
    CLOSE c_jubilee;
END;
/
--7
SET SERVEROUTPUT ON;

DECLARE
  CURSOR c_salary IS
    SELECT 
      f.faculty_name,                        
      p.pulpit_name,                        
      CEIL(AVG(t.salary)) AS avg_salary,     
      GROUPING(f.faculty_name) AS grp_faculty,
      GROUPING(p.pulpit_name) AS grp_pulpit   
    FROM teacher t
    JOIN pulpit p ON t.pulpit = p.pulpit     
    JOIN faculty f ON p.faculty = f.faculty  
    GROUP BY ROLLUP(f.faculty_name, p.pulpit_name); 

 
  v_faculty FACULTY.faculty_name%TYPE;
  v_pulpit PULPIT.pulpit_name%TYPE;
  v_avg_salary NUMBER;
  v_grp_faculty NUMBER;
  v_grp_pulpit NUMBER;
BEGIN
  OPEN c_salary;
  DBMS_OUTPUT.PUT_LINE('Средняя зарплата по кафедрам и факультетам:');
  DBMS_OUTPUT.PUT_LINE('============================================');
  

  LOOP
    FETCH c_salary INTO v_faculty, v_pulpit, v_avg_salary, v_grp_faculty, v_grp_pulpit;
    EXIT WHEN c_salary%NOTFOUND;
    
   
    IF v_grp_faculty = 0 AND v_grp_pulpit = 0 THEN
      DBMS_OUTPUT.PUT_LINE('  ' || RPAD(v_pulpit, 25) || ': ' || RPAD(v_avg_salary, 10));
    
    
    ELSIF v_grp_faculty = 0 AND v_grp_pulpit = 1 THEN
      DBMS_OUTPUT.PUT_LINE('Итого по факультету ' || RPAD(v_faculty, 25) || ': ' || RPAD(v_avg_salary, 10));
      DBMS_OUTPUT.PUT_LINE('---');
    
   
    ELSIF v_grp_faculty = 1 AND v_grp_pulpit = 1 THEN
      DBMS_OUTPUT.PUT_LINE('============================================');
      DBMS_OUTPUT.PUT_LINE('Общий итог по всем факультетам: ' || RPAD(v_avg_salary, 10));
    END IF;
  END LOOP;
  
  CLOSE c_salary;
END;
/

--8
DECLARE
   
    TYPE t_personal_info IS RECORD (
        full_name VARCHAR2(100),
        birthday  DATE
    );

    
    TYPE t_teacher_full IS RECORD (
        id        VARCHAR2(10),
        info      t_personal_info, 
        salary    NUMBER
    );

   
    v_teacher1 t_teacher_full;
    v_teacher2 t_teacher_full;

BEGIN
  
    v_teacher1.id := 'T100';
    v_teacher1.info.full_name := 'Сидоров С.С.';
    v_teacher1.info.birthday  := TO_DATE('1995-10-10', 'YYYY-MM-DD');
    v_teacher1.salary := 2500;

  
    v_teacher2 := v_teacher1; 

    DBMS_OUTPUT.PUT_LINE('Копия учителя: ' || v_teacher2.info.full_name || 
                         ', Зарплата: ' || v_teacher2.salary);
    
   
END;
/