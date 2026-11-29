@echo off
set "pocetna=%cd%"

rem 11. Uneti od korisnika dva foldera (npr. o i p) i dva naziva fajla. Ako uneti folderi ne postoje, kreirati ih a 
rem zatim u kreiranom folderu p napraviti dva fajla sa zadatim imenima u koje treba upisati proizvoljan 
rem sadržaj. Fajlove postaviti da budu read-only. Da li se i kako nabrojani koraci mogu izvršiti kroz grafički 
rem interfejs Windows-a?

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
set /p prvi_fajl="Unesi prvi fajl: "
set /p drugi_fajl="Unesi drugi fajl: "

if not exist "%pocetna%\%prvi_folder%" (
    mkdir "%pocetna%\%prvi_folder%"
)
if not exist "%pocetna%\%drugi_folder%" (
    mkdir "%pocetna%\%drugi_folder%"
)

rem Kreiranje fajlova u folderu p
cd /d "%pocetna%\%drugi_folder%"
for %%f in ("%prvi_fajl%" "%drugi_fajl%") do (
    echo "proizvoljni-tekst" > "%%f"
)
for %%f in ("%prvi_fajl%" "%drugi_fajl%") do (
    attrib +r "%%f"
)

rem Ovo su koraci koji se mogu izvršiti kroz graficki interfejs Windows-a:
rem 1. Otvoriti File Explorer.
rem 2. Navigirati do lokacije gde se nalaze folderi o i p.
rem 3. Ako folderi ne postoje, desni klik u lokaciji i odabrati "New" > "Folder" da bi se kreirali novi folderi.
rem 4. Otvoriti folder p.
rem 5. Desni klik u folderu p i odabrati "New" > "Text Document" da bi se kreirali novi fajlovi sa zadatim imenima.
rem 6. Uneti proizvoljan sadrzaj u fajlove.
rem 7. Desni klik na svaki fajl i odabrati "Properties" > "Read-only".
pause
