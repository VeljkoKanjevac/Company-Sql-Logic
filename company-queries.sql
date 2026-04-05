--Zadatak 1a. Prikazati sve podatke iz tabele radnik.

select *
from radnik


--Zadatak 1b. Prikazati prva 4 reda iz tabele radnik.

select top 4 *
from radnik


--Zadatak 2. Prikazati 5 zapisa iz tabele radnik, tako sto ce se preskociti
--prikaz prva tri reda. Potrebno je da se uradi sortiranje po imenu u rastucem redosledu.

select *
from radnik
order by ime
offset 3 rows
fetch next 5 rows only;


--Zadatak 3. Prikazati ime, posao, platu i kvalifikaciju zaposlenih cijji je posao 
--savetnik i plata veca od 2000.

select ime, posao, plata, kvalif
from radnik
where posao = N'savetnik' and plata > 2000;


--Zadatak 4. Prikazati ime, posao i kvalifikaciju zaposlenih koji imaju kvalifikaciju
--VSS ili VKV.

select ime, posao, kvalif
from radnik
where kvalif in ('VSS', 'VKV');


--Zadatak 5. Prikazati ime i broj odeljenja zaposlenih koji rade u odeljenju 10 ili 20,
--a kvalifikacija imje VKV.

select ime, id_odeljenja 
from radnik
where id_odeljenja in (10, 20) and
      kvalif = N'VKV';


--Zadatak 6. Prikazati ime, datum zaposlenja, platu, premiju i broj odeljenja za zaposlene
--koji imaju platu izmedju 1000 i 2000 ukljucujuci i te vrednosti.

select ime, dat_zap, plata, premija, id_odeljenja
from radnik
where plata between 1000 and 2000;


--Zadatak 7. Prikazati ime odeljenja cije ime pocinje slovom P.

select ime_od 
from odeljenje
where ime_od like 'p%';


--Zadatak 8. Prikazati ime i posao zaposlenih cije ime ne pocinje slovom P, a plata im je
--razlicita od 2000. Rezultate urediti po plati u opadajucem redosledu.

select ime, posao
from radnik
where ime not like 'p%' 
      and plata != 2000;


--Zadatak 9a. Prikazati ime, kvalifikaciju, platu i premiju zaposlenih koji imaju premiju.

select ime, kvalif, plata, premija
from radnik 
where premija is not null and premija != 0;


--Zadatak 9b. Prikazati ime, kvalifikaciju, platu i premiju zaposlenih koji nemaju premiju.

select ime, kvalif, plata, premija
from radnik
where premija is null or premija = 0;


--Zadatak 10. Prikazati brojeve odeljenja i srednju platu u svakom od njih.

select id_odeljenja, avg(plata) as [Prosecna plata]
from radnik
group by id_odeljenja;


--Zadatak 11. Prikazati za svaki posao ukupnu platu radnika koji ga obavljaju. Rezultate
--urediti po ukupnoj plati u rastucem redosledu.

select posao, sum(plata) as [Ukupna plata]
from radnik
group by posao
order by [Ukupna plata];


--Zadatak 12. Prikazati brojeve odeljenja i srednju platu u svakom od njih, samo za odeljenja
--u kojima je srednja plata manja od 2000. Srednju vrednost plate zaokruziti na dve decimale.
--Sortirati po srednjoj vrednosti plate u opadajucem redosledu.

select id_odeljenja, round(avg(plata),2) as [Prosecna plata]
from radnik
group by id_odeljenja
having avg(plata) < 2000
order by avg(plata) desc;


--Zadatak 13a. Za svako odeljenje prikazati ukupan broj radnika koji primaju premiju. 

select id_odeljenja, count(*) as [Broj radnika]
from radnik
where premija is not null
group by id_odeljenja;


--Zadatak 13b. Za svako odeljenje prikazati ukupan broj radnika koji primaju premiju, 
--samo ako je taj ukupan broj radnika ve?i od 3.

select id_odeljenja, count(*) as [Broj radnika]
from radnik
where premija is not null
group by id_odeljenja
having count(*) > 3;


--Zadatak 14. Za svako odeljenje prikazati broj radnika i ukupna primanja. 
--Ne prikazivati ukupna primanja neraspore?enih radnika. Sortirati po ukupnim primanjima rastu?e.

select id_odeljenja, count(*) as [Broj radnika], 
       sum(plata + isnull(premija, 0)) as [Ukupna primanja]
from radnik
where id_odeljenja is not null
group by id_odeljenja
order by [Ukupna primanja];


--Zadatak 15. Upisati u jednom polju “Zarada radnika (ime) je (plata)”. 

select 'Zarada radnika ' + ime + ' je ' + CONVERT(nchar, plata)
from radnik;


--Zadatak 16. Prikazati ime i posao svih radnika koji rade na Novom Beogradu. 

select ime, posao
from radnik
where id_odeljenja = (select id_odeljenja 
                      from odeljenje
                      where mesto = N'Novi Beograd');


--Zadatak 17. Prikazati ime, posao i kvalifikaciju svih radnika koji imaju istu
--kvalifikaciju kao Mitar. 

select ime, posao, kvalif 
from radnik 
where kvalif = (select kvalif
                from radnik
                where ime = N'Mitar');


--Zadatak 18. Izlistaj ime, posao i platu zaposlenih u odeljenju 10, koji imaju isti posao kao zaposleni u
--odeljenju Plan. 

select ime, posao, plata
from radnik
where id_odeljenja = 10 and posao in (select posao
                                      from radnik
                                      where id_odeljenja = (select id_odeljenja
                                                            from odeljenje
                                                            where ime_od = N'Plan'));


--Zadatak 19:Prikazati ime i primanja svih zaposlenih ?ija su primanja ve?a od prose?nog primanja u
--preduze?u. 

