use sqldb;

SELECT * from usertbl;
SELECT * from buytbl;

SELECT count(*) from usertbl;

SELECT count(*) from buytbl;

-- 조인
select * from usertbl, buytbl;

select usertbl.name, buytbl.`prodName` from usertbl, buytbl where usertbl.`userID` = buytbl.`userID`;

select usertbl.name, buytbl.`prodName` from usertbl INNER JOIN buytbl on usertbl.`userID` = buytbl.`userID`;

select * from usertbl LEFT OUTER JOIN buytbl on usertbl.`userID` = buytbl.`userID`;

select * from usertbl RIGHT OUTER JOIN buytbl on usertbl.`userID` = buytbl.`userID`;


select U.userID, U.name, B.prodName, U.addr, CONCAT(U.mobile1, U.mobile2)
from usertbl U LEFT OUTER JOIN buytbl B on U.`userID` = B.`userID`
WHERE U.addr = '서울';

-- UNION
SELECT name,addr from usertbl
UNION
SELECT * from buytbl;


-- use sqldb;

-- create Table emptbl (
--     emp CHAR(3),
--     manager CHAR(3),
--     empTel VARCHAR(8)
-- );

-- INSERT INTO emptbl VALUES ('나사장', NULL, '0000');
-- INSERT INTO emptbl VALUES ('김재무','나사장','2222');
-- INSERT INTO emptbl VALUES ('김부장','김재무','2222-1');
-- INSERT INTO emptbl VALUES ('이부장','김재무','2222-2');
-- INSERT INTO emptbl VALUES ('우대리','이부장','2222-2-1');
-- INSERT INTO emptbl VALUES ('지사원','이부장','2222-2-2');
-- INSERT INTO emptbl VALUES ('이영업','나사장','1111');
-- INSERT INTO emptbl VALUES ('현과장','이영업','1111-1');
-- INSERT INTO emptbl VALUES ('최정보','나사장','3333');
-- INSERT INTO emptbl VALUES ('윤차장','최정보','3333-1');
-- INSERT INTO emptbl VALUES ('이주임','윤차장','3333-1-1');
-- UPDATE emptbl
-- set emp = '한과장'
-- where emp = '현과장';
SELECT * from emptbl;

-- self join
-- 우 대리의 직속 상관의 연락처
SELECT * from emptbl A inner join emptbl B on A.manager = B.emp;

SELECT A.emp as '부하직원',
B.emp as '직속상관',
B.`empTel` as '직속상관연락처' 
from emptbl A 
inner join emptbl B 
on A.manager = B.emp
where A.emp = '우대리';

-- CREATE Table stdtbl(
--     stdName VARCHAR(10) not NULL PRIMARY KEY,
--     addr CHAR(4) NOT NULL
-- );

-- CREATE Table clubtbl(
--     clubName VARCHAR(10) not NULL PRIMARY KEY,
--     roomNo CHAR(4) not NULL
-- );

-- CREATE Table stdclubtbl(
--     num int AUTO_INCREMENT not NULL PRIMARY KEY,
--     stdName VARCHAR(10) NOT NULL,
--     clubName VARCHAR(10) NOT NULL,
--     Foreign Key (stdName) REFERENCES stdtbl(stdName),
--     Foreign Key (clubName) REFERENCES clubtbl(clubName)
-- );

INSERT INTO stdtbl VALUES
('김범수','경남'),
('성시경','서울'),
('조용필','경기'),
('은지원','경북'),
('바비킴','서울');

SELECT * from stdtbl;

INSERT INTO clubtbl VALUES
('수영','101호'),
('바둑','102호'),
('축구','103호'),
('봉사','104호');

SELECT * from clubtbl;

INSERT INTO stdclubtbl VALUES
(NULL, '김범수','바둑'),
(NULL, '김범수','축구'),
(NULL, '조용필','축구'),
(NULL, '은지원','축구'),
(NULL, '은지원','봉사'),
(NULL, '바비킴','봉사');

SELECT * from stdclubtbl;
SELECT stdName, addr FROM stdtbl;
SELECT clubName, roomNo FROM clubtbl;

-- 미션1
-- 학생 테이블, 동아리 테이블, 학생동아리 테이블을 이용해서 학생을 기준으로 학생이름/지역/가입한 동아리/동아리방을 출력

