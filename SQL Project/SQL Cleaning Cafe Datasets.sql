select * 
from cafe;

create table cafe_staging
like cafe;

select * 
from cafe_staging;

INSERT INTO cafe_staging
SELECT * FROM cafe;

alter table cafe_staging
rename column `Transaction ID` to transaction_id;

alter table cafe_staging
rename column `Transaction Date` to transaction_date;

alter table cafe_staging
rename column `Price Per Unit` to price;

alter table cafe_staging
rename column `Total Spent` to total_spent;

alter table cafe_staging
rename column `Payment Method` to Payment_Method;

select *,
row_number() over(partition by transaction_id, Item, Quantity, price, total_spent,
Payment_Method, Location, transaction_date order by Item) as row_num
from cafe_staging;

select Item, max(total_spent)
from cafe_staging
group by Item
;

SELECT count(*)
from cafe_staging;

select transaction_id, count(*)
from cafe_staging
group by transaction_id
having count(*) >1;

select *
from cafe_staging
where item is null or item='';

select *
from cafe_staging
where total_spent='Error' 
or total_spent='unknown' 
or total_spent='N/A';

SET SQL_SAFE_UPDATES = 0;

update cafe_staging
set Item=trim(Item);

alter table cafe_staging
modify column total_spent double;

UPDATE cafe_staging
SET total_spent = NULL
WHERE total_spent IN ('ERROR', 'UNKNOWN', '');

UPDATE cafe_staging
SET transaction_date = NULL
WHERE transaction_date IN ('ERROR', 'UNKNOWN', '');

UPDATE cafe_staging
SET transaction_date = STR_TO_DATE(transaction_date, '%Y-%m-%d')
;

alter table cafe_staging
modify column transaction_date date;

SELECT *
FROM cafe_staging
WHERE quantity * price != total_spent;