select ime, (plata + isnull(premija, 0)) as [Ukupna primanja]
from radnik
where (plata + isnull(premija, 0)) > (select avg(plata + isnull(premija, 0))
                                      from radnik);


--Zadatak 20: Prikazati ime, datum zaposlenja i primanja zaposlenih koji su angažovani na dva projekta.
--Rezultate urediti po datumu zaposlenja u opadaju?em redosledu.

select ime, dat_zap, (plata + isnull(premija, 0)) as [primanja]
from radnik
where id_radnika in (select id_radnika
                     from ucesce
                     group by id_radnika
                     having count(*) > 2);


--Zadatak 21: Prikazati ime, id odeljenja, prose?nu platu za odeljenje. Koristiti izedenu tabelu

select ime, r.id_odeljenja, [Prosek plate]
from (select id_odeljenja, round(avg(plata),2) as [Prosek plate]
      from radnik
      group by id_odeljenja) as prosek, radnik r
where r.id_odeljenja = prosek.id_odeljenja


--Zadatak 22: Prikazati ime i posao radnika koji rade na više od dva projekta. Koristiti CTE (Common Table
--Expression).

with BrojProjekata as (select id_radnika, count(*) as 'broj'
                       from ucesce 
                       group by id_radnika)
select ime, posao
from radnik r, BrojProjekata bp
where r.Id_radnika = bp.Id_radnika 
      and bp.broj > 2;


--Zadatak 23: Prikazati za svakog radnika ime, posao, kao i broj odeljenja, 
--naziv i mesto odeljenja u kome radi.

select ime, posao, r.id_odeljenja, ime_od, mesto
from radnik r join odeljenje o
	 on r.id_odeljenja = o.id_odeljenja;


--Zadatak 24: Prikazati nazive odeljenja, ime i posao svakog radnika koji u njima rade, 
--ukljucujuci i radnike koji nisu rasporedjeni ni u jednom odeljenju.

--a) Upotrebom desnog spajanja - RIGHT JOIN 

select ime_od, ime, posao
from odeljenje o right join radnik r
	 on o.Id_odeljenja = r.Id_odeljenja;

--b) Upotrebom LEFT JOIN

select ime_od, ime, posao
from radnik r left join odeljenje o
	 on o.Id_odeljenja = r.Id_odeljenja;


--Zadatak 25: Prikazati nazive odeljenja, ime i posao svakog radnika koji u njima rade ukljucujuci i radnike
--koji nisu raspore?eni ni u jednom odeljenju, kao i odeljenja u kojima ne radi ni jedan radnik.

select ime_od, ime, posao
from radnik r full outer join odeljenje o
	 on r.id_odeljenja = o.id_odeljenja;


--Zadatak 26: Prikazati imena projekata na kojima rade i Marko i Mirjana (zajedno).

--a) Samo presek projekata

select ime_proj
from projekat p join ucesce u
	 on p.id_projekta = u.id_projekta
	 join radnik r 
	 on u.Id_radnika = r.Id_radnika
	 and ime = N'Marko'

intersect

select ime_proj
from projekat p join ucesce u
	 on p.id_projekta = u.id_projekta
	 join radnik r 
	 on u.Id_radnika = r.Id_radnika
	 and ime = N'Mirjana'


--b) Projekti na kojima radi Marko, a Mirjana ne radi.

select ime_proj
from projekat p join ucesce u
	 on p.id_projekta = u.id_projekta
	 join radnik r 
	 on u.Id_radnika = r.Id_radnika
	 and ime = N'Marko'

except

select ime_proj
from projekat p join ucesce u
	 on p.id_projekta = u.id_projekta
	 join radnik r 
	 on u.Id_radnika = r.Id_radnika
	 and ime = N'Mirjana'

--c) Prikazati projekte na kojima radi bilo ko od njh dvoje (bez ponavljanja).


select ime_proj
from projekat p join ucesce u
	 on p.id_projekta = u.id_projekta
	 join radnik r 
	 on u.Id_radnika = r.Id_radnika
	 and ime = N'Marko'

union

select ime_proj
from projekat p join ucesce u
	 on p.id_projekta = u.id_projekta
	 join radnik r 
	 on u.Id_radnika = r.Id_radnika
	 and ime = N'Mirjana'


--Zadatak 27: Izlistati zaposlene (id_radnika, ime i prezime u jednoj koloni), projekat (brproj i imeproj), 
--broj sati, broj radnih dana po pomenutom uslovu i funkciju za sve zaposlene koji ucestvuju na projektima. 
--Ako je broj sati veci ili jednak od 1000 radni dan je 10 sati u protivnom je 8 sati.

select r.id_radnika, rtrim(r.ime) + N' ' + rtrim(r.prezime) as 'Zaposleni',
	   p.id_projekta, p.ime_proj, u.br_sati, u.funkcija,
	   case 
			when u.br_sati >= 1000 then br_sati/10
			else br_sati/8
		end as 'Radni dani'
from radnik r join ucesce u on r.id_radnika = u.id_radnika
	 join projekat p on u.id_projekta = p.id_projekta


--Zadatak 28:Izlistati zaposlene koje rade na projektu 100 (idbr, ime i prezime), njihovu platu, premiju,
--naknadu po uslovu broja radnih sati i broj radnih sati. Ako je broj sati ve?i ili jednak 1500 naknada je
--jednaka primanjima u protivnom je jednaka plati.

select r.id_radnika, r.ime, r.prezime, r.plata, r.premija, u.br_sati,
       case when u.br_sati >= 1500 then plata + isnull(premija, 0)
	        else plata
		end as Naknada
from radnik r join ucesce u on r.Id_radnika = u.Id_radnika


