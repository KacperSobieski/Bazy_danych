#zad1
select avg(pensja) as 'średnia pensja' from kopia_emploi;
select JOB_POSITION_ID, count(JOB_POSITION_ID) as 'liczba pracowników', avg(pensja) as 'średnie wynagrodzenie'  from kopia_emploi group by JOB_POSITION_ID;
select DEPARTMENT_ID, avg(year(curdate()) - year(birth_date)) as wiek  from kopia_emploi group by DEPARTMENT_ID;

#zad2
select DEPARTMENT_ID, sum(pensja) from kopia_emploi group by DEPARTMENT_ID;
select JOB_POSITION_ID, avg(pensja) as średnia_pensja from kopia_emploi group by JOB_POSITION_ID having avg(pensja)>3000 and count(JOB_POSITION_ID) >=3;
select DEPARTMENT_ID, count(distinct pensja) as unikalna_pensja from kopia_emploi group by DEPARTMENT_ID having count(DEPARTMENT_ID)>4 order by unikalna_pensja;

#zad3
create table infs_sobieskik.kopia_department as select * from company_2025.DEPARTMENT;
create table infs_sobieskik.kopia_job as select * from company_2025.JOB_POSITION;

select kopia_department.DEPARTMENT_NAME as nazwa_departamentu, count(kopia_emploi.first_name) as liczba_pracowników 
from kopia_department 
join kopia_emploi on kopia_emploi.DEPARTMENT_ID = kopia_department.DEPARTMENT_ID
group by kopia_department.DEPARTMENT_NAME;

select kopia_department.DEPARTMENT_NAME as nazwa_departamentu, kopia_emploi.FIRST_NAME, kopia_emploi.LAST_NAME
from kopia_department 
join kopia_emploi on kopia_emploi.DEPARTMENT_ID = kopia_department.DEPARTMENT_ID order by nazwa_departamentu;

#zad4
select kopia_emploi.last_name, kopia_job.POSITION_NAME from kopia_emploi natural join kopia_job where year(kopia_emploi.birth_date) between 1990 and 2000 ;
select kopia_emploi.FIRST_NAME, kopia_emploi.LAST_NAME from kopia_emploi natural join kopia_job where kopia_job.POSITION_NAME='Magazynier' order by year(kopia_emploi.birth_date ) asc limit 5;



