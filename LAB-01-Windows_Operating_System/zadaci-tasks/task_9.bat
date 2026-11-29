@echo off
set "pocetna=%cd%"

rem 9. Uneti od korisnika dva foldera (npr. c i k) i dva naziva fajla. Pozicionirati se u zadate foldere i kreirati 
rem tražene fajlove. Ako u datim folderima postoje fajlovi sa zadatim imenima, promeniti im imena a zatim 
rem kreirati prazne fajlove sa traženim imenima. Napraviti kopije kreiranih fajlova u folderima a, b i d. Da li se 
rem i kako nabrojani koraci mogu izvršiti kroz grafički interfejs Windows-a?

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

cd /d "%pocetna%\%prvi_folder%"
if exist "%prvi_fajl%" (
    ren "%prvi_fajl%" "promenjeno1.txt"
)
type nul > "%prvi_fajl%"

cd /d "%pocetna%\%drugi_folder%"
if exist "%drugi_fajl%" (
    ren "%drugi_fajl%" "promenjeno2.txt"
)  
type nul > "%drugi_fajl%"

cd /d "%pocetna%\a"
copy "%pocetna%\%prvi_folder%\%prvi_fajl%" .
copy "%pocetna%\%drugi_folder%\%drugi_fajl%" .
cd /d "%pocetna%\b"
copy "%pocetna%\%prvi_folder%\%prvi_fajl%" .
copy "%pocetna%\%drugi_folder%\%drugi_fajl%" .
cd /d "%pocetna%\d"
copy "%pocetna%\%prvi_folder%\%prvi_fajl%" .
copy "%pocetna%\%drugi_folder%\%drugi_fajl%" .

rem Ovo su koraci koji se mogu izvršiti kroz graficki interfejs Windows-a:
rem 1. Otvoriti File Explorer.
rem 2. U svakom od dva odabrana foldera po potrebi preimenovati postojeci fajl i napraviti novi fajl.
rem 3. Svaki novi fajl kopirati u foldere a, b i d koristeci "Copy" i "Paste".
rem 4. Ponoviti postupak za drugi fajl.
pause