--Zadatak 29: Zaposlenima u odeljenju smeštenom na Novom Beogradu povecati platu 30%.

update radnik 
set plata = plata * 1.3
where id_odeljenja = (select id_odeljenja
					  from odeljenje 
					  where mesto = N'Novi Beograd');


--Zadatak 30:Zaposlenima u odeljenju smeštenom na Dorcolu dodeliti premiju u iznosu 40% od plate, a
--platu povecati za 100, ne uzimajuci u obzir direktore i upravnike.

update radnik
set premija = plata * 0.4,
	plata = plata + 100
where posao not in ('direktor', 'upravnik')
      and id_odeljenja = (select id_odeljenja
						  from odeljenje
						  where mesto = 'Dor?ol');


--Zadatak 31: Radnicima cija je kvalifikacija KV povecati platu 10%, VKV 5% a VSS smanjiti platu 5%.

update radnik 
set plata = case kvalif 
			when 'KV' then plata * 1.1
			when 'VKV' then plata * 1.05
			when 'VSS' then plata * 0.95
			end;


--Zadatak 32: Radnicima koji nemaju premiju dodeliti premiju 150. Radnicima cija je premija manja od
--1000 povecati premiju 15% a ostalim radnicima ne menjati premiju.

update radnik 
set premija = case
			  when premija is null then 150
			  when premija between 0 and 1000 then premija * 1.15
			  else premija
			  end;


--Zadatak 33:Dodati podatke o novom odeljenju cije je ime Racunovodstvo, a broj odeljenja 60.

insert into odeljenje
values (60, N'Racunovodstvo', null, null);


--Zadatak 34:

--a)Kreirati praznu tabelu Penzionisani sa svim atributima kao tabela Radnik.

select * into Penzionisani
from radnik
where ime = '';

--b) U vec postojecu tabelu PENZIONISANI, sa svim istim atributima kao i tabela RADNIK, prebaciti sve
--podatke o zaposlenim pre 20.10.1971.

insert into Penzionisani
select *
from radnik
where Dat_zap < '1971-10-20';


--Zadatak 35:

--a) Izbrisati sve podatke iz tabele PENZIONISANI (kreirane i popunjene podacima u prethodnom
--zadatku).

delete from Penzionisani;

--b) Ukloniti tabelu PENZIONISANI iz baze.

truncate table Penzionisani;

--Zadatak 36: Zaposlene ciji je rukovodilac Pavle ukloniti sa svih projekata.

delete from ucesce
where id_radnika in (select id_radnika
					 from  radnik
					 where Rukovodilac = (select id_radnika 
										  from radnik 
										  where ime = N'Pavle'));


--Zadatak 37:

--a) Kreirati pogled View_Penzioneri koji prikazuje imena i prezimena radnika koji imaju više
--od 40 godina staža.

create view View_Penzioneri
as
select ime, prezime
from radnik
where datediff(yy, dat_zap, getdate()) >= 40;

--b) Prikazati imena i prezimena radnika koji imaju više od 40 godina staža.

select * from View_Penzioneri;


--Zadatak 38: Kreirati pogled View_Sefovi_Projekti koji prikazuje imena i prezime šefova odeljenja i
--broj projekata na kojima rade.

create view View_Sefovi_Projekti 
as
select r.ime, r.prezime, count(u.id_projekta) as broj_projekata
from radnik r, ucesce u
where r.Id_radnika = u.Id_radnika and
	  r.id_radnika in (select sef_odeljenja from odeljenje)
group by r.Id_radnika, r.ime, r.prezime


--Zadatak 39:

--a) Kreirati pogled View_Rukovodioci_Sefovi koji prikazuje imena i prezimena rukovodilaca,
--kao imena i prezimena šefova odeljenja (duplo prikazati ako je radnik i rukovodilac i šef).

create view View_Rukovodioci_Sefovi
as

select ime, prezime
from radnik
where id_radnika in (select id_radnika
					 from ucesce 
					 where funkcija = 'šef')

union all

select ime, prezime 
from radnik
where id_radnika in (select sef_odeljenja
					 from odeljenje);

--b) Pomo?u kreirang pogleda View_Rukovodioci_Sefovi prikazati ime i prezime radnika
--i broj koji prikazuje koliko rukovode?ih pozicija (šef, rukovodilac) ima radnik.

	select ime, prezime, count(*) as broj_pozicija
	from View_Rukovodioci_Sefovi
	group by ime, prezime


--Zadatak 40:

--a) Kreirati pogled View_Plata_Naknada koji prikazuje ime,osnovnu platu radnika i
--naknadu za teku?i mesec ako se zna da se voza?ima plata pove?ava 15% a elektricarima 30%. 
--ne prikazivati radnike koji ne dobijaju naknadu.

create view View_Plata_Naknada 
as
select * from	
(
	select ime, plata,
	   case posao
	   when N'Voza?' then plata * 1.15
	   when N'Eleketri?ar' then plata * 1.30
	   else plata
	   end as Naknada
	   from radnik) as TabNaknade
where plata <> Naknada

--b) Izmeniti pogled View_Plata_Naknada tako da se u pogledu prikazuje i identifikacioni
--broj odeljenja.

alter view View_Plata_Naknada
as
select * from	
(
	select ime, plata,
	   case posao
	   when N'Voza?' then plata * 1.15
	   when N'Eleketri?ar' then plata * 1.30
	   else plata
	   end as Naknada, id_odeljenja
	   from radnik) as TabNaknade
where plata <> Naknada

--Zadatak 41:

--a) Kreirati pogled View_UkupnaSredstva koji prikazuje identifikacioni broj odeljenja, ime
--odeljenja i ukupna sredstva za plate i premije u odeljenju u kome je Janko Man?i? šef
--odeljenja.

