@echo off
set "pocetna=%cd%"

rem 6. Uneti od korisnika dva foldera (npr. c i k) i dva naziva fajla. Pozicionirati se u zadate foldere i kreirati 
rem tražene fajlove. Ako u datim folderima postoje fajlovi sa zadatim imenima, promeniti im imena a zatim 
rem kreirati prazne fajlove sa traženim imenima. U jedan od njih zapisati sadržaj foldera C na računaru a 
rem drugi listu aktivnih procesa. Da li se i kako nabrojani koraci mogu izvršiti kroz grafički interfejs Windows
rem a? 

rem kreiranje strukture foldera
md a 
cd a
for %%p in (e,f,g) do (md %%p)
cd .. 
md b 
cd b
for %%p in (h,i) do (md %%p)
cd .. 
md c 
cd c
for %%p in (j,k,l) do (md %%p)
cd .. 
md d\m\n

echo "KREIRANJE FAJLOVA"

set /p prvi_folder="Unesi prvi folder: "
set /p drugi_folder="Unesi drugi folder: "
set /p prvi_fajl="Unesi prvi fajl: "
set /p drugi_fajl="Unesi drugi fajl: "

rem PRVI FOLDER
cd /d "%pocetna%\%prvi_folder%"
if exist "%prvi_fajl%" (
    ren "%prvi_fajl%" "promenjeno1.txt"
)
type nul > "%prvi_fajl%"
dir C:\ > "%prvi_fajl%"

rem DRUGI FOLDER
cd /d "%pocetna%\%drugi_folder%"
if exist "%drugi_fajl%" (
    ren "%drugi_fajl%" "promenjeno2.txt"
)
type nul > "%drugi_fajl%"
tasklist > "%drugi_fajl%"

rem Ovo su koraci koji se mogu izvršiti kroz graficki interfejs Windows-a:
rem 1. Otvoriti File Explorer.
rem 2. Navigirati do zeljenog foldera (npr. C).
rem 3. Proveriti da li fajl sa zadatim imenom postoji.
rem 4. Ako fajl postoji, desni klik na njega i odabrati "Rename"
rem    da bi mu se promenilo ime.
rem 5. Desni klik u folderu i odabrati "New" > "Text Document"
rem    da bi se kreirao novi fajl sa zadatim imenom.
rem 6. Ponoviti postupak za drugi folder.
rem 7. Otvoriti disk C u File Explorer-u i pregledati njegov sadrzaj.
rem 8. Otvoriti Task Manager pomocu kombinacije Ctrl + Shift + Esc
rem    i pregledati listu aktivnih procesa.
rem 9. Rezultate je moguce rucno prepisati u odgovarajuce tekstualne fajlove.
rem Napomena: Automatsko upisivanje sadrzaja foldera i liste procesa
rem u tekstualne fajlove jednostavnije je izvrsiti pomocu CMD-a.
pause