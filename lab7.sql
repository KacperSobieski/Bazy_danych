select * from kopia_client 
left join kopia_order on kopia_client.CLIENT_ID = kopia_order.CLIENT_ID
where ORDER_ID is null;

select * from kopia_client 
where not exists(
select kopia_order.ORDER_ID
from kopia_order
where kopia_client.CLIENT_ID=kopia_order.CLIENT_ID
);
CREATE TABLE kopia_inv AS
SELECT *  FROM company_2025.INVENTORY;
CREATE TABLE kopia_uni AS
SELECT *  FROM company_2025.UNIT_OF_MEASUREMENT;

select kopia_uni.UNIT_NAME from kopia_uni 
where not exists(
select kopia_inv.UNIT_ID from kopia_inv where kopia_inv.UNIT_ID=kopia_uni.UNIT_ID
);

select distinct kopia_uni.UNIT_NAME from kopia_inv right join kopia_uni on kopia_inv.UNIT_ID=kopia_uni.UNIT_ID where kopia_inv.UNIT_ID is null;

CREATE TABLE kopia_op AS
SELECT *  FROM company_2025.ORDER_POSITION;
CREATE TABLE kopia_produkt AS
SELECT *  FROM company_2025.PRODUCT;

select avg(kopia_op.SELL_PRICE - kopia_produkt.PURCHASE_PRICE) as bilans, kopia_produkt.PRODUCT_NAME from kopia_produkt join kopia_op on kopia_produkt.PRODUCT_ID=kopia_op.PRODUCT_ID ;

select kopia_produkt.PRODUCT_NAME, avg(kopia_op.SELL_PRICE - kopia_produkt.PURCHASE_PRICE) as bilans from kopia_produkt join kopia_op on kopia_produkt.PRODUCT_ID=kopia_op.PRODUCT_ID group by kopia_produkt.PRODUCT_ID, kopia_produkt.PRODUCT_NAME;
select * from kopia_produkt;

select distinct kopia_department.DEPARTMENT_NAME from kopia_department join kopia_emploi on kopia_department.DEPARTMENT_ID=kopia_emploi.DEPARTMENT_ID
join kopia_order on kopia_emploi.JOB_POSITION_ID=kopia_order.EMPLOYEE_ID;