create view View_UkupnaSredstva 
as
select o.id_odeljenja, o.ime_od, sum(r.plata+isnull(r.premija,0)) as sredstva
from odeljenje o, radnik r
where o.id_odeljenja = r.id_odeljenja 
	  and sef_odeljenja = (select id_radnika 
						   from radnik
						   where ime = N'Janko' and prezime = N'Man?i?')
group by o.Id_odeljenja, o.Ime_od

--b) Izmeniti pogled View_UkupnaSredstva tako da se ukupna sredstva prikazuju na
--dve decimale.

alter view View_UkupnaSredstva
as
select o.id_odeljenja, o.ime_od, round(sum(r.plata+isnull(r.premija,0)), 2) as sredstva
from odeljenje o, radnik r
where o.id_odeljenja = r.id_odeljenja 
	  and sef_odeljenja = (select id_radnika 
						   from radnik
						   where ime = N'Janko' and prezime = N'Man?i?')
group by o.Id_odeljenja, o.Ime_od


--Zadatak 42: Implementirati funkciju fun_PreduzeceMaxPlata koja vra?a najve?u platu u zadatom
--odeljenju.

--a) Prvi na?in

create function fun_PreduzeceMaxPlata (@imeOdeljenja nchar(20))
returns float
as
begin
	return (select max(plata) 
			from radnik
			where id_odeljenja = (select id_odeljenja
								  from odeljenje
								  where ime_od = @imeOdeljenja));
end

--b) Drugi na?in

create function fun_PreduzeceMaxPlata (@imeOdeljenja nchar(20))
returns float
as
begin 
	declare @maxPlata float
	select @maxPlata = max(plata)
	from radnik
	where id_odeljenja = (select id_odeljenja
						  from odeljenje
						  where ime_od = @imeOdeljenja)
return @maxPlata
end

--c) Tre?i na?in

create function fun_PreduzeceMaxPlata (@imeOdeljenja nchar(20))
returns float
as
begin 
	declare @maxPlata float
	set @maxPlata = (select max(plata) 
					 from radnik
					 where id_odeljenja = (select id_odeljenja
										   from odeljenje
										   where ime_od = @imeOdeljenja))
return @maxPlata
end;


--Zadatak 43:

--a) Koriste?i funkciju fun_PreduzeceMaxPlata prikazati najve?u platu u odeljenju Plan.

select dbo.fun_PreduzeceMaxPlata(N'Plan')

--b) Prikazati ime odeljenja u kome radi radnik sa najve?om platom primenom funkcije
--funkciju fun_PreduzeceMaxPlata.

select ime_od
from odeljenje
where dbo.fun_PreduzeceMaxPlata(ime_od) =
	  (select max(plata) from radnik)

--c) Prikazati imena i prezimena radnika koji imaju platu ve?u od maksimalne
--plate u odeljenju Derekcija.

select ime, prezime
from radnik
where plata > dbo.fun_PreduzeceMaxPlata(N'Direkcija')


--Zadatak 44:

--a) Kreirati funkciju fun_Radnik_Staz koja vra?a godine staza radnika ?ije se ime i prezime
--zadaju.

create function fun_Radnik_Staz
(@imeRadnika nchar(20), 
@prezimeRadnika nchar(20))
returns int
as
begin
	declare @godineStaza int
	set @godineStaza = (select datediff(yy,dat_zap,getdate())
						from radnik
						where ime = @imeRadnika		
							  and prezime = @prezimeRadnika)
return @godineStaza
end


--b) Koriste?i funkciju fun_Radnik_Staz prikazati godine staža za radnika Luku Boškovi?a.

select dbo.fun_Radnik_Staz(N'Luka', N'Boškovi?');

--c) Koriste?i funkciju fun_Radnik_Staz prikazati godine staža za radnika Luku Boji?a.

select dbo.fun_Radnik_Staz(N'Luka', N'Boji?');


--Zadatak 45: Modifikovati funkciju fun_Radnik_Staz, tako da za nepostoje?eg radnika prikaže broj
--nula za godine radnog staža, a ne NULL vrednost i uraditi proveru prikaza.

alter function fun_Radnik_Staz
(@imeRadnika nchar(20), 
@prezimeRadnika nchar(20))
returns int
as
begin
	declare @godineStaza int = 0
	set @godineStaza = (select datediff(yy,dat_zap,getdate())
						from radnik
						where ime = @imeRadnika		
							  and prezime = @prezimeRadnika)
return @godineStaza
end


--Zadatak 46:

--a) Kreirati upit koji prikazuje ime, prezime i godine staža svih radnika u preduze?u
--primenom funkcije fun_Radnik_Staz .

select ime, prezime, dbo.fun_Radnik_Staz(ime, prezime) as godine_staza
from radnik


--b) Kreirati upit koji prikazuje ime i prezime i nazive projekata na kojima rade samo za
--radnike koji imaju od 20 do 30 godina staža. Koristiti funkcije fun_Radnik_Staz .

select r.ime, r.prezime, p.ime_proj
from radnik r, ucesce u, projekat p
where r.Id_radnika = u.Id_radnika and
	  u.Id_projekta = p.Id_projekta and
	  dbo.fun_Radnik_Staz(r.ime, r.prezime) between 20 and 30;


--Zadatak 47:

--a) Kreirati funkciju fun_Posao, koja za zadato ime i prezime radnika vra?a posao,
--kvalifikaciju i primanja.

create function fun_Posao
(@ime nchar(20),
@prezime nchar(20))
returns table
as
return
(
	select  posao, kvalif, plata + isnull(premija, 0) as primanja
	from radnik
	where ime = @ime and prezime = @prezime
);

--b) Prikazati posao koji obavlja radnik Petar Vasi? , njegovu kvalifikaciju i primanja koriste?i
--funkciju fun_Posao.

