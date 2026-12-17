CREATE TABLE kopia_cad AS
SELECT *  FROM company_2025.CLIENT_ADDRESS;

select kopia_client.FULL_NAME, kopia_cad.STREET, length(kopia_cad.street), left(kopia_cad.street, 5) as skrót from kopia_client join kopia_cad on kopia_client.CLIENT_ID=kopia_cad.CLIENT_ID ;
select left(kopia_client.FULL_NAME, 3), kopia_cad.ADDRESS_TYPE from kopia_client join kopia_cad on kopia_client.CLIENT_ID=kopia_cad.CLIENT_ID;
CREATE TABLE kopia_kategor AS
SELECT *  FROM company_2025.CATEGORY ;
select kopia_produkt.PRODUCT_NAME, kopia_kategor.CATEGORY_NAME, left(kopia_produkt.PRODUCT_NAME, 3) from kopia_produkt join kopia_kategor on kopia_produkt.CATEGORY_ID=kopia_kategor.CATEGORY_ID;
select kopia_produkt.PRODUCT_NAME, kopia_produkt.DESCRIPTION, kopia_op.ORDER_ID from kopia_produkt inner join kopia_op on kopia_produkt.PRODUCT_ID=kopia_op.PRODUCT_ID ;



#zad2

select kopia_client.FULL_NAME, kopia_order.ORDER_NUMBER, kopia_order.ORDER_DATE, datediff(now(), kopia_order.ORDER_DATE ) as 'dni od zamówienia' from kopia_client join kopia_order on kopia_client.CLIENT_ID=kopia_order.CLIENT_ID;
CREATE TABLE kopia_ostatus AS
SELECT *  FROM company_2025.ORDER_STATUS ;
select date_add(kopia_order.ORDER_DATE, interval 14 day) as 'termin płatności'  from kopia_order where kopia_order.ORDER_STATUS != 10 and kopia_order.ORDER_STATUS != 7  ;
select kopia_emploi.FIRST_NAME, kopia_emploi.LAST_NAME, kopia_emploi.DATE_OF_EMPLOYMENT, dayname(kopia_emploi.DATE_OF_EMPLOYMENT), kopia_department.DEPARTMENT_NAME from kopia_emploi left join kopia_department on kopia_emploi.DEPARTMENT_ID=kopia_department.DEPARTMENT_ID;
select max(kopia_order.ORDER_DATE) - min(kopia_order.ORDER_DATE) from kopia_order group by kopia_order.CLIENT_ID;

#zad3
select kopia_client.SHORT_NAME, group_concat(kopia_cad.STREET separator ', ') from kopia_client join kopia_cad on kopia_client.CLIENT_ID=kopia_cad.CLIENT_ID group by kopia_client.SHORT_NAME;
