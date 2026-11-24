@echo off
set "pocetna=%cd%"

goto :tekst_zadatka
1. Pozicionirati se na vrh stabla. Uneti od korisnika folder u koji treba preći (npr. d) i naziv fajla. Ako u 
izabranom folderu postoji fajl sa zadatim imenom, promeniti ime postojećem fajlu na nesto.txt a u 
traženi fajl zapisati trenutni datum i vreme, u zasebnim linijama. Vratiti se na početnu lokaciju. Da li se i 
kako nabrojani koraci mogu izvršiti kroz grafički interfejs Windows-a?    
:tekst_zadatka

rem 1. Pozicioniranje na vrh stabla (koren trenutnog diska)
cd \

rem 2. Unos foldera i fajla od strane korisnika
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

