-- DROP TABLE FACULTY
ALTER SESSION set CONTAINER = FREEPDB1;
CONNECT vsicore/11111@localhost/FREEPDB1;

CREATE TABLE FACULTY
  (
   FACULTY      CHAR(10)      NOT NULL,
   FACULTY_NAME VARCHAR2(80), 
   CONSTRAINT PK_FACULTY PRIMARY KEY(FACULTY) 
  );
insert into FACULTY   (FACULTY,   FACULTY_NAME )
             values  ('ИДиП',   'Издателькое дело и полиграфия');
insert into FACULTY   (FACULTY,   FACULTY_NAME )
            values  ('ХТиТ',   'Химическая технология и техника');
insert into FACULTY   (FACULTY,   FACULTY_NAME )
            values  ('ЛХФ',     'Лесохозяйственный факультет');
insert into FACULTY   (FACULTY,   FACULTY_NAME )
            values  ('ИЭФ',     'Инженерно-экономический факультет');
insert into FACULTY   (FACULTY,   FACULTY_NAME )
            values  ('ТТЛП',    'Технология и техника лесной промышленности');
insert into FACULTY   (FACULTY,   FACULTY_NAME )
            values  ('ТОВ',     'Технология органических веществ');

--------------------------------------------------------------------------------------------
-- DROP TABLE PULPIT
CREATE TABLE PULPIT  
(
  PULPIT       VARCHAR2(20) NOT NULL,
  PULPIT_NAME  VARCHAR2(160),
  FACULTY      CHAR(10) NOT NULL,
  CONSTRAINT FK_PULPIT_FACULTY FOREIGN KEY(FACULTY) REFERENCES FACULTY(FACULTY),
  CONSTRAINT PK_PULPIT PRIMARY KEY(PULPIT)
);
 
delete PULPIT;  
insert into PULPIT   (PULPIT,    PULPIT_NAME,                                                   FACULTY )
             values  ('ИСиТ',    'Иформационный систем и технологий ',                         'ИДиП'  );
insert into PULPIT   (PULPIT,    PULPIT_NAME,                                                   FACULTY )
             values  ('ПОиСОИ', 'Полиграфического оборудования и систем обработки информации ', 'ИДиП'  );
insert into PULPIT   (PULPIT,    PULPIT_NAME,                                                   FACULTY)
              values  ('ЛВ',      'Лесоводства',                                                 'ЛХФ') ;         
insert into PULPIT   (PULPIT,    PULPIT_NAME,                                                   FACULTY)
             values  ('ОВ',      'Охотоведения',                                                 'ЛХФ') ;   
insert into PULPIT   (PULPIT,    PULPIT_NAME,                                                   FACULTY)
             values  ('ЛУ',      'Лесоустройства',                                              'ЛХФ');           
insert into PULPIT   (PULPIT,    PULPIT_NAME,                                                   FACULTY)
             values  ('ЛЗиДВ',   'Лесозащиты и древесиноведения',                               'ЛХФ');                
insert into PULPIT   (PULPIT,    PULPIT_NAME,                                                   FACULTY)
             values  ('ЛПиСПС',  'Ландшафтного проектирования и садово-паркового строительства','ЛХФ');                  
insert into PULPIT   (PULPIT,    PULPIT_NAME,                                                   FACULTY)
             values  ('ТЛ',     'Транспорта леса',                                              'ТТЛП');                        
insert into PULPIT   (PULPIT,    PULPIT_NAME,                                                   FACULTY)
             values  ('ЛМиЛЗ',  'Лесных машин и технологии лесозаготовок',                      'ТТЛП');                        
insert into PULPIT   (PULPIT,    PULPIT_NAME,                                                   FACULTY)
             values  ('ОХ',     'Органической химии',                                           'ТОВ');            
insert into PULPIT   (PULPIT,    PULPIT_NAME,                                                              FACULTY)
             values  ('ТНХСиППМ','Технологии нефтехимического синтеза и переработки полимерных материалов','ТОВ');             
