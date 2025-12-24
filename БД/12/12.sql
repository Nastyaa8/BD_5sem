-- 1. 
CREATE TABLE TEST_TABLE (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(50),
    value NUMBER
);
-- 2. 
INSERT INTO TEST_TABLE (id, name, value) VALUES (1, 'Принтер', 150);
INSERT INTO TEST_TABLE (id, name, value) VALUES (2, 'Монитор', 450);
INSERT INTO TEST_TABLE (id, name, value) VALUES (3, 'Клавиатура', 25);
INSERT INTO TEST_TABLE (id, name, value) VALUES (4, 'Мышь', 15);
INSERT INTO TEST_TABLE (id, name, value) VALUES (5, 'Сканер', 300);
INSERT INTO TEST_TABLE (id, name, value) VALUES (6, 'Проектор', 1200);
INSERT INTO TEST_TABLE (id, name, value) VALUES (7, 'Ноутбук', 2500);
INSERT INTO TEST_TABLE (id, name, value) VALUES (8, 'Системный блок', 3000);
INSERT INTO TEST_TABLE (id, name, value) VALUES (9, 'Колонки', 80);
INSERT INTO TEST_TABLE (id, name, value) VALUES (10, 'Микрофон', 60);
COMMIT;
--3.
CREATE OR REPLACE TRIGGER TR_BEFORE_STMT
BEFORE INSERT OR UPDATE OR DELETE ON TEST_TABLE
BEGIN
    DBMS_OUTPUT.PUT_LINE('Триггер: TR_BEFORE_STMT (Уровень оператора)');
END;
/
--4.
CREATE OR REPLACE TRIGGER TR_BEFORE_ROW
BEFORE INSERT OR UPDATE OR DELETE ON TEST_TABLE
FOR EACH ROW
BEGIN
    DBMS_OUTPUT.PUT_LINE('Триггер: TR_BEFORE_ROW (Уровень строки)');
    
    IF INSERTING THEN
        DBMS_OUTPUT.PUT_LINE('Операция: ВСТАВКА (INSERTING)');
    ELSIF UPDATING THEN
        DBMS_OUTPUT.PUT_LINE('Операция: ОБНОВЛЕНИЕ (UPDATING)');
    ELSIF DELETING THEN
        DBMS_OUTPUT.PUT_LINE('Операция: УДАЛЕНИЕ (DELETING)');
    END IF;
END;
/
--5.
CREATE OR REPLACE TRIGGER TR_AFTER_STMT
AFTER INSERT OR UPDATE OR DELETE ON TEST_TABLE
BEGIN
    DBMS_OUTPUT.PUT_LINE('Триггер: TR_AFTER_STMT (Уровень оператора)');
END;
/
--6.
CREATE OR REPLACE TRIGGER TR_AFTER_ROW
AFTER INSERT OR UPDATE OR DELETE ON TEST_TABLE
FOR EACH ROW
BEGIN
    DBMS_OUTPUT.PUT_LINE('Триггер: TR_AFTER_ROW (Уровень строки)');
END;
/
-- тест 
UPDATE TEST_TABLE SET value = value + 1 WHERE id IN (1, 2);
INSERT INTO TEST_TABLE (id, name, value) VALUES (11, 'Новый принтер', 500);
DELETE FROM TEST_TABLE WHERE id IN (10, 11);
--9.
CREATE TABLE AUDIT_LOG (
    OperationDate DATE DEFAULT SYSDATE,
    OperationType VARCHAR2(20),
    TriggerName   VARCHAR2(50),
    Data          VARCHAR2(500)
);
--10.
CREATE OR REPLACE TRIGGER TR_BEFORE_ROW_AUDIT
BEFORE INSERT OR UPDATE OR DELETE ON TEST_TABLE
FOR EACH ROW
DECLARE
    v_info VARCHAR2(500);
    v_type VARCHAR2(20);
BEGIN
    IF INSERTING THEN
        v_type := 'INSERT';
        v_info := 'NEW: id=' || :NEW.id || ', name=' || :NEW.name || ', val=' || :NEW.value;
    ELSIF UPDATING THEN
        v_type := 'UPDATE';
        v_info := 'OLD: id=' || :OLD.id || ', val=' || :OLD.value || ' -> NEW: id=' || :NEW.id || ', val=' || :NEW.value;
    ELSIF DELETING THEN
        v_type := 'DELETE';
        v_info := 'OLD: id=' || :OLD.id || ', name=' || :OLD.name;
    END IF;

    INSERT INTO AUDIT_LOG (OperationType, TriggerName, Data)
    VALUES (v_type, 'TR_BEFORE_ROW_AUDIT', v_info);
END;
/
--11. нарушение целостности 
INSERT INTO TEST_TABLE (id, name, value) VALUES (1, 'Дубликат', 999);
--12. DDL триггер
CREATE OR REPLACE TRIGGER TR_PREVENT_DROP
BEFORE DROP ON SCHEMA
BEGIN
    -- Проверяем имя объекта, который пытаются удалить
    IF DICTIONARY_OBJ_NAME = 'TEST_TABLE' AND DICTIONARY_OBJ_TYPE = 'TABLE' THEN
        DBMS_OUTPUT.PUT_LINE('--- ПОПЫТКА УДАЛЕНИЯ ТАБЛИЦЫ TEST_TABLE ЗАБЛОКИРОВАНА ---');
        RAISE_APPLICATION_ERROR(-20001, 'Удаление таблицы TEST_TABLE запрещено системным триггером!');
    END IF;
END;
/
DROP TABLE TEST_TABLE;
--13.
ALTER TRIGGER TR_BEFORE_ROW_AUDIT COMPILE;
DROP TABLE AUDIT_LOG;
--динамический триггер
CREATE OR REPLACE TRIGGER TR_BEFORE_ROW_AUDIT
BEFORE INSERT OR UPDATE OR DELETE ON TEST_TABLE
FOR EACH ROW
BEGIN
    BEGIN
        
        EXECUTE IMMEDIATE 'INSERT INTO AUDIT_LOG (OperationDate, OperationType, TriggerName, Data) 
                           VALUES (SYSDATE, :1, :2, :3)' 
        USING 'DML_OP', 'TR_BEFORE_ROW_AUDIT', 'ID: ' || :NEW.id;
    EXCEPTION
        WHEN OTHERS THEN
            -- Если таблицы нет
            DBMS_OUTPUT.PUT_LINE('Запись в AUDIT_LOG не удалась: Таблица не найдена.');
    END;
END;
/

INSERT INTO TEST_TABLE (id, name, value) 
VALUES (56, 'Тест отказоустойчивости', 555);
select * from AUDIT_LOG;
--14.
CREATE OR REPLACE VIEW V_TEST_TABLE AS 
SELECT id, name, value 
FROM TEST_TABLE;
CREATE OR REPLACE TRIGGER TR_INSTEAD_INSERT
INSTEAD OF INSERT ON V_TEST_TABLE
FOR EACH ROW
BEGIN
   
    DBMS_OUTPUT.PUT_LINE('Сработал INSTEAD OF триггер для ID: ' || :NEW.id);

  
    INSERT INTO TEST_TABLE (id, name, value)
    VALUES (:NEW.id, :NEW.name, :NEW.value);
    
END;
/

INSERT INTO V_TEST_TABLE (id, name, value) 
VALUES (53, 'Объект из View', 5000);

SELECT OperationType, TriggerName, Data FROM AUDIT_LOG;
