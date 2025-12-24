-- 7 - 1) countrylanguage 테이블에서 
-- Percentage 열이 5보다 크면 5+, 5보다 작으면 5-로 표시하는 쿼리
select * from countrylanguage;
select `CountryCode`,`Percentage`,
CASE 
    WHEN Percentage >= 5 THEN '5+'
    ELSE '5-'
END AS Percentage_Group
FROM countrylanguage;

select `CountryCode`,`Language`,`Percentage`,
if (`Percentage`>= 5,'5+','5-') AS '--'
FROM countrylanguage;
-- 7 - 2) country테이블에서 
-- LifeExpectancy 열이 100보다 크면 Wow, 80보다 크면 Best 70보다 크면 Good, 
-- 60보다 크면 Normal 60보다 적으면 Sad를 표시하는 쿼리
SELECT * from country;
SELECT code,name,LifeExpectancy,
CASE
    WHEN LifeExpectancy >= 100 THEN 'Wow'
    WHEN LifeExpectancy >= 80 THEN 'Best'
    WHEN LifeExpectancy >= 70 THEN 'Good'
    WHEN LifeExpectancy >= 60 THEN 'Normal'
    ELSE 'Sad'
END AS LifeExpectancy_Group
FROM country;
-- 7 - 3) 두 개의 입력값(시작값, 마지막값)을 받아 
-- 두 입력값 범위 사이의 숫자를 순차적으로 더 하는 스토어드 프로시저를 작성
-- 이때, 생성하는 스토어드 프로시저의 이름을 doit_sum으로 하고 입력값으로는 0과 10
DELIMITER $$

CREATE PROCEDURE doit_sum(startNum INT, endNum INT)
BEGIN
  DECLARE total INT DEFAULT 0;
  DECLARE i INT;

  SET i = startNum;
  SET total = 0;

  WHILE i <= endNum DO
    SET total = total + i;
    SET i = i + 1;
  END WHILE;

  SELECT CONCAT('합: ', total) AS result;

END$$

DELIMITER ;
call doit_sum(0,10);
-- 7 - 4) 3번 문제에서 만든 doit_sum 스토어드 프로시저를 삭제하는 쿼리 작성
drop PROCEDURE doit_sum;
-- 7 - 5) country 테이블과 countrylanguage 테이블을 조합하여 
-- 각 국가별 사용하는 언어와 비율을 조회하는 뷰를 만들고 데이터를 조회하는 쿼리 작성
-- 이때 생성하는 뷰의 이름을 v_country_language로
SELECT * FROM country;
SELECT * FROM countrylanguage;
CREATE OR REPLACE VIEW v_country_language AS
SELECT 
  c.Code AS CountryCode,
  c.Name AS CountryName,
  cl.Language,
  cl.Percentage
FROM country c
INNER JOIN countrylanguage cl 
ON c.Code = cl.CountryCode;

SELECT * from v_country_language;
-- 7 - 6) 5번 문제에서 만든 v_country_language 뷰를 삭제하는 쿼리 작성
DROP View v_country_language;