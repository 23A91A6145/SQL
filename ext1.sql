
    -- 12.a [date functions]
    
-- 1. Current system date
SELECT SYSDATE FROM DUAL;
-- 2. Get the next Friday from today
SELECT NEXT_DAY(SYSDATE, 'FRIDAY') AS next_friday FROM DUAL;
-- 3. Add 3 months to today's date
SELECT ADD_MONTHS(SYSDATE, 3) AS future_date FROM DUAL;
-- 4. Get the last day of the current month
SELECT LAST_DAY(SYSDATE) AS last_day_of_month FROM DUAL;
-- 5. Number of months between two dates
SELECT MONTHS_BETWEEN(TO_DATE('10-APR-2025', 'DD-MON-YYYY'), TO_DATE('10-JAN-2025', 'DD-MON-YYYY')) AS months_gap
FROM DUAL;
-- 6. Least and Greatest of two dates
SELECT LEAST(TO_DATE('01-APR-2025','DD-MON-YYYY'), SYSDATE) AS earlier_date,
       GREATEST(TO_DATE('01-APR-2025','DD-MON-YYYY'), SYSDATE) AS later_date
FROM DUAL;
-- 7. Truncate date to beginning of the month
SELECT TRUNC(SYSDATE, 'MONTH') AS month_start FROM DUAL;
-- 8. Round date to the nearest month
SELECT ROUND(SYSDATE, 'MONTH') AS rounded_date FROM DUAL;
-- 9. Convert date to character (string)
SELECT TO_CHAR(SYSDATE, 'DD-Mon-YYYY HH:MI:SS AM') AS formatted_date FROM DUAL;
-- 10. Convert string to date
SELECT TO_DATE('25-DEC-2025', 'DD-MON-YYYY') AS christmas FROM DUAL;


  -- 12.b [TCL] ( commit,rololback,save point)

SET SERVEROUTPUT ON;    
DECLARE
BEGIN
    -- First insert
    INSERT INTO STUDENT (id, name, age, grade)
    VALUES (1, 'Alice', 20, 'A');
    
    SAVEPOINT sp1;  -- Savepoint after first insert

    -- Second insert
    INSERT INTO STUDENT (id, name, age, grade)
    VALUES (2, 'Bob', 21, 'B');
    
    SAVEPOINT sp2;  -- Savepoint after second insert

    -- Third insert with an intentional error (e.g., duplicate primary key)
    BEGIN
        INSERT INTO STUDENT (id, name, age, grade)
        VALUES (1, 'Charlie', 22, 'C');  -- Error: id=1 already exists
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error occurred: ' || SQLERRM);
            ROLLBACK TO sp2;  -- Rollback to second insert
    END;

    -- Commit the successful inserts
    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Transaction completed.');
END;
/
