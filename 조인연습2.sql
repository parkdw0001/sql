-- SELECT * from stdtbl
-- UNION
-- SELECT * from clubtbl;

-- UNION ALL은 중복된 열까지 모두 출력
SELECT * from stdclubtbl
UNION ALL
SELECT * from clubtbl;

-- 서브 쿼리에서 not in
-- in ~ 에 포함
-- usertbl에서 mobile1이 null인 값 출력

SELECT * from usertbl;

SELECT * from usertbl where mobile1 is null;
SELECT name from usertbl where mobile1 is null;

-- 그 사람을 제외하고 전화번호를 01000000000로 조회
SELECT name, concat(mobile1,mobile2) 
from usertbl
where name not in (SELECT name from usertbl where mobile1 is null);

-- 전화 번호 없는 사람 이름 나오게
SELECT name, concat(mobile1,mobile2) 
from usertbl
where name in (SELECT name from usertbl where mobile1 is null);

SELECT name, concat(mobile1,mobile2) 
from usertbl
where name not in (SELECT name from usertbl where mobile1 is not null);

SELECT * from usertbl;

SELECT * from usertbl where mobile1 is null;
SELECT name from usertbl where mobile1 is null;

SELECT name, CONCAT(mobile1,mobile2)
from usertbl
where name
not in (SELECT name from usertbl where mobile1 is null);

SELECT name, CONCAT(mobile1,mobile2) 
from usertbl 
where name 
in(SELECT name from usertbl where mobile1 is not null);