SELECT S.`stdName`, S.addr, C.`clubName`, C.`roomNo` 
from stdtbl S 
INNER JOIN stdclubtbl SC 
ON S.`stdName` = SC.`stdName` 
INNER JOIN clubtbl C 
ON SC.`clubName` = C.`clubName`; 

SELECT stdtbl.stdName, stdtbl.addr, clubtbl.clubName, clubtbl.roomNo
from stdtbl, clubtbl, stdclubtbl 
WHERE stdtbl.stdname= stdclubtbl.stdname and clubTbl.clubName= stdclubtbl.clubName ;

-- 미션2
-- 동아리를 기준으로 가입한 학생의 목록을 출력
SELECT C.clubName, C.`roomNo`, S.stdName, S.addr
from stdtbl S 
INNER JOIN stdclubtbl SC
on SC.`stdName` = S.`stdName`
INNER JOIN clubtbl C
on SC.`clubName` = C.`clubName`
ORDER BY C.`clubName`;

-- 전체 회원의 구매 기록을 출력하되 구매 기록이 없는 회원도 출력
SELECT * from buytbl;
SELECT * from usertbl;

SELECT usertbl.name, buytbl.`prodName` 
from usertbl
LEFT OUTER JOIN buytbl
on usertbl.`userID` = buytbl.`userID`;

SELECT * 
from usertbl, buytbl 
WHERE usertbl.`userID` = buytbl.`userID`;

SELECT usertbl.name, buytbl.`prodName`
from usertbl left OUTER JOIN buytbl 
on usertbl.`userID` = buytbl.`userID`;

-- 구매 내역이 없는 회원의 목록

SELECT usertbl.name, buytbl.`prodName`
from usertbl left OUTER JOIN buytbl 
on usertbl.`userID` = buytbl.`userID`
where buytbl.`prodName` is NULL;


SELECT * from stdclubtbl;
SELECT stdName, addr FROM stdtbl;
SELECT clubName, roomNo FROM clubtbl;
-- 1)
-- 동아리에 가입하지 않은 학생 출력 - 성시경의 클럽 이름에 null
SELECT stdtbl.`stdName`, clubtbl.`clubName`
FROM stdtbl
LEFT OUTER JOIN stdclubtbl
on stdtbl.`stdName` = stdclubtbl.`stdName`
LEFT OUTER JOIN clubtbl
on stdclubtbl.`clubName` = clubtbl.`clubName`
where clubtbl.`clubName` is null;
-- 2)
-- 동아리를 기준으로 가입된 학생 출력하되, 가입 학생이 하나도 없는 동아리도 출력, 수영쪽에 학생이 null
SELECT clubtbl.`clubName`, stdtbl.`stdName`
from stdtbl
LEFT OUTER JOIN stdclubtbl
on stdclubtbl.`stdName` = stdtbl.`stdName`
RIGHT OUTER JOIN clubtbl
on clubtbl.`clubName` = stdclubtbl.`clubName`;


-- 3)
-- 위의 두 결과를 하나로 합쳐보자(UNION)
-- 즉, 동아리에 가입하지 않은 학생도 출력되고 학생이 한 명도 없는 동아리도 출력
SELECT stdtbl.`stdName`,clubtbl.`clubName`
FROM stdtbl
LEFT OUTER JOIN stdclubtbl
on stdtbl.`stdName` = stdclubtbl.`stdName`
LEFT OUTER JOIN clubtbl
on stdclubtbl.`clubName` = clubtbl.`clubName`
where clubtbl.`clubName` is null
UNION
SELECT clubtbl.`clubName`,stdtbl.`stdName`
from stdtbl
LEFT OUTER JOIN stdclubtbl
on stdclubtbl.`stdName` = stdtbl.`stdName`
RIGHT OUTER JOIN clubtbl
on clubtbl.`clubName` = stdclubtbl.`clubName`;

-- 4)
-- 교재 5,6장 연습문제 풀이 후 제출
use world;

SELECT * from city;
SELECT * from country;
SELECT * from countrylanguage;
select * from film_actor;

-- 1)
SELECT country.Name, city.name
from country
inner join city
on country.code = city.Countrycode
where country.name = 'United States'


