#Zad 1

create table infs_sobieskik.kopia_emploi as select * from company_2025.EMPLOYEE;
create table infs_sobieskik.kopia_client as select * from company_2025.CLIENT;
create table infs_sobieskik.kopia_order as select * from company_2025.ORDER;

select * from kopia_order;
select * from kopia_order where ORDER_STATUS = 5;

select order_id, order_status, CLIENT_ID from kopia_order where CLIENT_ID in (1, 3, 5);

#Zad 2

select * from kopia_emploi where FIRST_NAME = 'Agnieszka' and pensja=3900;
select * from kopia_emploi where pensja between 5000 and 7000;
select * from kopia_client where IS_COMPANY=1 and SHORT_NAME like '%eco%' ;

#Zad3

select * from kopia_order where MONTH(ORDER_DATE) = 06 or month(order_date) = 07 ;
select * from kopia_client where TAX_IDENTIFIER is not null order by short_name;
select * from kopia_emploi order by DATE_OF_EMPLOYMENT asc limit 5;

#Zad 4

select distinct FIRST_NAME from kopia_emploi;
select concat(first_name, ' - ',LAST_NAME) as imie_Nazwiso from kopia_emploi where LAST_NAME like 'Ko%' ;
select last_name, pensja from kopia_emploi where year(DATE_OF_EMPLOYMENT) between 2010 and 2014;

#zad 5
select pensja, 0.75*pensja as pensja_netto, 0.25*pensja as kwota_podatku from kopia_emploi;
select * from kopia_client where TAX_IDENTIFIER is null;
select short_name from kopia_client where FULL_NAME like 'K%' or FULL_NAME like '%ski' order by SHORT_NAME desc;
