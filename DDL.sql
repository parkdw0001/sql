-- SELECT * FROM tabledb.buytbl;

-- INSERT INTO buytbl VALUES(NULL, 'KBS', '운동화', NULL, 30, 2); 
-- INSERT INTO buytbl VALUES(NULL, 'KBS', '노트북', '전자', 1000, 1); 
-- INSERT INTO buytbl VALUES(NULL, 'JYP', '모니터', '전자', 200, 1);

-- drop table buytbl;
-- drop table usertbl;

-- drop table if exists userTBL;

-- create table userTBL(
-- userID char(8) not null,
-- name varchar(10) not null,
-- birthYear int not null
-- );
-- 주 키 추가
-- alter table userTBL
-- add constraint PK_userTBL_userID primary key (userID);


-- constraint primary key PK_userTBL_userID (userID)
-- 주 키 해제
-- alter table userTBL
-- drop primary key;

-- drop table if exists buyTBL, userTBL;

-- CREATE TABLE userTBL 
-- ( userID  CHAR(8) NOT NULL PRIMARY KEY, 
--   userName    VARCHAR(10) NOT NULL, 
--   birthYear   INT NOT NULL 
-- );

-- drop table if exists buytbl;

-- CREATE TABLE buyTBL 
-- (  num INT AUTO_INCREMENT NOT NULL PRIMARY KEY , 
--    userID  CHAR(8) NOT NULL, 
--    prodName CHAR(6) NOT NULL
-- );


-- ALTER TABLE 문을 이용하여 외래키 제약 추가
-- alter table buytbl 
-- add constraint FK_userTBL_buyTBL foreign key(userID) REFERENCES userTBL(userID);

-- describe buytbl;
-- show create table buytbl;

-- 외래키 제약 제거
-- alter table buyTBL
-- drop foreign key FK_userTBL_buyTBL;

-- ALTER TABLE 문을 이용하여 외래키 제약 추가
-- alter table buytbl 
-- add constraint FK_userTBL_buyTBL foreign key(userID) REFERENCES userTBL(userID)
-- on update cascade;

-- unique
-- UNIQUE 제약 조건
-- 중복되지 않는 유일한 값을 입력해야 하는 조건
-- 기본키 제약 조거노가 거의 비슷하지만 NULL 값은 허용

-- drop table if exists userTBL;
-- CREATE TABLE userTBL 
-- ( userID  CHAR(8) NOT NULL PRIMARY KEY, 
--   userName    VARCHAR(10) NOT NULL, 
--   birthYear   INT NOT NULL,  
--   email   CHAR(30) NULL  UNIQUE
-- );

-- CREATE TABLE userTBL 
-- ( userID  	CHAR(8) NOT NULL PRIMARY KEY,  
--   userName    VARCHAR(10) NOT NULL, 
--   birthYear	int NOT NULL DEFAULT -1,
--   addr	 CHAR(2) NOT NULL DEFAULT '서울',
--   mobile1	CHAR(3) NULL, 
--   mobile2	CHAR(8) NULL, 
--   height	smallint NULL DEFAULT 170, 
--   mDate    	date NULL
-- );

-- select * from usertbl;
-- insert into usertbl(userID, userName,mobile1,mobile2,mDate) values('hhh','hong',null,null,null);

-- NULL 값 허용
-- 특정 열에 NULL 값을 허용하려면 NULL, 허용하지 않으려면 NOT NULL 설정
-- 기본키(PK)는 자동으로 NOT NULL 적용 (별도 설정 불필요)
-- NULL은 0, 빈 문자(''), 공백(' '‌)과 다름 (데이터 없음의 의미)

-- CHECK 제약 조건
-- 입력되는 데이터를 점검하여 특정 조건을 만족하는 값만 허용
-- birthYear는 1900년 이상, 2030년 이하
-- userName은 NULL 값 허용하지 않음
-- DROP TABLE IF EXISTS userTBL;
-- CREATE TABLE userTBL
-- ( userID CHAR(8) PRIMARY KEY,
--   userName VARCHAR(10) ,
--   birthYear INT CHECK (birthYear >= 1900 AND birthYear <= 2030),
--   mobile1 char(3) NULL,
--   CONSTRAINT CK_userName CHECK (userName IS NOT NULL)
-- );

-- insert into usertbl(userID,userName,birthYear,mobile1) values('hhh','hong','2033',null);
-- insert into usertbl(userID,userName,birthYear,mobile1) values(null,'hong','2020',null);

