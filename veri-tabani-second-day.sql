-- select kolon1, kolon2, kolon3,... from tablo_adi;

select ad , soyad, telefon_numarasi,id  from students;


-- tüm kolonlarıyla birlikte ilk 5 kayıt listelensin.
select * from students limit 5;

select * from teachers;

insert into teachers(ad, soyad, email, salary, count_lesson, branch) values 
('Buse','Qubit','qubitbuse@gmail.com',255000,3,'Full Stack Development'),
('Uzay','Qubit','qubituzay@gmail.com',25000,1,'Mobile Development'),
('Sanal','Qubit','qubitsanal@gmail.com',15000,2,'Ui Ux Development'),
('Evren','Qubit','qubitevren@gmail.com',35000,2,'Mobile Development'),
('Enes','Zeytin','eneszeytin@gmail.com',60000,2,'Platform Engineering'),
('Furkan','Yurt','furkanyurt@gmail.com',55000,3,'Industrial Engineering'),
('Sevcan','Arığ','sevcanaıg@gmail.com',65000,4,'Backend Development'),
('Begüm','Geçer','begumgecer@gmail.com',75000,3,'Frontend Development'),
('Gizem','Bayındır','gizembayindir@gmail.com',250000,3,'Ai Development'),
('Özlem','Sağır','özlemsagir@gmail.com',350000,3,'Frontend Development'),
('Zehra','Özdemir','zehraozdemier@gmail.com',125000.75,3,'Data Scientist'),
('Yasin','Yıldırım (Docker)', 'yasinyildirim@gmail.com',69547,3,'Devops'),
('Elif Melike','Özçay','melikeozcay@gmail.com',50000,1,'Ai Development'),
('Ahmet Eren','Selvi','ahmeteren@gmail.com',95000,2,'QA Test Engineer');

select ad as "Ad",
soyad as "SOYADI" ,
email as "Email",
salary as "Maaş",
count_lesson as "Ders sayisi",
branch as "Branş",
created_at as "Oluşturulma Tarihi"
from teachers;


--Filtreleme işlemleri 
-- select kolonlar from tablo_adı where kolon_adi koşul

-- Karşılaştırma operatörleri : 
-- > ,< , <= ,>=,  = , != , 

-- öğretmenler tablosu içerisinde Maaşı 80000 den fazla olan tüm öğretmenler.
select * from teachers where salary > 80000;

-- öğretmenler tablosu içerisinde Branşı Mobile Development olan öğretmenler.
select * from teachers where branch = 'Mobile Development';

-- öğretmenler tablosu içerisinde Branşı Ui Ux dışındaki tüm öğretmenlerin listesi.

select * from teachers where branch != 'Ui Ux Development';

select * from teachers where branch <> 'Ui Ux Development';

-- öğretmenler tablosu içerisinde 2 den fazla ders veren öğretmenlerin  şu formatta çıktısını veriniz
-- Tam Adı , Ders Sayısı , Maaş 

select 
concat(ad,' ',soyad) as "Tam Adı",
count_lesson as "Ders Sayısı",
salary as "Maaş"
from teachers where count_lesson > 2;

-- IN , ILIKE , LIKE komutları 

-- öğretmenler tablosu içerisinde branşları Mobile Development ,Frontend Development, Backend Development 
-- olan öğretmenleri listleyiniz.

select * from teachers  where branch in ('Mobile Development','Frontend Development','Backend Development');

-- a ile başlıyorsa 'a%'
-- b ile bitiyorsa '%b'
-- c herhangi bir yerinde var ise '%c%'

-- like Büyük küçük harf duyarlıdır
-- ilike üyük küçük harf duyasrızdır.

-- öğretmenler tablosu içerisinde branş alanları development ile biten tüm öğretmenleri listeleyiniz.

select * from teachers where branch ilike '%development';

--öğretmenler tablosu içerisinde email alanları qubit ile başlayan tüm öğretmenleri listeleyiniz.
select * from teachers where email like 'qubit%';

-- öğretmenler tablosu içerisinde soyisim alanında metnin herhangi bir yerinde öz kelimesi geçen tüm öğretmenleri listeleyiniz.

select * from teachers where soyad ilike '%a%';



select concat(ad,' ',soyad) as "Tam ad" ,
salary,
branch
from teachers where concat(ad,' ',soyad) ilike '%öz%'

