# University Database - SQL Logic & Queries

## 📌 O Projektu
Ovaj repozitorijum sadrži set SQL upita kreiranih u svrhu **pripreme ispita iz predmeta Baze Podataka** na fakultetu. Fokus projekta je na rešavanju realnih scenarija u akademskom okruženju, kao što su evidencija studenata, polaganje ispita, praćenje ocena i administracija profesora.

## 🚀 Tehnologije
* **SQL Server (T-SQL)** - primarni jezik korišćen za pisanje upita.
* **Relaciona baza podataka** sa više povezanih tabela (`student`, `predmet`, `zapisnik`, `ispitni_rok`, `profesor`).

## 📊 Pokriveni SQL koncepti
Kroz ovaj projekt su implementirani sledeći koncepti:
- **Kompleksni JOIN-ovi:** Povezivanje više tabela (studenti, ispiti, predmeti, rokovi).
- **Agregacije i filtriranje:** Filtriranje po uslovima (ocena > 5, specifične školske godine).
- **Set Operatori:** Korišćenje `INTERSECT` i `EXCEPT` za upoređivanje rezultata između različitih grupa studenata.
- **Uslovna logika:** Primena `CASE` operatora za vizuelni prikaz statusa položenog ispita.
- **DML Operacije:** Ažuriranje podataka u bazi (`UPDATE`).
- **String Manipulacija:** Formatiranje indeksa studenata pomoću `CONCAT`, `CAST` i `SUBSTRING` funkcija.

## 📝 Primeri zadataka u repozitorijumu
Neki od rešenih problema uključuju:
1. Prikaz studenata koji su položili ispite u određenom roku (npr. Februar 2018/19).
2. Pronalaženje zajedničkih predmeta koje su odabrali studenti sa različitih smerova/godina (`INTERSECT`).
3. Kreiranje logike za status "Položeno/Nije položeno" na osnovu ocene.
4. Pronalaženje razlike (skupovna razlika) položenih predmeta između dva studenta (`EXCEPT`).

## 🛠️ Kako koristiti
1. Prvo pokrenite `university-schema.sql` (ako je dostupan) da biste kreirali strukturu baze.
2. Pokrenite `university-queries.sql` da biste testirali logiku upita nad podacima.
