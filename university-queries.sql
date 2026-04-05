--1. Prikazati ime, prezime i indeks studenta (u jednoj koloni), kao i naziv predmeta za sve predmete
--koje su student položili u roku Februar, 2018/19.

select s.ime, s.prezime, 
	   concat(s.smer,'-',cast(s.broj as nvarchar),'/',substring(s.godina_upisa,3,2)) as indeks,
	   p.naziv
from student s join zapisnik z on s.id_studenta = z.id_studenta
	 join ispit i on z.id_ispita = i.id_ispita 
	 join predmet p on p.id_predmeta = i.id_predmeta
	 join ispitni_rok as ir on ir.id_roka = i.id_roka
where z.ocena >= 6 and ir.naziv = 'februar' and
	  ir.skolska_god = '2018/19'


--2. Prikazati samo nazive predmeta koje je izabrao student indeksa IS-13/19 i student IS-7/20.

select p.naziv
from predmet p join student_predmet sp on p.id_predmeta = sp.id_predmeta
	 join student s on s.id_studenta = sp.id_studenta
where s.smer = 'is' and s.broj = 13 and s.godina_upisa = '2019'

intersect

select p.naziv
from predmet p join student_predmet sp on p.id_predmeta = sp.id_predmeta
	 join student s on s.id_studenta = sp.id_studenta
where s.smer = 'is' and s.broj = 7 and s.godina_upisa = '2020'


--3. Prikazati indeks studenta i ocene iz predmeta Mikroprocesorski softver, dodati kolonu u kojoj
--?e pisati Položeno ako je ocena 6 ili više, u suprotnom Nije položeno.

select concat(s.smer,'-',cast(s.broj as nvarchar),'/',substring(s.godina_upisa,3,2)) as indeks,
	   z.ocena,
	   case
	   when z.ocena>=6 then 'polozeno'
	   else 'nije polozeno'
	   end as Status
from student s join zapisnik z on s.id_studenta = z.id_studenta
	 join ispit i on i.id_ispita = z.id_ispita
	 join predmet p on p.id_predmeta = i.id_predmeta
where p.naziv = 'Mikroprocesorski softver'


--4. Promeniti zvanje profesora Bojana Miki?a na dr.

update profesor
set zvanje = 'dr'
where ime = 'Bojan' and prezime = 'Miki?'


--Zadatak 5:
--Prikazati ime, prezime, indeks studenta (u jednoj koloni), naziv predmeta i ispitni
--rok u kome je položen za studente NRT smera.

select s.ime, s.prezime, concat(s.smer, '-', CONVERT(nvarchar, s.broj),'/', substring(s.godina_upisa,3,2)) as 'Indeks',
	   p.naziv, ir.naziv
from student s join zapisnik z on s.id_studenta = z.id_studenta
	 join ispit i on z.id_ispita = i.id_ispita
	 join ispitni_rok ir on i.id_roka = ir.id_roka
	 join predmet p on i.id_predmeta = p.id_predmeta 
where s.smer = N'nrt' and z.ocena > 5;


--Zadatak 6:
--Prikazati nazive predmeta koje je položio student indeksa NRT -33/20, a nije položio
--student indeksa NRT - 16 / 20.

select predmet.naziv
from predmet join ispit on predmet.id_predmeta = ispit.id_predmeta
	 join zapisnik on ispit.id_ispita = zapisnik.id_ispita
	 join student on zapisnik.id_studenta = student.id_studenta
where student.smer = N'nrt' and
	  student.broj = 33 and
	  student. godina_upisa = N'2020' and
	  ocena > 5

except

select predmet.naziv
from predmet join ispit on predmet.id_predmeta = ispit.id_predmeta
	 join zapisnik on ispit.id_ispita = zapisnik.id_ispita
	 join student on zapisnik.id_studenta = student.id_studenta
where student.smer = N'nrt' and
	  student.broj = 16 and
	  student. godina_upisa = N'2020' and
	  ocena > 5;


--Zadatak 7:
--U zavisnosti od ocene promeniti bodove u tabeli zapisnik za junski rok školske
--2019/20, tako da se za ocenu 5 upiše 45 bodova, oceanu 6 upiše 55 bodova i tako za
--svaku ocenu po 10 bodova više.

