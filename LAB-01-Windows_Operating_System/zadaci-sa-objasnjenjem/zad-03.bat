rem --
rem 3. Šta će biti rezultat izvršavanja batch fajla čiji je sadržaj dat u nastavku.
rem --

echo *** Batch primer ***
pause
mkdir fy sy ty
chdir fy
@echo off
mkdir morning evening
cd ..\ty
mkdir batch1 batch2
cd ..


rem U početku se ispisuje poruka „Batch primer“, nakon čega sledi pauza 
rem u izvršavanju programa dok se ne pritisne taster Enter. Zatim se kreiraju
rem tri direktorijuma: `fy`,  `sy` i `ty`. Prelazi se u direktorijum `fy`, 
rem isključuje se prikaz izvršenih komandi u terminalu i kreiraju se poddirektorijumi `morning`
rem i `evening`. Nakon toga se prelazi u direktorijum `ty`, gde se kreiraju
rem poddirektorijumi `batch1` i `batch2`. Na kraju se izvršavanjem komande `cd ..`
rem vraćamo u roditeljski direktorijum, odnosno početni direktorijum iz kojeg je 
rem batch fajl pokrenut.