insert into PULPIT   (PULPIT,    PULPIT_NAME,                                                      FACULTY)
             values  ('ТНВиОХТ','Технологии неорганических веществ и общей химической технологии ','ХТиТ');                    
insert into PULPIT   (PULPIT,    PULPIT_NAME,                                                                         FACULTY)
             values  ('ХТЭПиМЭЕ','Химии, технологии электрохимических производств и материалов электронной техники', 'ХТиТ');
insert into PULPIT   (PULPIT,    PULPIT_NAME,                                                      FACULTY)
             values  ('ЭТиМ',    'экономической теории и маркетинга',                              'ИЭФ');   
insert into PULPIT   (PULPIT,    PULPIT_NAME,                                                      FACULTY)
             values  ('МиЭП',   'Менеджмента и экономики природопользования',                      'ИЭФ');    
------------------------------------------------------------------------------------------------------------------------        - DROP  TABLE TEACHER
CREATE TABLE TEACHER
(
  TEACHER       VARCHAR2(20) NOT NULL,
  TEACHER_NAME  VARCHAR2(100),
  PULPIT        VARCHAR2(20) NOT NULL,
  CONSTRAINT PK_TEACHER PRIMARY KEY(TEACHER),
  CONSTRAINT FK_TEACHER_PULPIT FOREIGN KEY(PULPIT) REFERENCES PULPIT(PULPIT)
);
 
 
delete  TEACHER;
insert into  TEACHER    (TEACHER,   TEACHER_NAME, PULPIT )
                       values  ('СМЛВ',    'Смелов Владимир Владиславович',  'ИСиТ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('АКНВЧ',    'Акунович Станислав Иванович',  'ИСиТ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('КЛСНВ',    'Колесников Леонид Валерьевич',  'ИСиТ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('ГРМН',    'Герман Олег Витольдович',  'ИСиТ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('ЛЩНК',    'Лащенко Анатолий Пвалович',  'ИСиТ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('БРКВЧ',    'Бракович Андрей Игорьевич',  'ИСиТ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('ДДК',     'Дедко Александр Аркадьевич',  'ИСиТ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('КБЛ',     'Кабайло Александр Серафимович',  'ИСиТ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('УРБ',     'Урбанович Павел Павлович',  'ИСиТ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('РМНК',     'Романенко Дмитрий Михайлович',  'ИСиТ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('ПСТВЛВ',  'Пустовалова Наталия Николаевна', 'ИСиТ' );
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('?',     'Неизвестный',  'ИСиТ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                      values  ('ГРН',     'Гурин Николай Иванович',  'ИСиТ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('ЖЛК',     'Жиляк Надежда Александровна',  'ИСиТ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('БРТШВЧ',   'Барташевич Святослав Александрович',  'ПОиСОИ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('ЮДНКВ',   'Юденков Виктор Степанович',  'ПОиСОИ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('БРНВСК',   'Барановский Станислав Иванович',  'ЭТиМ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('НВРВ',   'Неверов Александр Васильевич',  'МиЭП');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('РВКЧ',   'Ровкач Андрей Иванович',  'ОВ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('ДМДК', 'Демидко Марина Николаевна',  'ЛПиСПС');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('МШКВСК',   'Машковский Владимир Петрович',  'ЛУ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('ЛБХ',   'Лабоха Константин Валентинович',  'ЛВ');
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('ЗВГЦВ',   'Звягинцев Вячеслав Борисович',  'ЛЗиДВ'); 
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('БЗБРДВ',   'Безбородов Владимир Степанович',  'ОХ'); 
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('ПРКПЧК',   'Прокопчук Николай Романович',  'ТНХСиППМ'); 
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('НСКВЦ',   'Насковец Михаил Трофимович',  'ТЛ'); 
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('МХВ',   'Мохов Сергей Петрович',  'ЛМиЛЗ'); 
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('ЕЩНК',   'Ещенко Людмила Семеновна',  'ТНВиОХТ'); 
insert into  TEACHER    (TEACHER,  TEACHER_NAME, PULPIT )
                       values  ('ЖРСК',   'Жарский Иван Михайлович',  'ХТЭПиМЭЕ'); 
---------------------------------------------------------------------------------------------------------------------
-- DROP TABLE SUBJECT 
CREATE TABLE SUBJECT
(
  SUBJECT       VARCHAR2(20) NOT NULL,
  SUBJECT_NAME  VARCHAR2(120) NOT NULL,
  PULPIT        VARCHAR2(20) NOT NULL,
  CONSTRAINT PK_SUBJECT PRIMARY KEY(SUBJECT),
  CONSTRAINT FK_SUBJECT_PULPIT FOREIGN KEY(PULPIT) REFERENCES PULPIT(PULPIT)
);

delete SUBJECT;
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('СУБД',   'Системы управления базами данных',                   'ИСиТ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT)
                       values ('БД',     'Базы данных',                                        'ИСиТ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ИНФ',    'Информацтонные технологии',                          'ИСиТ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ОАиП',  'Основы алгоритмизации и программирования',            'ИСиТ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ПЗ',     'Представление знаний в компьютерных системах',       'ИСиТ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ПСП',    'Пограммирование сетевых приложений',                 'ИСиТ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('МСОИ',     'Моделирование систем обработки информации',        'ИСиТ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ПИС',     'Проектирование информационных систем',              'ИСиТ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('КГ',      'Компьютерная геометрия ',                           'ИСиТ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ПМАПЛ',   'Полиграфические машины, автоматы и поточные линии', 'ПОиСОИ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('КМС',     'Компьютерные мультимедийные системы',               'ИСиТ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ОПП',     'Организация полиграфического производства',         'ПОиСОИ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,                            PULPIT)
               values ('ДМ',   'Дискретная матеатика',                     'ИСиТ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,                             PULPIT )
               values ('МП',   'Математисеское программирование',          'ИСиТ');  
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,                             PULPIT )
               values ('ЛЭВМ', 'Логические основы ЭВМ',                     'ИСиТ');                   
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,                             PULPIT )
               values ('ООП',  'Объектно-ориентированное программирование', 'ИСиТ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ЭП',     'Экономика природопользования',                       'МиЭП');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ЭТ',     'Экономическая теория',                               'ЭТиМ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('БЛЗиПсOO','Биология лесных зверей и птиц с осн. охотов.',      'ОВ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ОСПиЛПХ','Основы садовопаркового и лесопаркового хозяйства',  'ЛПиСПС');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ИГ',     'Инженерная геодезия ',                              'ЛУ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ЛВ',    'Лесоводство',                                        'ЛЗиДВ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ОХ',    'Органическая химия',                                 'ОХ');   
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ТРИ',    'Технология резиновых изделий',                      'ТНХСиППМ'); 
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ВТЛ',    'Водный транспорт леса',                             'ТЛ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ТиОЛ',   'Технология и оборудование лесозаготовок',           'ЛМиЛЗ'); 
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ТОПИ',   'Технология обогащения полезных ископаемых ',        'ТНВиОХТ');
insert into SUBJECT   (SUBJECT,   SUBJECT_NAME,        PULPIT )
                       values ('ПЭХ',    'Прикладная электрохимия',                           'ХТЭПиМЭЕ');          
---------------------------------------------------------------------------------------------------------------------
-- DROP TABLE AUDITORIUM_TYPE 
CREATE TABLE AUDITORIUM_TYPE
(
  AUDITORIUM_TYPE     CHAR(10) PRIMARY KEY,
  AUDITORIUM_TYPENAME VARCHAR2(100) NOT NULL
);

delete AUDITORIUM_TYPE;
insert into AUDITORIUM_TYPE   (AUDITORIUM_TYPE,   AUDITORIUM_TYPENAME )
                       values  ('ЛК',   'Лекционная');
insert into AUDITORIUM_TYPE   (AUDITORIUM_TYPE,   AUDITORIUM_TYPENAME )
                       values  ('ЛБ-К',   'Компьютерный класс');
insert into AUDITORIUM_TYPE   (AUDITORIUM_TYPE,   AUDITORIUM_TYPENAME )
                       values  ('ЛК-К', 'Лекционная с уст. компьютерами');
insert into AUDITORIUM_TYPE   (AUDITORIUM_TYPE,   AUDITORIUM_TYPENAME )
                       values  ('ЛБ-X', 'Химическая лаборатория');
insert into AUDITORIUM_TYPE   (AUDITORIUM_TYPE,   AUDITORIUM_TYPENAME )
                       values  ('ЛБ-СК', 'Спец. компьютерный класс');
---------------------------------------------------------------------------------------------------------------------
-- DROP TABLE AUDITORIUM 
create table AUDITORIUM 
(
 AUDITORIUM           char(10) primary key,  -- код аудитории
 AUDITORIUM_NAME      varchar2(30),          -- аудитория 
 AUDITORIUM_CAPACITY  number(4),              -- вместимость
 AUDITORIUM_TYPE      char(10) not null      -- тип аудитории
                      references AUDITORIUM_TYPE(AUDITORIUM_TYPE)  
);

insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('206-1',   '206-1', 'ЛБ-К', 15);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY)
                       values  ('301-1',   '301-1', 'ЛБ-К', 15);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('236-1',   '236-1', 'ЛК',   60);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('313-1',   '313-1', 'ЛК',   60);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('324-1',   '324-1', 'ЛК',   50);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('413-1',   '413-1', 'ЛБ-К', 15);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('423-1',   '423-1', 'ЛБ-К', 90);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('408-2',   '408-2', 'ЛК',  90);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('103-4',   '103-4', 'ЛК',  90);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('105-4',   '105-4', 'ЛК',  90);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('107-4',   '107-4', 'ЛК',  90);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('110-4',   '110-4', 'ЛК',  30);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('111-4',   '111-4', 'ЛК',  30);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                      values  ('114-4',   '114-4', 'ЛК-К',  90 );
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values ('132-4',   '132-4', 'ЛК',   90);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values ('02Б-4',   '02Б-4', 'ЛК',   90);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values ('229-4',   '229-4', 'ЛК',   90);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('304-4',   '304-4','ЛБ-К', 90);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('314-4',   '314-4', 'ЛК',  90);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('320-4',   '320-4', 'ЛК',  90);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                       values  ('429-4',   '429-4', 'ЛК',  90);
insert into  AUDITORIUM   (AUDITORIUM,   AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY )
                        values  ('?',   '???', 'ЛК',  90);
-----------------------------------------------------------------------------------------------------------------------


DROP TABLE AUDITORIUM;
DROP TABLE AUDITORIUM_TYPE;
DROP TABLE SUBJECT;
DROP  TABLE TEACHER;
DROP TABLE PULPIT;
DROP TABLE FACULTY;
-------------------------------------------------------------------------------------------------------





 






GRANT CREATE SESSION, CREATE TABLE,  CREATE VIEW, CREATE PROCEDURE,
      CREATE SEQUENCE, CREATE TRIGGER, CREATE TYPE TO vsicore;
ALTER SESSION set CONTAINER = FREEPDB1;

--1. Добавьте в таблицу TEACHERS два столбца Birthdayи Salary, заполните их значениями.
ALTER TABLE TEACHER ADD (Birthday DATE, Salary NUMBER);

UPDATE TEACHER SET 
  Birthday = TO_DATE('15-05-1975', 'DD-MM-YYYY'),
  Salary = 150000
WHERE TEACHER = 'СМЛВ';

UPDATE TEACHER SET 
  Birthday = TO_DATE('20-08-1980', 'DD-MM-YYYY'),
  Salary = 120000
WHERE TEACHER = 'АКНВЧ';

UPDATE TEACHER SET 
  Birthday = TO_DATE('10-12-1965', 'DD-MM-YYYY'),
  Salary = 180000
WHERE TEACHER = 'БРНВСК';

UPDATE TEACHER SET 
  Birthday = ADD_MONTHS(SYSDATE, 1) - 5,
  Salary = 160000
WHERE TEACHER = 'БЗБРДВ';

select * from teacher where teacher IN('СМЛВ', 'БРНВСК', 'АКНВЧ', 'БЗБРДВ');

--2. Получите список преподавателей в виде Фамилия И.О.
SELECT 
  SUBSTR(TEACHER_NAME, 1, INSTR(TEACHER_NAME, ' ') - 1) || ' ' ||
  SUBSTR(TEACHER_NAME, INSTR(TEACHER_NAME, ' ') + 1, 1) || '.' ||
  SUBSTR(TEACHER_NAME, INSTR(TEACHER_NAME, ' ', -1) + 1, 1) || '.' AS "ФИО"
FROM TEACHER;
--3. Получите список преподавателей, родившихся в понедельник.
UPDATE TEACHER SET Birthday = TO_DATE('12-12-2022', 'DD-MM-YYYY') 
WHERE TEACHER = 'СМЛВ'; -- 12.12.2022 был понедельник
SELECT TEACHER_NAME, Birthday,
       TO_CHAR(Birthday, 'Day') AS "День недели"
FROM TEACHER
WHERE TO_CHAR(Birthday, 'Day', 'NLS_DATE_LANGUAGE=AMERICAN') LIKE 'Monday%';
--4. Создайте представление, в котором поместите список преподавателей, которые родились в следующем месяце.
CREATE OR REPLACE VIEW TEACHER_NEXT_MONTH_BIRTH AS
SELECT TEACHER_NAME, Birthday
FROM TEACHER
WHERE TO_CHAR(Birthday, 'MM') = TO_CHAR(ADD_MONTHS(SYSDATE, 1), 'MM');

UPDATE TEACHER 
SET Birthday = TO_DATE('15-01-1986', 'DD-MM-YYYY') 
WHERE TEACHER = 'КЛСНВ';

SELECT * FROM TEACHER_NEXT_MONTH_BIRTH;
--5. Создайте представление, в котором поместите количество преподавателей, которые родились в каждом месяце.
CREATE OR REPLACE VIEW TEACHER_BIRTH_MONTH_COUNT AS
SELECT 
  TO_CHAR(Birthday, 'Month', 'NLS_DATE_LANGUAGE=AMERICAN') AS "Месяц",
  COUNT(*) AS "Количество"
FROM TEACHER
GROUP BY TO_CHAR(Birthday, 'Month', 'NLS_DATE_LANGUAGE=AMERICAN')

SELECT * FROM TEACHER_BIRTH_MONTH_COUNT;

--6. Создать курсор и вывести список преподавателей, у которых в следующем году юбилей.
set serveroutput on;
DECLARE
  CURSOR c_jubilee IS
    SELECT TEACHER_NAME, Birthday,
           EXTRACT(YEAR FROM SYSDATE) + 1 - EXTRACT(YEAR FROM Birthday) AS "Возраст"
    FROM TEACHER
    WHERE MOD(EXTRACT(YEAR FROM SYSDATE) + 1 - EXTRACT(YEAR FROM Birthday), 5) = 0
      AND EXTRACT(YEAR FROM SYSDATE) + 1 - EXTRACT(YEAR FROM Birthday) > 0;
  
  v_name TEACHER.TEACHER_NAME%TYPE;
  v_birth TEACHER.Birthday%TYPE;
  v_age NUMBER;
BEGIN
  OPEN c_jubilee;
  DBMS_OUTPUT.PUT_LINE('Преподаватели с юбилеем в следующем году:');
  LOOP
    FETCH c_jubilee INTO v_name, v_birth, v_age;
    EXIT WHEN c_jubilee%NOTFOUND;
    DBMS_OUTPUT.PUT_LINE(v_name || ', ДР: ' || TO_CHAR(v_birth, 'DD.MM.YYYY') || 
                        ', будет возраст: ' || v_age);
  END LOOP;
  CLOSE c_jubilee;
END;
/
--7. Создать курсор и вывести среднюю заработную плату по кафедрам с округлением вниз до целых, вывести средние итоговые значения для каждого факультета и для всех факультетов в целом.
set serveroutput on;
DECLARE
  CURSOR c_salary IS
    SELECT 
      f.FACULTY_NAME,
      p.PULPIT_NAME,
      CEIL(AVG(t.Salary)) AS avg_salary,
      GROUPING(f.FACULTY_NAME) AS grp_faculty,
      GROUPING(p.PULPIT_NAME) AS grp_pulpit
    FROM TEACHER t
    JOIN PULPIT p ON t.PULPIT = p.PULPIT
    JOIN FACULTY f ON p.FACULTY = f.FACULTY
    GROUP BY ROLLUP(f.FACULTY_NAME, p.PULPIT_NAME);
  
  v_faculty FACULTY.FACULTY_NAME%TYPE;
  v_pulpit PULPIT.PULPIT_NAME%TYPE;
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
    
    -- Уровень 0: Детализация по кафедрам
    IF v_grp_faculty = 0 AND v_grp_pulpit = 0 THEN
      DBMS_OUTPUT.PUT_LINE('  ' || v_pulpit || ': ' || v_avg_salary);
    
    -- Уровень 1: Итог по факультету
    ELSIF v_grp_faculty = 0 AND v_grp_pulpit = 1 THEN
      DBMS_OUTPUT.PUT_LINE('Итого по факультету ' || v_faculty || ': ' || v_avg_salary);
      DBMS_OUTPUT.PUT_LINE('---');
    
    -- Уровень 3: Общий итог
    ELSIF v_grp_faculty = 1 AND v_grp_pulpit = 1 THEN
      DBMS_OUTPUT.PUT_LINE('============================================');
      DBMS_OUTPUT.PUT_LINE('Общий итог по всем факультетам: ' || v_avg_salary);
    END IF;
  END LOOP;
  
  CLOSE c_salary;
END;
/
--8. Создайте собственный тип PL/SQL-записи (record) и продемонстрируйте работу с ним. Продемонстрируйте работу с вложенными записями. Продемонстрируйте и объясните операцию присвоения. 
DECLARE
  -- Тип записи для преподавателя
  TYPE t_teacher_rec IS RECORD (
    code TEACHER.TEACHER%TYPE,
    name TEACHER.TEACHER_NAME%TYPE,
    salary TEACHER.Salary%TYPE
  );
  
  -- Вложенный тип
  TYPE t_full_teacher_rec IS RECORD (
    teacher_info t_teacher_rec,
    birth_date TEACHER.Birthday%TYPE,
    age NUMBER
  );
  
  -- Переменные
  v_teacher1 t_teacher_rec;
  v_teacher2 t_teacher_rec;
  v_full_teacher t_full_teacher_rec;
BEGIN
  -- Заполнение записи
  SELECT TEACHER, TEACHER_NAME, Salary 
  INTO v_teacher1
  FROM TEACHER 
  WHERE TEACHER = 'СМЛВ';
  
  DBMS_OUTPUT.PUT_LINE('Преподаватель: ' || v_teacher1.name || ', ЗП: ' || v_teacher1.salary);
  
  -- Присвоение записей (полное копирование)
  v_teacher2 := v_teacher1;
  v_teacher2.salary := v_teacher2.salary + 10000;
  
  DBMS_OUTPUT.PUT_LINE('После повышения: ' || v_teacher2.salary);
  
  -- Работа с вложенными записями
  v_full_teacher.teacher_info := v_teacher1;
  v_full_teacher.birth_date := TO_DATE('15-05-1975', 'DD-MM-YYYY');
  v_full_teacher.age := EXTRACT(YEAR FROM SYSDATE) - EXTRACT(YEAR FROM v_full_teacher.birth_date);
  
  DBMS_OUTPUT.PUT_LINE('Полная информация: ' || 
                      v_full_teacher.teacher_info.name || ', ' ||
                      v_full_teacher.age || ' лет');
END;
/





















