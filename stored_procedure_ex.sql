-- DROP Procedure if EXISTS doit_proc;
-- SELECT count(*) FROM customer;
-- -- stored procedure 틀
-- DELIMITER $$

-- create Procedure doit_proc()
-- begin
-- -- 변수 선언
--     DECLARE customer_cnt int;
--     DECLARE add_number int;

-- -- 초기값 설정
--     SET customer_cnt = 0;
--     SET add_number = 100;

--     SET customer_cnt = (SELECT count(*) FROM customer);

--     SELECT customer_cnt + add_number;
    
-- end $$

-- DELIMITER ;
-- call doit_proc();

-- show CREATE PROCEDURE doit_proc;

-- DROP Procedure doit_proc;

-- DELIMITER $$
-- CREATE Procedure doit_proc()
-- begin
--     DECLARE customer_cnt int;
--     DECLARE add_number int;

--     SET customer_cnt = 0;
--     SET add_number = 100;

--     SET customer_cnt = (SELECT count(*) from customer);
--     SELECT customer_cnt + add_number;
-- END $$
-- DELIMITER ;

-- drop Procedure doit_proc;


-- if
-- store_id가 1이면 변수 s_id_one에 1씩 더하고,
-- store_id가 1이 아니면 변수 s_id_two에 1씩 더하고 마지막에 select로 결과 반환

select * from customer where customer_id = 1;
select * from customer where customer_id = 2;
select * from customer where customer_id = 3;
select * from customer where customer_id = 4;
DELIMITER $$
CREATE Procedure doit_if(customer_id_input int)
begin
-- 변수 선언
   DECLARE store_id_i int;
   DECLARE s_id_one int;
   DECLARE s_id_two int;
-- 초기값 설정
   set store_id_i = (SELECT store_id from customer where customer_id = customer_id_input);

   IF store_id_i = 1 THEN
        set s_id_one = 1;
   Else
        set s_id_two = 2;
   end IF;
        
   SELECT store_id_i, s_id_one, s_id_two;
END $$
DELIMITER ;

call doit_if(4);

drop Procedure doit_if;