use world;
-- 2) city 테이블에서 인구가 가장 많은 도시 상위 10개
-- country 테이블에서 해당 도시 국가 이름과 국가 총인구, GNP, 수명 조회
-- 조인
SELECT city.name, country.NAME, country.population, country.gnp, country.lifeExpectancy
from city
INNER JOIN country
on city.countrycode = country.code
order by city.population desc limit 10;

-- 서브쿼리
SELECT a.name, a.countrycode, a.population,
b.name, b.population, b.lifeexpectancy, b.gnp
from (SELECT name, countrycode, population
from city 
order by population desc limit 10) as a
inner join country as b on a.countrycode = b.code;
-- 3)
-- 조인
select countrylanguage.LANGUAGE, country.*
from countrylanguage
inner join country
on countrylanguage.countrycode = country.code
where countrylanguage.LANGUAGE = 'english';

-- 서브쿼리
select *
from country
where code
in(SELECT countrycode 
from countrylanguage 
where countrylanguage.LANGUAGE = 'english'); 
-- 4)
use sakila;

SELECT * from actor;
SELECT * from film;
SELECT * from category;
SELECT * from film_category;
select * from film_actor;

SELECT actor.first_name, actor.last_name, film.title, film.release_year
from actor
inner join film_actor
on actor.actor_id = film_actor.actor_id
inner join film
on film_actor.film_id = film.film_id
inner join film_category
on film.film_id = film_category.film_id
inner join category
on film_category.category_id = category.category_id
where category.name='Action';

-- 5)
select * from film;
select * from rental;
select * from inventory;
select * from category;
select * from payment;

WITH cte_film (film_id, title, category_name)
AS (
  SELECT a.film_id, a.title, c.name as category_name
  FROM film AS a
  INNER JOIN film_category AS b ON a.film_id = b.film_id
  INNER JOIN category AS c ON b.category_id = c.category_id
), cte_payment (customer_id, amount, film_id)
AS (
  SELECT a.customer_id, b.amount, c.film_id
  FROM rental AS a
INNER JOIN payment AS b on a.rental_id = b.rental_id
INNER JOIN inventory AS c ON a.inventory_id = c.inventory_id
) 
SELECT
a.customer_id, a.first_name, a.last_name,
c.category_name,
COUNT(*) as rental_count,
sum(b.amount) AS amount
from customer as A
INNER JOIN cte_payment as b on a.customer_id = b.customer_id
INNER JOIN cte_film as c on b.film_id = c.film_id
GROUP BY a.customer_id, a.first_name, a.last_name, c.category_name
ORDER BY a.customer_id;

use sakila;

-- 6)

DROP TABLE IF EXISTS emp;
CREATE TABLE emp
(
employee_id int NOT NULL PRIMARY KEY,
employee_name varchar(50) NOT NULL,
manager_id int NULL
);

INSERT INTO emp VALUES (101, '이지연', NULL);
INSERT INTO emp VALUES (102, '강정훈', 101);
INSERT INTO emp VALUES (103, '임도환', 101);
INSERT INTO emp VALUES (104, '민가영', 102);
INSERT INTO emp VALUES (105, '김민찬', 102);
INSERT INTO emp VALUES (106, '장미선', 103);
INSERT INTO emp VALUES (107, '김시영', 103);
INSERT INTO emp VALUES (108, '이재윤', 105);
INSERT INTO emp VALUES (109, '오하나', 105);
INSERT INTO emp VALUES (110, '심성우', 106);

SELECT * FROM emp;

WITH RECURSIVE cte_emp (employee_id, employee_name, manager_id, employee_level)
AS
(
    SELECT
        employee_id, employee_name, manager_id, 1 as employee_level
    FROM emp
    WHERE manager_id IS NULL

UNION ALL

SELECT
    e.employee_id, e.employee_name, e.manager_id, r.employee_level + 1
FROM emp AS e
INNER JOIN cte_emp AS r ON e.manager_id = r.employee_id  )
SELECT
    employee_name, employee_level,
    (SELECT employee_name FROM emp WHERE employee_id = cte_emp.manager_id) AS Manager
FROM cte_emp
ORDER BY employee_level, manager_id;