select * 
from dbo.fun_Posao(N'Petar', N'Vasi?');


--Zadatak 48:

--a) Kreirati funkciju fun_OdeljenjeProsek koja vra?a imena odeljenja i prose?na primanja u
--njima samo za odeljenja u kojima su prose?na primanja ve?a od zadatih. Prikaz
--primanja zaokružiti na dve decimale.

create function fun_OdeljenjeProsek(@primanja float)
returns table
as
return
(
	select ime_od, round(avg(plata + isnull(premija, 0)), 2) as prosecna_primanja
	from radnik, odeljenje
	where radnik.Id_odeljenja = odeljenje.Id_odeljenja
	group by odeljenje.id_odeljenja, ime_od
	having avg(plata+isnull(premija,0))  > @primanja
);

--b) Napisati upit koji vra?a imena odeljena i prose?na primanja u njima za odeljenja u kojima su
--prose?na primanja ve?a od 2000 koriste?i funkciju fun_OdeljenjeProsek . Sortirati po imenu
--odeljenja rastu?e.

select *
from dbo.fun_OdeljenjeProsek(2000)
order by Ime_od


--Zadatak 49:

--a) Kreirati funkciju fun_RadnikOdeljenje koja u zavisnosti od prosle?enog mesta odeljenja
--prikazuje ime, prezime i posao radnika kao i ime odlejenja u kome radi.

create function fun_RadnikOdeljenje
(@mestoOd nchar(50))
returns table
as
return
(
	select r.ime, r.prezime, r.posao, o.ime_od
	from radnik r join odeljenje o
		 on r.id_odeljenja = o.Id_odeljenja
	where mesto = @mestoOd
);

--b) Prikazati ime, prezime, posao i naziv odeljenja za radnike koji rade na Dor?olu. Koristiti
--funkciju fun_RadnikOdeljenje.

select *
from dbo.fun_RadnikOdeljenje(N'Dor?ol');

--c) Prikazati ime, prezime, posao i naziv odeljenja za radnike koji rade na Dor?olu, a imaju
--posao analiti?ara. Koristiti funkciju fun_RadnikOdeljenje.

select *
from dbo.fun_RadnikOdeljenje(N'Dor?ol')
where posao = N'analiti?ar';


--Zadatak 50:

--a) Uraditi zadatak koriš?enjem MSTVF.
--Kreirati funkciju fun_RadnikOdeljenje1 koja u zavisnosti od prosle?enog mesta odeljenja
--prikazuje ime, prezime i posao radnika kao i ime odeljenja u kome radi.

create function fun_RadnikOdeljenje1(@mesto nchar(30))
returns @Rezultat table 
		(ime nchar(20),
		prezime nchar(20),
		posao nchar(20),
		ime_od nchar(20))
as
begin
	insert into @Rezultat
	select r.ime, r.prezime, r.posao, o.ime_od
	from radnik r inner join odeljenje o
		 on r.Id_odeljenja = o.Id_odeljenja
	where mesto = @mesto
return
end;


--b)Prikazati ime, prezime, posao i naziv odeljenja za radnike koji rade na Dor?olu.
--Koristiti funkciju fun_RadnikOdeljenje1.

select * 
from dbo.fun_RadnikOdeljenje1(N'Dor?ol');


--Zadatak 51:

--a) Kreirati proceduru SP_PrikazRadnikaNaPpojektima koja prikazuje ime, prezime
--radnika, nazive projekata na kojima rade i broj sati angažovanja na svakom projektu.

create procedure SP_PrikazRadnikaNaProjektima
as
begin
select r.ime, r.prezime, p.ime_proj, u.br_sati
from radnik r inner join ucesce u
	 on r.Id_radnika = u.Id_radnika
	 inner join projekat p
	 on u.Id_projekta = p.Id_projekta
end

--b) Pozvati kreiranu proceduru, bez ulaznih parametara.

exec SP_PrikazRadnikaNaProjektima


--Zadatak 52:

--a) Kreirati uskladištenu proceduru sp_novo_odeljenje posredstvom koje se u tabelu
--odeljenje dodaje novo odeljenje. Proceduri se prosle?uju ime odeljenja, mesto, kao i
--ime i prezime šefa odeljenja.

create procedure sp_novo_odeljenje(
	@imeod nvarchar(30), @mesto nvarchar(30),
	@ime nvarchar(30), @prezime nvarchar(30))
as
begin
	declare @idOdeljenja int
	select @idOdeljenja = max(id_odeljenja) from odeljenje
	set @idOdeljenja = @idOdeljenja	+ 10

	insert into Odeljenje (id_odeljenja, ime_od, mesto, sef_odeljenja)
	values (@idOdeljenja, @imeod, @mesto, (select id_radnika from radnik
										   where ime = @ime and
										   @prezime = prezime))
end;

--b) Posredstvom uskladištene procedure sp_novo_odeljenje u tabelu odeljenje dodati
--novo odeljenje Magacin u Obrenovcu a za šefa odeljenja postaviti Mirjanu Dimi?.

exec  sp_novo_odeljenje N'Magacin', N'Obrenovac', N'Mirjana', N'Dimi?';


--Zadatak 53:

--a) Kreirati uskladištenu proceduru sp_promeni_platu koja menja platu radnika. Zadaje se
--ime, prezime radnika i procenat za koji se plata menja.

create procedure sp_promeni_platu(
	@ime nvarchar(30), @prezime nvarchar(30),
	@procenat float)
as
begin 
	update radnik
	set plata = plata + plata * @procenat / 100
	where ime = @ime and prezime = @prezime
end;

--b) Smanjiti platu Vanji Kondi? za 5%.

exec sp_promeni_platu N'Vanja', N'Kondi?', -5


