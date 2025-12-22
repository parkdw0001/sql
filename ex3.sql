-- 트리거 : 이전의 값을 보관하고 싶을 때

create table tbl_trigger_1 (
    col_1 int,
    col_2 VARCHAR(50)
);

CREATE Table tbl_trigger_2 (
    col_1 int,
    col_2 VARCHAR(50)
);

INSERT INTO tbl_trigger_1 VALUES (1, '데이터 1 입력');

SELECT * from tbl_trigger_1;

DELIMITER $$

CREATE Trigger dot_update_trigger
AFTER UPDATE
on tbl_trigger_1
for EACH ROW

begin
INSERT INTO tbl_trigger_2 VALUES(OLD.col_1, OLD.col_2);

END $$

DELIMITER ;

SET sql_safe_updates = 0;
UPDATE tbl_trigger_1 SET col_1 = 2, col_2 = '1을 2로 수정';

SELECT * FROM tbl_trigger_2;
SELECT * FROM tbl_trigger_1;