update zapisnik 
set bodovi = case ocena
			 when 5 then 45
			 when 6 then 55
			 when 6 then 65
			 when 8 then 75
			 when 9 then 85
			 when 10 then 95
			 end
where id_ispita in (select id_ispita
					from ispit
					where id_roka = (select id_roka 
									 from ispitni_rok 
									 where naziv = N'Jun' and 
										   skolska_god = N'2019/20'));


--Zadatak 8:

--a) Kreirati pogled View_NRT koji prikazuje identifikacioni broj studenta, ime, prezime i
--indeks u jednoj koloni za studente smera NRT.

create view View_NRT 
as
select id_studenta, ime, prezime, 
	   concat(rtrim(smer), '-', rtrim(convert(nchar, broj)),'/', substring(godina_upisa, 3, 2)) as indeks
from student
where smer = N'nrt';

--b) Koriš?enjem sistemske procedure sp_helptext prikazati definiciju pogleda
--View_NRT.

exec sp_helptext 'View_NRT';

--c) Izmeniti pogled View_NRT tako da mu se doda enkripcija.

alter view View_NRT
with encryption
as
select id_studenta, ime, prezime, 
	   concat(rtrim(smer), '-', rtrim(convert(nchar, broj)),'/', substring(godina_upisa, 3, 2)) as indeks
from student
where smer = N'nrt';


--Zadatak 9:

--a) Kreirati pogled View_Profesori koji prikazuje sve podatke o profesorima.

create view View_Profesori
as
select *
from profesor

--b) Dodati podatke o profesoru Marku Markovi?u, zvanje dr, datum zaposlenja 15.3.2020.
--koriste?i pogled View_Profesori.

insert into View_Profesori
values (1000, N'Marko', N'Markovic', N'dr', '2020-03-15')


--10. Kreirati pogled View_Student_Prosek koji prikazuje indeks, ime, prezime i prosecnu ocenui smer
--svih studenata.

create view View_Student_Prosek
as
select concat(s.smer,'-',cast(s.broj as nvarchar),'/',substring(s.godina_upisa,3,2)) as indeks,
	   s.ime, s.prezime, s.smer, round(avg(ocena),2) as prosecna_ocena
from student s, zapisnik z
where s.id_studenta = z.id_studenta
group by z.id_studenta, s.ime, s.prezime, s.broj, s.smer, s.godina_upisa


--11. Koristeci pogled View_Student_Prosek prikazati prosecne ocene studenata RT smera.

select *
from View_Student_Prosek
where smer = 'rt'


-- Zadatak 12: Dodati enkripciju pogledu View_Student_Prosek.

alter view View_Student_Prosek
with encryption
as
select concat(s.smer,'-',cast(s.broj as nvarchar),'/',substring(s.godina_upisa,3,2)) as indeks,
	   s.ime, s.prezime, s.smer, round(avg(ocena),2) as prosecna_ocena
from student s, zapisnik z
where s.id_studenta = z.id_studenta
group by z.id_studenta, s.ime, s.prezime, s.broj, s.smer, s.godina_upisa


--Zadatak 13: Kreirati funkciju fun_StudentBrojIspita koja za prosle?eni identifikacioni broj
--studenta vra?a broj položenih ispita.

create function fun_StudentBrojIspita(@id int)
returns int
as
begin
	declare @brojPolozenih int
	set @brojPolozenih = (select count(*)
						  from zapisnik 
						  where id_studenta = @id)
	return @brojPolozenih
end


--Zadatak 14:

--a) Proveriti koliko ispita je položio student identifikacionog broja 10 koriste?i funkciju
--fun_StudentBrojIspita.

select dbo.fun_StudentBrojIspita(10)

--b) Prikazati imena i prezimena studenata i broj ispita koje su položili za studente koji su položili
--više od 6 ispita. Koristiti funkciju fun_StudentBrojIspita.

select ime, prezime, dbo.fun_StudentBrojIspita(id_studenta) as broj_polozenih
from student
where dbo.fun_StudentBrojIspita(id_studenta) > 6;


--Zadatak 15: Kreirati funkciju fun_ProfesorPredmet koja u zavisnosti od prosle?enog
--identifikacionog broja profesora prikazuje ime i prezime profesora i nazive predmeta koje
--predaje. Uraditi zadatak koriš?enjem MSTVF.

