SELECT * from WOMEN_CLOTHING_SALES
SELECT count(*) from WOMEN_CLOTHING_SALES

select order_id, sku, count(*) from WOMEN_CLOTHING_SALES group by order_id, sku having count(*)>1;

delete from WOMEN_CLOTHING_SALES where rowid not in(select min(rowid) from WOMEN_CLOTHING_SALES group by order_id, sku);


select * from WOMEN_CLOTHING_SALES where order_id is null or sku is null or unit_price is null or quantity is null;

update WOMEN_CLOTHING_SALES set prod_size = "unknown" where prod_size is null;