-- 임시 테이블 연습(다른 세션에서 연습)
-- CREATE TEMPORARY TABLE  IF NOT EXISTS  tempTBL (id INT, userName CHAR(5));
-- DESCRIBE tempTBL;
-- INSERT INTO tempTBL VALUES (1, 'Cook');
-- select * from temptbl;
-- drop table temptbl;

-- 테이블 삭제
-- DROP TABLE 테이블이름;

-- 테이블 삭제 시 주의점
-- 외래키(FK) 제약 조건이 걸려 있는 기준 테이블은 직접 삭제 불가
-- 외래키 테이블을 먼저 삭제한 후 기준 테이블 삭제
-- 예: buyTBL이 존재하는 경우 userTBL을 바로 삭제할 수 없음
-- 여러 개의 테이블을 동시에 삭제 가능
-- DROP TABLE 테이블1, 테이블2, 테이블3;


-- 테이블 수정
-- ALTER TABLE 문: 기존 테이블의 구조를 추가, 삭제, 변경할 때 사용
-- 제약 조건 추가 및 변경에도 사용됨

-- CREATE TABLE userTBL
-- ( userID CHAR(8) PRIMARY KEY,
--   userName VARCHAR(10) ,
--   birthYear INT CHECK (birthYear >= 1900 AND birthYear <= 2030),
--   mobile1 char(3) NULL,
--   CONSTRAINT CK_userName CHECK (userName IS NOT NULL)
-- );

-- ALTER TABLE userTbl
--    ADD CONSTRAINT CK_mobile1
--       CHECK (mobile1 IN ('010','011','016','017','018','019')) ;


-- 열 추가
-- ALTER TABLE userTBL 
--       ADD homepage VARCHAR(30) -- 열 추가 
--              DEFAULT 'http://www.hanbit.co.kr' -- 디폴트 값 
--              NULL; -- NULL 허용

-- 열 삭제
-- ALTER TABLE userTBL
-- 	DROP COLUMN mobile1;

-- select * from usertbl;
-- drop table if exists userTBL;

-- 열 데이터 형식 변경
-- CREATE TABLE userTBL
-- ( userID CHAR(8) PRIMARY KEY,
--   userName VARCHAR(10) 
-- );

-- ALTER TABLE userTBL
-- 	CHANGE COLUMN userName uName VARCHAR(20) NULL ;

DROP TABLE IF EXISTS buyTBL, userTBL;
CREATE TABLE userTBL 
( userID  CHAR(8), 
  userName    VARCHAR(10),
  birthYear   INT,  
  addr	  CHAR(2), 
  mobile1	CHAR(3), 
  mobile2   CHAR(8), 
  height    SMALLINT, 
  mDate    DATE 
);
CREATE TABLE buyTBL 
(  num INT AUTO_INCREMENT PRIMARY KEY,
   userID  CHAR(8),
   prodName CHAR(6),
   groupName CHAR(4),
   price     INT ,
   amount    SMALLINT
);

INSERT INTO userTBL VALUES('YJS', '유재석', 1972, '서울', '010', '11111111', 178, '2008-8-8');
INSERT INTO userTBL VALUES('KHD', '강호동', NULL, '경북', '011', '22222222', 182, '2007-7-7');
INSERT INTO userTBL VALUES('KKJ', '김국진', 1865, '서울', '019', '33333333', 171, '2009-9-9');
INSERT INTO userTBL VALUES('KYM', '김용만', 1967, '서울', '010', '44444444', 177, '2015-5-5');

INSERT INTO buyTBL VALUES(NULL, 'KHD', '운동화', NULL   , 30,   2);
INSERT INTO buyTBL VALUES(NULL, 'KHD', '노트북', '전자', 1000, 1);
INSERT INTO buyTBL VALUES(NULL, 'KYM', '모니터', '전자', 200,  1);
INSERT INTO buyTBL VALUES(NULL, 'PSH', '모니터', '전자', 200,  5);

select * from usertbl;
select * from buytbl;

ALTER TABLE userTBL
	ADD CONSTRAINT PK_userTBL_userID
	PRIMARY KEY (userID);

DESC userTBL;

DELETE FROM buyTBL WHERE userID = 'PSH';
ALTER TABLE buyTBL 
      ADD CONSTRAINT FK_userTBL_buyTBL 
      FOREIGN KEY (userID) 
      REFERENCES userTBL (userID);
      
INSERT INTO buyTBL VALUES (NULL, 'PSH', '모니터', '전자', 200, 5);

