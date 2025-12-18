-- 6장
-- 6-1) world 데이터베이스의 country 테이블에서
-- country, continent, population 문자를 연결하고
-- 구분할 수 있는 공백 추가
use world;
select * from country;
select concat(name, ' ',continent, ' ',population)
from country;

-- 6-2) world 데이터베이스의 country 테이블에서 indepYear 열이 null인 데이터 조회
select name, 
IFNULL(indepyear, '데이터 없음') as `IndepYear`
from country
where indepyear is null;

-- 6-3) world 데이터베이스의 country 테이블에서 
-- name열을 모두 대문자나 소문자로 조회
select upper(name),
lower(name) 
from country;


-- 6-4) world 데이터베이스의 country 테이블에서
-- country 테이블 name열의 왼쪽, 오른쪽, 양쪽 공백 제거
select ltrim(name), 
trim(name), 
rtrim(name) 
from country;

-- 6-5) world 데이터베이스의 country 테이블에서 
-- name 열의 길이가 20보다 큰 데이터를
-- 열 길이가 높은 순서대로 내림차순 정렬
select name, LENGTH(name) 
from country 
where LENGTH(name) > 20
ORDER BY LENGTH(name) desc;

-- 6-6)
-- world 데이터베이스의 country 테이블에서
-- SurfaceArea 열의 소수점 자리까지만 조회
SELECT name, 
TRUNCATE(`SurfaceArea`,1)
from country;

-- 6-7)
-- world 데이터베이스의 country 테이블에서
-- Name 열의 2번째 문자부터 4개의 문자를 조회
SELECT name, 
SUBSTRING(name,2,4)
from country;

-- 6-8)
-- world 데이터베이스의 country 테이블에서
-- Code 열에 있는 A라는 글자를 Z로 변환
SELECT code, 
REPLACE(code,'A','Z')
from country;

-- 6-9)
-- world 데이터베이스의 country 테이블에서
-- Code 열에 있는 A를 Z로 변환하고
-- Z를 10번 반복하여 표시한 결과를 조회
SELECT code, 
REPLACE(code,'A',REPEAT('Z',10))
from country;

-- 6-10)
-- 현재 날짜 및 시간에서 24시간을 더하는 쿼리
SELECT NOW(), 
DATE_ADD(NOW(),INTERVAL 24 HOUR);

-- 6-11)
-- 현재 날짜 및 시간에서 24시간을 빼는 쿼리 
SELECT NOW(), 
DATE_SUB(NOW(),INTERVAL 24 HOUR);

-- 6-12)
-- 2024년은 1월 1일이 어떤 요일인지 조회
SELECT DAYNAME('2024-1-1');

-- 6-13)
-- world 데이터베이스의 country 테이블 전체 행 개수를 구하는 쿼리
select count(*)
from country;

-- 6-14)
-- world 데이터베이스의 country 테이블에서
-- GNP열의 합 및 평균, 최댓값, 최솟값을 구하는 쿼리
SELECT sum(gnp),
avg(gnp),
max(gnp),
MIN(gnp)
from country;

-- 6-15)
-- world 데이터베이스의 country 테이블에서
-- LifeEXpectancy 열을 소수 첫 번째 자리에서 반올림한 결과를 조회
SELECT name, lifeexpectancy, round(lifeexpectancy,0)
from country;

-- 6-16)
-- world 데이터베이스의 country 테이블에서
-- LifeExpectancy 열의 값이 높은 순서대로 순위를 부여하되
-- 동점일 경우 알파벳 순으로 하여 더 높은 순위를 부여하는 쿼리
SELECT ROW_NUMBER() OVER 
(ORDER BY `LifeExpectancy` DESC,
name asc) as 'row_number',
 `LifeExpectancy`, name
from country;

-- 6-17)
-- world 데이터베이스의 country 테이블에서
-- LifeExpectancy 열의 값이 높은 순서대로 순위를 부여하되
-- 동점일 경우 같은 순위를 부여하고 
-- 그다음 순위는 동점 순위 개수만큼 건너뛰고 다음 순위를 부여하는 쿼리
SELECT rank() OVER 
(ORDER BY `LifeExpectancy` DESC),
 `LifeExpectancy`, name
from country;

-- 6-18)
-- world 데이터베이스의 country 테이블에서
-- LifeExpectancy 열의 값이 높은 순서대로 순위를 부여하되
-- 동점일 경우 같은 순위를 부여하고
-- 그다음 순위는 동점 순위 개수를 무시하고 바로 다음 순위를 부여하는 쿼리
SELECT dense_rank() OVER 
(ORDER BY `LifeExpectancy` DESC),
 `LifeExpectancy`, name
from country;