--Zadatak 54:

--a) Modifikovati uskladištenu proceduru sp_promeni_platu tako da nakon promene plate
--procedura vrati staru i novu vrednost plate.

alter procedure sp_promeni_platu(
	@ime nvarchar(30), @prezime nvarchar(30),
	@procenat float)
as
begin 
	declare @staraPlata real
	declare @novaPlata real

	select @staraPlata = plata from radnik
	where ime = @ime and prezime = @prezime
	
	update radnik
	set plata = plata + plata * @procenat / 100
	where ime = @ime and prezime = @prezime

	select @novaPlata = plata from radnik
	where ime = @ime and prezime = @prezime

	print 'Stara plata = ' +str(@staraPlata) + ' Nova plata = ' + str(@novaPlata)
end;


--b) Posredstvom uskladištene procedure sp_promeni_platu Janku Man?i?u pove?ati platu
--10%

exec sp_promeni_platu N'Janko', N'Man?i?', 10;


--Zadatak 55: 

--Kreirati uskladištenu proceduru sp_otpusti koja iz tabele radnika briše radnika.
--Ukoliko je radnik otpušten (izbrisan) vratiti poruku “Otpušten” u protivnom vratiti “Ne može se
--otpustiti”.

create procedure sp_otpusti 
	@id_radnika int
as
begin
	delete from radnik
	where id_radnika = @id_radnika
	
	if @@ERROR > 0
	select 'NE MOZE SE OTPUSTITI'
	else
	select 'OTPUSTEN'
end;

--Zadatak 56:

--a) Kreirati uskladištenu proceduru sp_Ukloni koja radnika ?iji se identifikacioni broj zadaje
--uklanja sa projekta jedino ako zadati radnik radi samo na jednom projektu. U slucaju
--uspesnog uklanjanja radnika sa projekta vratiti poruku “RADNIK UKLONJEN SA
--PROJEKTA” u protivnom vratiti poruku “RADNIK NIJE UKLONJEN SA PROJEKTA”.

create procedure sp_ukloni
	@id_radnika int
as
begin
	declare @brojProjekata int
	select @brojProjekata = count(*)
		from ucesce
		where id_radnika = @id_radnika

	if @brojProjekata = 1
	begin
		delete from ucesce
		where Id_radnika = @id_radnika
		if @@ERROR = 0
		print 'Radnik uklonjen sa projekta'
	end
	else
		print 'Radnik nije uklonjen sa projekta'
end;

--b) Proceduri sp_Ukloni proslediti identifikacione brojeve radnika (5497 i 5652) da odradi
--uklanjanje sa projekta. Uporediti i proveriti šta procedura vra?a.

exec sp_ukloni 5652


--Zadatak 57;

--a) Kreirati proceduru sp_sredstvaProjekti, kojoj se prosle?uje ime projekta i vrednost za
--kojuje potrebno promeniti sredstva za taj projekat. Ako zadati projekat ne postoji vratiti
--poruku “Projekat ne postoji”, a ako postoji poruku „Promenjeno.“

create procedure sp_sredstvaProjekti(
	@ime_proj nvarchar(30), @vrednost int)
as
begin
	if not exists 
		(select 1 from projekat where ime_proj = @ime_proj)
	return -1

	begin try
		update projekat
		set sredstva = sredstva + @vrednost
		where ime_proj = @ime_proj
		return 0
	end try

	begin catch
		return ERROR_NUMBER();
	end catch

end

--b) Pozvati procedure sp_sredstvaProjekti i proslediti joj da promeni sredstva za 100
--projektu uvoz.

declare @status int
exec @status = sp_sredstvaProjekti N'Uvoz', 1000
if @status = -1
	print 'Greska: Projekat ne postoji'
else if @status = 0
	print 'Promenjeno'
else
	print 'SQL greska, kod: ' + cast (@status as varchar)


--c) Pozvati procedure sp_sredstvaProjekti i proslediti joj da promeni sredstva za 100
--projektu koji ne postoji npr. Kreiranje.

declare @status int
exec @status = sp_sredstvaProjekti N'Kreiranje', 1000
if @status = -1
	print 'Greska: Projekat ne postoji'
else if @status = 0
	print 'Promenjeno'
else
	print 'SQL greska, kod: ' + cast (@status as varchar)


--Zadatak 58:

--a) Kreirati proceduru sp_Promeni_platu sa primenom transakcije koja menja platu
--radnicima za zadato ime odeljenja, za zadati procenat. Ukoliko se plata menja za manje
--od 4 radnika promeniti plate, u suprotnom vratiti na staru vrednost.

create procedure sp_Promeni_platu(
	@imeOd nvarchar(30), @procenat int)
as
begin
	begin tran
		update radnik
		set plata = plata + plata * @procenat / 100
		where id_odeljenja = (select id_odeljenja from odeljenje
							 where ime_od = @imeOd)
		if @@ROWCOUNT < 4
			commit
		else
			rollback
end

--b) Uraditi isti zadatak na drugi na?in, koristiti i try-catch.

create procedure sp_promeni_platu_1(
@imeOd nvarchar (30), @procenat int)
as
begin
	declare @broj int
	begin try
		begin tran
			if not exists (select 1 from odeljenje where ime_od = @imeOd)
				begin
				raiserror('Odeljenje ne postoji', 16, 1);
				rollback transaction;
				return;
				end
			set @broj = (select count(*) from radnik
						where id_odeljenja in (select id_odeljenja
											   from odeljenje 
											   where ime_od = @imeOd))
			print ('Broj radnika je ' + str(@broj))

			update radnik
			set plata =  plata + plata * @procenat / 100
			where id_odeljenja = (select id_odeljenja from odeljenje
								  where ime_od = @imeOd)

			if @broj >= 4
				begin
				rollback
				print ('Nije promenjeno')
			end
			else
				begin 
				commit
				print ('Promenjeno')
			end
	end try
	
	begin catch 
		if @@TRANCOUNT > 0
		rollback transaction
		print ('Greska')
		print ERROR_MESSAGE();
	end catch