SET foreign_key_checks = 0;
INSERT INTO buyTBL VALUES (NULL, 'PSH', '모니터', '전자', 200, 5);
INSERT INTO buyTBL VALUES (NULL, 'KHD', '청바지', '의류', 50, 3);
INSERT INTO buyTBL VALUES (NULL, 'PSH', '메모리', '전자', 80, 10);
INSERT INTO buyTBL VALUES (NULL, 'KJD', '책', '서적', 15, 5);
INSERT INTO buyTBL VALUES (NULL, 'LHJ', '책', '서적', 15, 2);
INSERT INTO buyTBL VALUES (NULL, 'LHJ', '청바지', '의류', 50, 1);
INSERT INTO buyTBL VALUES (NULL, 'PSH', '운동화', NULL, 30, 2);
INSERT INTO buyTBL VALUES (NULL, 'LHJ', '책', '서적', 15, 1);
INSERT INTO buyTBL VALUES (NULL, 'PSH', '운동화', NULL, 30, 2);
SET foreign_key_checks = 1;

ALTER TABLE userTBL 
      ADD CONSTRAINT CK_birthYear 
      CHECK (birthYear >= 1900 AND birthYear <= YEAR(CURDATE()));
      
UPDATE usertbl SET birthYear=1970 WHERE userID='KHD';
UPDATE usertbl SET birthYear=1965 WHERE userID='KKJ';

INSERT INTO usertbl VALUES('PNR', '박나래', 2999, '주점', NULL , NULL , 157, '2028-12-12');
INSERT INTO userTBL VALUES ('KJD', '김제동', 1974, '경남', NULL, NULL, 173, '2013-3-3');
INSERT INTO userTBL VALUES ('NHS', '남희석', 1971, '충남', '016', '66666666', 180, '2017-4-4');
INSERT INTO userTBL VALUES ('SDY', '신동엽', 1971, '경기', NULL, NULL, 176, '2008-10-10');
INSERT INTO userTBL VALUES ('LHJ', '이휘재', 1972, '경기', '011', '88888888', 180, '2006-4-4');
INSERT INTO userTBL VALUES ('LKK', '이경규', 1960, '경남', '018', '99999999', 170, '2004-12-12');
INSERT INTO userTBL VALUES ('PSH', '박수홍', 1970, '서울', '010', '00000000', 183, '2012-5-5');

UPDATE userTBL SET userID = 'PARK' WHERE userID='PSH';
SET foreign_key_checks = 0;
UPDATE userTBL SET userID = 'PARK' WHERE userID='PSH';
SET foreign_key_checks = 1;

SELECT B.userID, U.userName, B.prodName, U.addr, CONCAT(U.mobile1, U.mobile2) AS '연락처'
    FROM buyTBL B
        INNER JOIN userTBL U
            ON B.userID = U.userID;

SELECT COUNT(*) FROM buyTBL;

SELECT B.userID, U.userName, B.prodName, U.addr, CONCAT(U.mobile1, U.mobile2) AS '연락처'
    FROM buyTBL B
        LEFT OUTER JOIN userTBL U
            ON B.userID = U.userID
    ORDER BY B.userID;
    
SET foreign_key_checks = 0;
UPDATE userTBL SET userID = 'PSH' WHERE userID='PARK';
SET foreign_key_checks = 1;

ALTER TABLE buyTBL
    DROP FOREIGN KEY FK_userTBL_buyTBL;
    
ALTER TABLE buyTBL
    ADD CONSTRAINT FK_userTBL_buyTBL
        FOREIGN KEY (userID)
        REFERENCES userTBL (userID)
        ON UPDATE CASCADE;
        
UPDATE userTBL SET userID = 'PARK' WHERE userID='PSH';

SELECT B.userID, U.userName, B.prodName, U.addr, CONCAT(U.mobile1, U.mobile2) AS '연락처'
    FROM buyTBL B
        INNER JOIN userTBL U
            ON B.userID = U.userID
    ORDER BY B.userID;
    
DELETE FROM userTBL WHERE userID = 'PARK';

ALTER TABLE buyTBL
    DROP FOREIGN KEY FK_userTBL_buyTBL;
    
ALTER TABLE buyTBL
    ADD CONSTRAINT FK_userTBL_buyTBL
        FOREIGN KEY (userID)
        REFERENCES userTBL (userID)
        ON UPDATE CASCADE
        ON DELETE CASCADE;
DELETE FROM userTBL WHERE userID = 'PARK';

SELECT * FROM buyTBL;

ALTER TABLE userTBL
    DROP COLUMN birthYear;

SELECT * FROM userTBL;