@echo off
set "pocetna=%cd%"

rem 10. Uneti od korisnika spisak od tri foldera (npr. x, y, z ). Kreirati ove foldere u folderima a,  b i d. U svaki 
rem od foldera a, b i d kreirati tekstualne fajlove sa istim imenima koji sadrže listu aktivnih procesa. Da li se i 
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

set /p prvi_folder="Unesi prvi folder: "
set /p drugi_folder="Unesi drugi folder: "
set /p treci_folder="Unesi treci folder: "

cd /d "%pocetna%\a"
if not exist "%prvi_folder%" (
    mkdir "%prvi_folder%"
)
cd /d "%pocetna%\b"
if not exist "%drugi_folder%" (
    mkdir "%drugi_folder%"
)
cd /d "%pocetna%\d"
if not exist "%treci_folder%" (
    mkdir "%treci_folder%"
)

cd /d "%pocetna%\a\%prvi_folder%"
tasklist > "procesi.txt"

cd /d "%pocetna%\b\%drugi_folder%"
tasklist > "procesi.txt"

cd /d "%pocetna%\d\%treci_folder%"
tasklist > "procesi.txt"

rem Ovo su koraci koji se mogu izvršiti kroz graficki interfejs Windows-a:
rem 1. Otvoriti File Explorer.
rem 2. Navigirati do foldera a.
rem 3. Desni klik u folderu i odabrati "New" > "Folder" da bi se kreirao novi folder sa zadatim imenom.
rem 4. Ponoviti postupak za folder b i d.
rem 5. U Task Manager-u otvoriti spisak aktivnih procesa i rucno ga prepisati u odgovarajuce fajlove.
rem Napomena: Task Manager prikazuje procese, ali ne upisuje automatski njihov spisak u ove fajlove.
pause