end

--c)Proveriti za nepostoje?e odeljenje i za odeljenje koje ima radnike.

exec sp_promeni_platu_1 N'Finansije', 10


--Zadatak 59:

--a) Kreirati proceduru sp_PromeniSefaOdeljenja sa primenom transakcije. Ulazni
--paremetri su ime, prezime radnika i broj odeljenja u kome treba postaviti tog radnika za
--šefa. Ukoliko je zadati radnik vec šef nekog odeljenja obustaviti transakciju i poslati
--poruku “Radnik je vec šef odeljenja” u protvnom vratiti poruku “Radnik postavljen za šefa
--odeljenja”.

create procedure sp_PromeniSefaOdeljenja(
	@ime nvarchar(30), @prezime nvarchar(30),
	@idOd int)
as
begin
	declare @da_ne int
	select @da_ne = count(*) from odeljenje 
		where sef_odeljenja = (select id_radnika from radnik
							   where ime = @ime and prezime = @prezime)
	begin tran
		update odeljenje
		set sef_odeljenja = (select id_radnika from radnik
							 where ime = @ime and prezime = @prezime)
		where id_odeljenja = @idOd

	if @da_ne > 0
		begin
		rollback
		select 'Radnik je vec sef odeljenja'
		end
	else
		begin
		commit
		select 'Radnik postavljen za sefa odeljenja'
		end
end

--b) Postaviti radnika Aleksandra Mari?a za šefa odeljenja 10. (Dva puta pokrenuti izvršenje.)

exec sp_PromeniSefaOdeljenja N'Aleksandar', N'Mari?', 10


--Zadatak 60:

--a) Kreirati uskladištenu proceduru sp_PrebaciSredstva koja svim radnicima smanjuje platu
--za 1% i tako dobijena sredstva dodeljuje kao platu radniku koga treba zaposliti. Ulazni
--parametri u proceduru su Id_radnika, ime, prezime i Id_odeljenja.

create procedure sp_PrebaciSredstva(
	@idRadnika int, @ime varchar(30), 
	@prezime varchar(30), @idOdeljenja int)
	as
	begin
		declare @suma real
		set @suma = (select sum(plata) from radnik)
		set @suma = @suma * 0.01
		begin tran 
			update radnik
			set plata = plata * 0.99
			insert into radnik(id_radnika,ime,prezime,id_odeljenja,plata)
			values(@idRadnika, @ime, @prezime, @idOdeljenja, @suma)
		if @@ERROR > 0
			begin
			rollback
			print ('Neuspesna transakcija')
			end
		else
			begin 
			commit
			print ('Uspesna transakcija')
			end
	end

--b) Uraditi isti zadatak na drugi na?in, koristiti i try-catch.

create procedure sp_PrebaciSredstva1(
	@idRadnika int, @ime varchar(30), 
	@prezime varchar(30), @idOdeljenja int)
	as
	begin
	begin try
		declare @suma real
		set @suma = (select sum(plata) from radnik)
		set @suma = @suma * 0.01

		update radnik
		set plata = plata * 0.99
		insert into radnik(id_radnika,ime,prezime,id_odeljenja,plata)
		values(@idRadnika, @ime, @prezime, @idOdeljenja, @suma)
	end try
	begin catch
		if @@TRANCOUNT > 0
		rollback transaction
		print ('Neuspesna transakcija')
		declare @ErrorMessage nvarchar(4000) = ERROR_MESSAGE();
		declare @ErrorSeverity int = ERROR_SEVERITY();
		declare @ErrorState int = ERROR_STATE();
		raiserror(@ErrorMessage, @ErrorSeverity, @ErrorState);
	end catch
	end


--c) Zaposliti novu radnicu Ana Markovi? u odeljenje 20 i dodeliti joj 1% plate svih radnika, a za
--ostale uraditi smanjenje od 1%. Dodeliti proizvoljan identifikacioni broj. (Pokrenutu isto
--izvršenje dva puta.)

exec sp_PrebaciSredstva 1111, N'Ana', N'Markovi?', 20;
exec sp_PrebaciSredstva1 1111, N'Ana', N'Markovi?', 20;


--Zadatak 61:

--a) Kreirati upit koji kreira novu tabelu OdeljenjeLog sa atributima ime_od, mesto,
--datum_dodavanja i korisnik.

create table OdeljenjeLog
(ime_od nvarchar(30),
mesto nvarchar(30),
datum_dodavanja date,
korisnik nvarchar(30))

--b) Kreirati trigger trig_DodajOdeljenje koji se aktivira svaki put kada se doda novo
--odeljenje u tabelu Odeljenje. Kada se aktivira trigger u tabelu OdeljenjeLog upisati ime,
--mesto dodatog odeljenja, kao i datum dodavanja i korisni?ko ime korisnika koji ga je
--dodao.

create trigger trig_DodajOdeljenje
on odeljenje
after insert
as
begin
insert into OdeljenjeLog(ime_od, mesto, datum_dodavanja, korisnik)
values((select ime_od from inserted),(select mesto from inserted),
		SYSDATETIME(), USER_NAME())
end

--c) U tabelu odeljenje dodati novo odeljenje ?iji je identifikacioni broj 100, smestiti ga na Dor?ol pod
--imenom Kontrola kvaliteta a za šefa odeljenja postaviti Mirjanu Dimi?.