create function fun_ProfesorPredmet(@idProf int)
returns @Rezultat table
		(ime nchar(30),
		prezime nchar(30),
		naziv nchar(50))
as
begin
	insert into @Rezultat
	select ime, prezime, naziv
	from profesor inner join predmet
		 on profesor.Id_profesora = predmet.id_profesora
	where profesor.id_profesora = @idProf
return
end;


--Zadatak 16: Kreirati funkciju fun_StudentOcena1 koja ?e na osnovu prosle?enog identifikacionog broja
--studenta prikazati nazive predmeta koje je student položio i ocenu koju je dobio. Koristiti
--ITVF.

create function fun_StudentOcena1(@idStud int)
returns table
as
return (select p.naziv, z.ocena
		from zapisnik z join ispit i
			 on z.id_ispita = i.id_ispita
			 join predmet p 
			 on p.id_predmeta = i.id_predmeta
		 where z.id_studenta = @idStud and
			   z.ocena >= 6);
	


--Zadatak 17: Kreirati funkciju fun_StudentOcena2 koja ?e na osnovu prosle?enog identifikacionog broja
--studenta prikazati nazive predmeta koje je student položio i ocenu koju je dobio. Koristiti
--MSTVF.

create function fun_StudentOcena2(@idStud int)
returns @reezultat table(
				  naziv varchar(40),
				  ocena int)
as 
begin
	insert into @reezultat (naziv, ocena)
	select p.naziv, z.ocena
	from zapisnik z join ispit i
		 on z.id_ispita = i.id_ispita
		 join predmet p 
		 on p.id_predmeta = i.id_predmeta
	 where z.id_studenta = @idStud and
		   z.ocena >= 6
return
end


--Zadatak 18: Kreirati uskladištenu proceduru SP_NoviPredmet koja dodaje podatke o novom predmetu, a
--kojoj se prosle?uje naziv predmeta, broj ESPB bodova, status, kao ime i prezime profesora
--koji ga predaje.

alter procedure SP_NoviPredmet(@naziv nvarchar(30), @espb smallint,
@status nvarchar(30), @imeProf nvarchar(30), @prezimeProf nvarchar(30))
as
begin
	declare @idPredmeta int = (select max(id_predmeta) from predmet)
	set @idPredmeta = @idPredmeta + 1

	declare @idProf int
	set @idProf = (select id_profesora
				   from profesor
				   where ime = @imeProf and 
						 prezime = @prezimeProf)

	if @IdProf IS NULL
    begin
        raiserror (N'Profesor %s %s ne postoji.', 11, 1, @ImeProf, @PrezimeProf);
        return;
    end

	if (@Status NOT IN (N'obavezan', N'izborni'))
    begin
        raiserror (N'Status mora biti "obavezan" ili "izborni".', 11, 1);
        return;
    end


	insert into predmet (id_predmeta, naziv, espb, status, id_profesora)
	values (@idPredmeta, @naziv, @espb, @status, @idProf)

end


--Zadatak 19: Dodati podatke o novom predmetu koriste?i proceduru SP_NoviPredmet. Naziv predmeta je
--Vešta?ka inteligencija, 6 ESPB bodova, obavezan i predaje ga Radnila Leki?.

exec dbo.SP_NoviPredmet 'Vešta?ka inteligencija', 6, 'obavezan', 'Radmila', 'Leki?'


--Zadatak 20: Kreirati proceduru SP_StudentiPredmeti2 kojoj se prosle?uje identifikacioni broj studenta. Za
--studenta koji je izabrao manje od tri predmeta potrebno je da se vrati poruka “Nedovoljno
--predmeta izabrano”, u suprotnom “Dovoljno predmeta izabrano”.

create procedure SP_StudentiPredmeti2(@idStudenta int)
as
begin
	if not exists (select 1 from student where id_studenta = @idStudenta)
		begin
			raiserror(N'Ne postoji student sa unetim id brojem.', 11, 1)
			return;
		end

	declare @brojPredmeta int
	select @brojPredmeta = count(*)
	from student_predmet
	where id_studenta = @idStudenta

	if @brojPredmeta < 3
		select 'Nedovoljno predmeta izabrano'
	else
		select 'Dovoljno predmeta izabrano'
end