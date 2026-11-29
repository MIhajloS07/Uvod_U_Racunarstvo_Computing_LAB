@echo off
set "pocetna=%cd%"

rem 1. Pozicionirati se na vrh stabla. Uneti od korisnika folder u koji treba preći (npr. d) i naziv fajla. Ako u 
rem izabranom folderu postoji fajl sa zadatim imenom, promeniti ime postojećem fajlu na nesto.txt a u 
rem traženi fajl zapisati trenutni datum i vreme, u zasebnim linijama. Vratiti se na početnu lokaciju. Da li se i 
rem kako nabrojani koraci mogu izvršiti kroz grafički interfejs Windows-a?    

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

rem 2. Unos foldera i fajla od strane korisnika
cd /d "%pocetna%"
set /p folder_name="Unesite naziv foldera: "
set /p file_name="Unesite naziv fajla: "

cd /d "%folder_name%"

if exist "%file_name%" (
    ren "%file_name%" "nesto.txt"
)

echo %date% > "%file_name%"
echo %time% >> "%file_name%"

rem 3. Povratak na pocetnu lokaciju
cd /d "%pocetna%"

rem Ovo su koraci koji se mogu izvršiti kroz grafički interfejs Windows-a:
rem 1. Otvoriti File Explorer.
rem 2. Navigirati do željenog foldera (npr. d).
rem 3. Proveriti da li fajl sa zadatim imenom postoji. 
rem 4. Ako fajl postoji, desni klik na njega i odabrati "Rename" da se promeni ime fajla na nesto.txt.
rem 5. Desni klik u folderu i odabrati "New" > "Text Document" da se kreira novi fajl sa zadatim imenom.
rem 6. Otvoriti novi fajl dvostrukim klikom i uneti trenutni datum i vreme u zasebnim linijama.