insert into odeljenje(id_odeljenja, mesto, ime_od, sef_odeljenja)
values(101, N'Dor?ol', N'Kontrola kvaliteta',
	   (select id_radnika from radnik
	   where ime = 'Mirjana' and prezime = 'Dimi?'))


--d) Zabraniti aktiviranje trigera trig_DodajOdeljenje.

disable trigger trig_DodajOdeljenje

--e) Dodati novo odeljenje na Voždovac, Ra?unovodstvo i proveriti da li se aktivira okida? i
--dodaje li zapis u tabelu OdeljenjeLog.

insert into odeljenje(id_odeljenja, mesto, ime_od)
values(102, N'Voždovac', N'Ra?unovodstvo')

--f) Dozvoliti aktiviranje trigera trig_DodajOdeljenje.

enable trigger trig_DodajOdeljenje


--Zadatak 62:

--a) Kreirati upit koji kreira tabelu Listing sa atributima ime, prezime, imeprojekta, datum i
--korisnik.

create table Listing(
ime nvarchar(30),
prezime nvarchar(30),
imeprojekta nvarchar(30),
datum date,
korisnik nvarchar(30)
)

--b) Kreirati trigger trig_ObrisiSaProjekta koji se aktivira svaki put kada se iz u?eš?a obriše
--radnik sa nekog projekta i u tabelu Listing upisuje ime, prezime, ime projekta, datum za
--kada je radnik obrisan sa projekta i ime korisnika koji je izvršio brisanje.

create trigger trig_ObrisiSaProjekta
on ucesce
after delete
as
insert into Listing(ime, prezime, imeprojekta, datum, korisnik)
values((select ime from radnik where id_radnika=(select id_radnika from deleted)),
	   (select prezime from radnik where id_radnika=(select id_radnika from deleted)),
	   (select ime_proj from projekat where id_projekta=(select id_projekta from deleted)),
	    SYSDATETIME(), SYSTEM_USER)


--c) Obrisati radnika sa identifikacionim brojem 5696 sa projekta 300.

delete
from ucesce
where id_radnika = 5696 and id_projekta = 300;


--Zadatak 63:

--a) Kreirati triger trig_Radnik_Plata koji se aktivira samo kada se promeni vrednost plate
--nekog od radnika. Triger treba da vrati ime, prezime i platu radnika kojima je plata
--promenjena.

create trigger trig_Radnik_Plata
on radnik
after update
as
if(update(plata))
begin
select ime, prezime, plata
from inserted
end

--b) Kreirati upit koji voza?ima pove?ava premiju 15%. Da li se triger aktivira?

update radnik
set premija = premija * 1.15
where posao = N'voza?'

--c) Kreirati upit koji voza?ima pove?ava platu 15%. Da li se triger aktivira?

update radnik
set plata = plata * 1.15
where posao = N'voza?'


--Zadatak 64:

--a) Promeniti triger trig_Radnik_Plata tako da osim novih vrednosti plata i premija, nakon
--pokretanja prikažu i stare vrednosti plata i premija. Triger se aktivira kod promene plate
--ili premije.

alter trigger trig_Radnik_Plata
on radnik
after update
as
if(update(plata) or update(premija))
begin
select ime, prezime, plata as nova_plata, premija as nova_premija
from inserted
select ime, prezime, plata as stara_plata, premija as stara_premija
from deleted
end

--b) Kreirati upit koji voza?ima pove?ava platu 15%. Kakav je prikaz sada?

update radnik
set plata = plata * 1.15
where posao = N'voza?'


--65. Kreirati uskladištenu procedure SP_ProjekatSredstva sa primenom transakcije koja kao
--ulazni parameter dobija ime projekta. Ako su sredstva za taj projekat ve?a od prose?nih
--sredstava za sve projekte smanjiti sredstva na prose?na, a ako su manja ne raditi promene.

create procedure SP_ProjekatSredstva(@idProjekta int)
as
begin
	declare @prosekSredstva real
	select @prosekSredstva =  avg(sredstva)
	from projekat

	declare @projekatSredstva real
	select @projekatSredstva = sredstva
	from projekat
	where id_projekta = @idProjekta

	begin tran
		update projekat
		set sredstva = @prosekSredstva
	
	if @projekatSredstva > @prosekSredstva
		begin
		commit
		select 'Sredstva za projekat su promenjena'
		end
	else
		begin
		rollback
		select 'Sredstva za projekat nisu promenjena'
		end
end



--66. Kreirati uskladištenu proceduru SP_DodajRadnika sa primenom transakcije koja
--dodaje novog radnika, zadaje se id_radnika, ime, prezime (proizvoljan id_radnika), a
--zatim se taj radnik dodaje na projekat izvoz. Obe aktivnosti treba da se izvrše ili ni
--jedna.

create procedure SP_DodajRadnika(@idRadnika int,
			@ime varchar(30), @prezime varchar(30))
as
begin
	begin try

		declare @idProjekta int
		select @idProjekta = id_projekta
		from projekat
		where ime_proj = N'izvoz'

		begin tran
			if exists (select 1 from radnik where id_radnika = @idRadnika)
				begin
				raiserror (N'Radnik sa ovim id brojem vec postoji', 11, 1);
				return;
				end
			insert into radnik (id_radnika, ime, prezime)
			values (@idRadnika, @ime, @prezime)
			insert into ucesce (id_radnika, id_projekta)
			values (@idRadnika, @idProjekta)
			commit transaction
			print ('Uspesna transakcija')
		end try
		begin catch
			if @@TRANCOUNT > 2
			rollback transaction
			declare @ErrorMessage nvarchar(4000) = ERROR_MESSAGE();
			declare @ErrorSeverity int = ERROR_SEVERITY();
			declare @ErrorState int = ERROR_STATE();
			raiserror(@ErrorMessage, @ErrorSeverity, @ErrorState);
		end catch
end

