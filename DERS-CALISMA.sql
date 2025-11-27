select * from HR.EMPLOYEES

select first_name, last_name from HR.EMPLOYEES

-- Tüm iş pozisyonlarını listeleyen sorgu

select * from hr.jobs

select JOB_TITLE from hr.jobs

-- Belirli bir departmandaki çalışanlar

select * from hr.EMPLOYEES
where department_id = 10

-- Maaşı 5000'den büyük olan çalışanları getiren sorgu

select first_name,last_name,salary
from hr.EMPLOYEES
where salary > 5000

-- Belirli bir tarihten sonra işe başlayanları getiren sorgu

select first_name,last_name,HIRE_DATE
from hr.EMPLOYEES
where HIRE_DATE> '15-JAN-2005'

-- Karşılaştırma Operatörleri

-- EŞİTLİK
select * from hr.EMPLOYEES
where job_id ='IT_PROG'
-- EŞİTSİZLİK
select * from hr.EMPLOYEES
where department_id != 10
-- ARALIK BELİRTME
select * from hr.EMPLOYEES
where salary between 3500 and 4000

-- Liste İçerisinde Arama
select * from hr.EMPLOYEES
where department_id in (10,20,30)

select * from hr.EMPLOYEES
where last_name like '%K%'

select * from hr.EMPLOYEES
where Commission_pct is null

-- Mantıksal Operatörler

-- AND 
select * from hr.EMPLOYEES
where department_id = 90 and salary >5000

-- OR 
select * from hr.EMPLOYEES
where department_id = 10 or department_id = 20

-- NOT
select * from hr.EMPLOYEES
where not department_id = 10

-- Order By

-- Maaşa göre artan sıralama
select first_name, last_name, salary
from hr.EMPLOYEES
Order by salary asc 

-- Maaşa göre azalan sıralama
select first_name, last_name, salary
from hr.EMPLOYEES
Order by salary desc 

-- Çoklu Sıralama
select first_name, last_name, department_id, salary
from hr.EMPLOYEES
Order by department_id asc, salary desc 

-- Benzersiz departman id'lerini getiren sorgu
select distinct department_id from hr.EMPLOYEES

-- Maaşı 8000'den büyük olan çalışanları maaş sırasına göre listeleyen sorgu
select first_name, last_name, salary
from hr.EMPLOYEES
where salary > 8000 Order by salary desc 

-- Soyadı A ile başlayan çalışanları listeleyen sorgu
select * from hr.EMPLOYEES
where last_name like '%A%'

-- IT departmanındaki çalışanları listeleyen sorgu
select * from hr.EMPLOYEES
where JOB_ID like 'IT%'

-- 2006 Yılından itibaren işe başlayanlar
select first_name, last_name, HIRE_DATE
from hr.EMPLOYEES
where extract (year from HIRE_DATE) = 2014

-- Maaşı 500 ile 10000 arasında olan çalışanların listesi
select first_name, last_name, salary
from hr.EMPLOYEES
where salary between 5000 and 10000 Order by salary desc

-- Komisyon almayan çalışanları listesi
select first_name, last_name, Commission_pct
from hr.EMPLOYEES
where Commission_pct is not null order by Commission_pct desc

-- Departman id'si 10 20 30 olanları getiren sorgu
select first_name, last_name, Commission_pct
from hr.EMPLOYEES
where department_id in(10,20,30) order by department_id

-- İsmi A harfi ile bağlayan ve maaşı 7000'den büyük çalışanları listeleyen sorgu
select first_name, last_name, salary
from hr.EMPLOYEES
where first_name like 'A%' and salary > 7000 order by salary desc

-- İş pozisyonu 'CLERK' ile biten veya maaşı 15000'den büyük olan çalışanları listeleyen sorgu
select first_name, last_name,JOB_ID, salary
from hr.EMPLOYEES
where JOB_ID like '%CLERK' or salary > 15000 order by salary desc

-- Telefon numarası olmayan veya telefon nuarası '515' ile başlamayan çalışanları listeleyen sorgu
select first_name, last_name,PHONE_NUMBER
from hr.EMPLOYEES
where PHONE_NUMBER is null or PHONE_NUMBER not like '1.515%' order by PHONE_NUMBER 

-- String Fonksiyonları

-- Büyük/Küçük harf dönüşümü
select upper(first_name), lower(last_name)
from hr.EMPLOYEES

-- İki sütunu birleştirme
select first_name || ' ' || last_name as full_name
from hr.EMPLOYEES

-- Concat Fonksiyonu (Bir üst kısımdakiyle aynı işlev)
select concat(first_name,last_name) as full_name
from hr.EMPLOYEES