select * from teachers where ad ilike  '%öz%' or soyad ilike  '%öz%';

-- between komutu 
-- öğretmenler tablosu içerisinde MAAŞ aralığı 35000 ile 85000 arasında ki tüm öğretmenler.

select * from teachers where salary between 35000 and 85000;



--öğretmenler tablosu içerisinde MAAŞ aralığı 35000 ile 185000 arasında ki öğretmenler ve Branşı Mobile Development
-- olan öğretmenler.

select * from  teachers where (salary between 35000 and 185000) and (branch = 'Mobile Development');

select * from  teachers where (salary between 35000 and 185000) or (branch = 'Mobile Development');


-- Mantıksal Operatörler.   
-- and or not

-- öğretmenler tablosu içerisinde emaili içersinde herhangi bir yerinde 'en' geçen veya (1. Koşul)
-- maaş aralığı 55000 ile 100000 arasında olan ve ders sayısı 2 den fazla olan öğretmenler listelenmelidir. (2. Koşul) 


select * from teachers where (email like '%en%') or (salary between 55000 and 100000 and count_lesson >2 )




-- branşı spss olmayan öğretmenleri listeleyiniz.
select * from teachers where NOT branch = 'SPSS';


select * from students ;

-- telefon numarası olmayan öğrencilerin listesi.
select * from students where telefon_numarasi is null;

-- telefon numarası olan öğrenciler.
select * from students where  telefon_numarasi is not null;


create table lessons(

id serial primary key,
name varchar(100) unique not null

);


insert into lessons(name) values('Fizik'),
('Kimya'),('Biyoloji'),('Matematik'),('Web Programlama'),('Mobil Programlama'),('Selammm'),('Merhaba');

select * from lessons;

-- Silme işlemi 
-- Delete from tablo_adı koşul. (Tablo içerisinde ki tüm verileri siler eğer filtre yoksa)
delete from lessons;
-- bir tabloyu tamamen kaldırma scripti
drop table lessons;

-- Tablo içerisini tamamen boşaltır
truncate lessons;


-- Dersler tablosundan Merhaba Dersini siliniz.
delete from lessons where name = 'Merhaba';



select * from lessons;
select * from students;


-- Öğrenciler tablosu içerisinde Ömer Faruk Adlı kullanıcıyı siliniz.

delete from students where ad = 'Ömer Faruk';


delete from students where id = 13;

-- güncelleme işlemler 
-- update tablo_adı set kolon1 = değer1, kolon2 = değer2 koşul


update students set ad = 'Ömer', soyad = 'Doğan';
truncate students;

insert into students(ad,soyad) values('Ömer','Doğan');
insert into students(ad, soyad, telefon_numarasi) values
('Elif Melike','Özçay','05378834177'),
('Dila Yeliz','Yıldırım',null),
('Ömer Faruk','Polat',null),
('Selim','Doğan',null),
('Sevcan','Arığ',null);

select * from students;
update students  set ad= 'SELİM' , telefon_numarasi = '05412586523' 
where id = 25;


-- Alter table 
-- Tablonun yapısını güncelleme 
-- alter table tablo_Adı yapılacak işlem 

select * from lessons;

-- Kolon ekleme
-- dersler tablosu içerisine aktiflik kolonu olsun , max Öğrenci sayılarını da tutan bilgiler içersin.

alter table lessons
add column aktif boolean default true, 
add column max_student_count int;


-- Kolon silme işlemleri
-- öğrenciler tablosunda telefon_numarasi kolonunu silmeniz gereklidir.
alter table students 
drop column telefon_numarasi


select * from teachers;

-- Kolon ismi güncelleme
-- öğretmenler tablosunda salary kolon ismini maas ile değiştirin.
alter table teachers 
rename column salary to maas

-- Kolon tipi güncelleme
-- count_lesson kolonunun tipi float olsun
alter table teachers 
alter column count_lesson type float


-- kısıt kaldırma 
alter table lessons
drop constraint lessons_name_key


create table clubs(
id serial primary key,
name varchar(100) not null ,
description TEXT 
);


-- Kulüpler tablosunda name alanı unique olmalıdır fakat tablo dizayn edilirken göz ardı edilmiştir.
alter table clubs
add constraint uniq_name_check unique(name)








