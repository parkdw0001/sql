-- 3)
-- sqldb의 구매 테이블(buytbl)에 구매액이 1500원 이상인 고객은 '최우수'
-- 1000원 이상인 고객은 '우수'
-- 1원 이상인 고객은 '일반'
-- 구매실적이 없는 고객 '유령고객'

SELECT * from buytbl;

DELIMITER $$

CREATE Procedure customer_class()
begin
    SELECT 
        `userID` AS 고객ID,
        IFNULL(SUM(price * amount), 0) AS 총구매금액,
CASE
            WHEN IFNULL(SUM(price * amount), 0) >= 1500 THEN '최우수'
            WHEN IFNULL(SUM(price * amount), 0) >= 1000 THEN '우수'
            WHEN IFNULL(SUM(price * amount), 0) >= 1 THEN '일반'
            ELSE '유령고객'
        END AS 등급
FROM buytbl
    GROUP BY `userID`;
END $$

DELIMITER;
call customer_class ();
SELECT * from buytbl;

DROP Procedure customer_class;

-- 3-2)
SELECT U.userID, U.name, sum(price * amount) as '총 구매액' ,
    CASE 
        WHEN (sum(price * amount)>=1500) THEN  '최우수고객'
        WHEN (sum(price * amount)>=1000) THEN  '우수고객'
        WHEN (sum(price * amount)>=1) THEN  '일반고객'
        ELSE  '유령고객'
    END as '고객등급'
FROM buytbl B RIGHT OUTER JOIN usertbl U on B.userID=U.userID
GROUP BY U.userID, U.name
ORDER BY sum(price * amount) DESC;


-- 반복문
DELIMITER $$
create Procedure whileProc()
BEGIN
--  변수 선언(i)

    DECLARE i int;
    DECLARE tot int;

-- 변수 값 할당 set
    set i = 1;
    set tot = 0;
    while(i<=100) DO
        set tot = tot + i;
        set i = i+1;
    end WHILE;

    select tot;

end $$

DELIMITER ;
call `whileProc`;

-- 오류 처리
DELIMITER $$
create Procedure errorProc()
begin
    DECLARE CONTINUE HANDLER for SQLEXCEPTION select '테이블 없음';
    select * from dsjkafd;
end$$

DELIMITER ;
call `errorProc`;

-- 동적 sql

-- sql 문을 미리 만들어 놓고 나중에 실행

SELECT * from usertbl where `userID` = 'EJW';

create table myTable (
    id int AUTO_INCREMENT PRIMARY KEY,
    mDate DATETIME
);

SELECT * from mytable;

set @curDATE = CURRENT_DATE()

SELECT @curDATE;

-- ? 플레이스 홀더
PREPARE myQuery FROM 'insert into myTable values(null,?)';

EXECUTE myQuery using @curDATE;

DEALLOCATE PREPARE myQuery;

USE sqlDB;
DROP PROCEDURE IF EXISTS cursorProc;
DELIMITER $$
CREATE PROCEDURE cursorProc()
BEGIN
  DECLARE userHeight INT;
  DECLARE cnt INT DEFAULT 0;
  DECLARE totalHeight INT DEFAULT 0;
  DECLARE endOfRow BOOLEAN DEFAULT FALSE;
  DECLARE userCursor CURSOR FOR
    SELECT height FROM userTbl;

DECLARE CONTINUE HANDLER FOR NOT FOUND
    SET endOfRow = TRUE;

OPEN userCursor;

cursor_loop: LOOP
    FETCH userCursor INTO userHeight;

    IF endOfRow THEN
        LEAVE cursor_loop;
    END IF;

SET cnt = cnt + 1;                                
SET totalHeight = totalHeight + userHeight;        

END LOOP cursor_loop;

SELECT CONCAT('고객 키의 평균 ==> ', (totalHeight / cnt));  

CLOSE userCursor;                                  
END $$
DELIMITER ;
call cursorProc();