-- String Uzunluğu
select first_name, length(first_name) as name_lenght
from hr.EMPLOYEES

-- Alt string
select first_name, substr(first_name,1,3) as short_name
from hr.EMPLOYEES

-- String değiştirme
select first_name, replace(first_name,'e','*') as modified_name
from hr.EMPLOYEES

-- Sayısal Fonksiyonlar

-- Yuvarlama
select salary, round(salary/12,2) as monthly_salary
from hr.EMPLOYEES

-- Yukarı/Aşağı yuvarlama
select salary, ceil(salary/12) as monthly_cell,
floor (salary/12) as monthly_floor
from hr.EMPLOYEES

-- Mutlak değer
select abs(-100) from dual

-- Mod alma
select mod(salary,1000) from hr.EMPLOYEES

-- Üs alma
select power(2,3) from dual

-- Tarih fonksiyonları
select sysdate from dual

-- Tarih farkı (Gün olarak)
select first_name, hire_date, sysdate - hire_date as Days_worked
from hr.EMPLOYEES

-- Tarih ekleme/çıkarma
select first_name, hire_date + 30 from hr.EMPLOYEES

-- Ay ekleme
select first_name, hire_date, add_months(hire_Date,6) from hr.EMPLOYEES

-- Tarih parçalama
select hire_date, 
    extract (year from hire_date)as hire_year,
    extract (month from hire_date)as hire_month,
    extract (day from hire_date)as hire_day
from hr.EMPLOYEES

-- Tarih formatlama
select hire_date, to_char(hire_date,'DD-MON,YYYY') as formated_date from hr.EMPLOYEES

-- Null değerler
select first_name, Commission_pct from hr.EMPLOYEES where Commission_pct is null

-- Null değerleri doldurma
select first_name, 
NVL(Commission_pct,0) as Commission 
from hr.EMPLOYEES

-- Case When
select first_name, salary,
    Case
        when salary < 5000 then 'Düşük'
        when salary between 5000 and 10000 then 'Orta'
        else 'Yüksek'
    end as salary_category 
from hr.EMPLOYEES

-- Departman adlarını kategorize eden sorgu
select first_name, department_id,
    case department_id
        when 10 then 'Accounting'
        when 20 then 'Research'
        when 30 then 'Sales'
        else 'Other'
    end as dept_category
from hr.EMPLOYEES

-- Çalışanların tam adını ve e-posta adreslerini büyük harfle gösterin.
select upper(first_name || ' ' || last_name) as full_name, 
upper(email) as mail
from hr.EMPLOYEES

-- Çalışanların çalışma sürelerini yıl olarak hesaplayın.
select first_name, last_name, hire_date,
round(months_between(sysdate,hire_date)/12,1) as years_worked
from hr.EMPLOYEES

-- Maaş durumu ve komisyon durumu analizi yapan sorguyu yazın.
select first_name, salary, Commission_pct,
case 
    when salary > 10000 then 'Senior'
    when salary > 5000 then 'Mid'
    else 'Junior'
end as level_,
NVL(commission_pct,0) as Commusion
from hr.EMPLOYEES

/* 
from ifadesinden öcne yazılan tablo sol tablo join ile bağlanan tablo sağ tablo
*/
-- Çalışanların hangi departmanda çalıştığını listeleyen sorgu
select e.first_name, e.last_name, d.department_name
from hr.EMPLOYEES e
inner join hr.DEPARTMENTS d
on e.DEPARTMENT_ID = d.DEPARTMENT_ID

-- Departmanı olmayan çalışanları listeleyen sorgu
select e.first_name, e.last_name, d.department_name
from hr.EMPLOYEES e
left join hr.DEPARTMENTS d
on e.department_id = d.department_id

-- Tüm departmanları listelemek için çalışan yoksa boş kalacak şekilde sorgu
select e.first_name, e.last_name, d.department_name
from hr.EMPLOYEES e
right join hr.DEPARTMENTS d
on e.department_id = d.department_id

/*
 Hem boş departmanları hem de departmanı olmayan çalışanları gösteren sorgu 
*/
select e.first_name, e.last_name, d.department_name
from hr.EMPLOYEES e
full outer join hr.departments d
on e.department_id = d.department_id 

-- Tüm kombinasyonları getiren sorgu
select e.first_name, e.last_name, d.department_name
from hr.EMPLOYEES e
cross join hr.departments d

-- Zincirleme tablo birleştiren sorgu
select e.first_name, e.last_name, d.department_name, l.city, c.country_name
from hr.EMPLOYEES e
inner join hr.departments d on e.department_id = d.department_id
inner join hr.locations l on d.location_id = l.location_id
inner join hr.countries c on l.country_id = c.country_id

select e.first_name, e.last_name, d.department_name
from hr.EMPLOYEES e
left join hr.departments d
on e.department_id = d.department_id
where d.department_name = 'IT'

-- Tüm çalışanların isimlerini, maaşlarını ve departman isimlerini listeleyen sorgu
-- Departmanı olmayan çalışanlarda görünsün.
select e.first_name, e.last_name,e.salary, d.department_name
from hr.EMPLOYEES e
left join hr.DEPARTMENTS d
on e.department_id = d.department_id

-- Hangi departmanlarda hiç çalışan yoktur? Bu departmanları listeleyen sorgu
select d.department_name
from hr.DEPARTMENTS d
left join hr.EMPLOYEES e
on d.department_id = e.department_id
where e.employee_id is null

-- Her çalışanın ismini, yöneticisini ve departman ismini gösteren sorgu
select e.first_name as EMPLOYEE_name,
       m.first_name as manager_name,
       d.department_name
from hr.EMPLOYEES e
left join hr.EMPLOYEES m on e.manager_id = m.EMPLOYEE_id
left join hr.departments d on e.department_id = d.department_id

-- İngiltere'de (UNITED KINGDOM) çalışan personellerin isimlerini ve şehirlerini listeleyen sorgu
select e.first_name, e.last_name, l.city
from hr.EMPLOYEES e 
inner join hr.DEPARTMENTS d on e.department_id = d.department_id
inner join hr.locations l on d.location_id = l.location_id
inner join hr.countries c on l.country_id = c.country_id
where c.country_id = 'GB'

-- Maaşı 10000'den fazla olan çalışanların isimlerini, maaşlarını ve iş ünvanlarını(JOB_TYTLE) gösteren sorgu
select e.first_name, e.last_name, e.salary, j.JOB_TITLE
from hr.EMPLOYEES e
inner join hr.jobs j
on e.job_id = j.job_id
where e.salary > 10000

-- SubQuery
-- En yüksek maaşlı çalışanı bulan sorgu
select first_name, last_name, salary
from hr.EMPLOYEES
where salary = (select max(salary) from hr.EMPLOYEES)

-- Ortalama maaşın üstündeki çalışanları bulan sorgu
select first_name, last_name, salary
from hr.EMPLOYEES
where salary > (select AVG(salary) from hr.EMPLOYEES)

-- IT ve Finans departmanında çalışanları listeleyen sorgu
select first_name, last_name, department_id
from hr.EMPLOYEES
where department_id in(
    select department_id
    from hr.departments
    where department_name in ('IT','Finance')
)

-- Her departmanın en düşük maaşlı çalışanlarını getiren sorgu
select first_name, last_name, salary, department_id
from hr.EMPLOYEES
where (salary, department_id) in (select min(salary),department_id from hr.EMPLOYEES group by department_id)

-- Kendi departmanının ortalamasından fazla kazananları listeleyen sorgu
select e1.first_name, e1.last_name, e1.salary, e1.department_id
from hr.EMPLOYEES e1
where e1.salary > (
    select AVG(e2.salary)
    from hr.EMPLOYEES e2
    where e2.department_id = e1.department_id
)

-- Ortalama maaşı genel ortalamanın üstünde olan departmanlar
select department_id, AVG(salary) as dept_avg_salary
from hr.EMPLOYEES
group by department_id
having AVG(salary) > (
    select avg(salary)
    from hr.EMPLOYEES
)

-- En az maaş alan çalışanların bilgilerini listelyen sorgu
select first_name, last_name, salary
from hr.EMPLOYEES
where salary = (
    select min(salary)
    from hr.EMPLOYEES
)

-- IT ve Sales departmanlarındaki çalışan personelleri listeleyen sorgu
select first_name, last_name, department_id
from hr.EMPLOYEES
where department_id in (
    select DEPARTMENT_ID
    from hr.DEPARTMENTS
    where department_name in ('IT','Sales')
)

-- Kendi departmanının ortalama maaşından fazla kazanan çalışanları listeleyen sorgu
select e1.first_name, e1.last_name, e1. salary, e1.department_id
from hr.EMPLOYEES e1
where e1.salary > (
    select AVG(e2.salary)
    from hr.EMPLOYEES e2
    where e2.department_id = e1.department_id
)

-- Her departmanda en düşük maaşlı çalışanları bulan sorgu
select first_name, last_name, salary, department_id
from hr.EMPLOYEES 
where (salary, department_id) in (
    select min(salary), department_id
    from hr.EMPLOYEES
    group by department_id
)
