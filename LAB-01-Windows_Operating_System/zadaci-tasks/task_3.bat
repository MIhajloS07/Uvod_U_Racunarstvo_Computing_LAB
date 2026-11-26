@echo off

rem 3. Uneti od korisnika dva foldera (npr. c, i k) i dva naziva fajla. Pozicionirati se u zadate foldere i kreirati 
rem tražene fajlove. Pomeriti kreirane fajlove u folder b i postaviti ih da budu hidden. Preći u folder b. Da li se 
rem kako nabrojani koraci mogu izvršiti kroz grafički interfejs Windows-a? 

set /p folder_jedan="Unesite naziv prvog foldera: "
set /p folder_dva="Unesite naziv drugog foldera: "
set /p file_jedan="Unesite naziv prvog fajla: "
set /p file_dva="Unesite naziv drugog fajla: "

cd /d "%folder_jedan%"
echo. > "%file_jedan%"

cd /d "%folder_dva%"
echo. > "%file_dva%"

move "%folder_jedan%\%file_jedan%" "b\%file_jedan%"
move "%folder_dva%\%file_dva%" "b\%file_dva%"
attrib +h "b\%file_jedan%"
attrib +h "b\%file_dva%"
cd /d "b"

rem Ovo su koraci koji se mogu izvršiti kroz grafički interfejs Windows-a:
rem 1. Otvoriti File Explorer.
rem 2. Navigirati do željenog foldera (npr. c).
rem 3. Desni klik u folderu i odabrati "New" > "Text Document" da se kreira novi fajl.
rem 4. Uneti naziv fajla i otvoriti ga dvostrukim klikom.
rem 5. Ponoviti korake 2-4 za drugi folder (npr. k).
rem 6. Selektovati oba fajla, desni klik i odabrati "Cut".
rem 7. Navigirati do foldera b, desni klik i odabrati "Paste" da se premeste fajlovi.
rem 8. Selektovati oba fajla u folderu b, desni klik i odabrati "Properties", zatim u odeljku "Attributes" označiti "Hidden".
rem 9. Navigirati do foldera b da se vidi da su fajlovi sada skriveni.
rem Napomena: Koraci 6-9 se mogu izvršiti i kroz grafički interfejs Windows-a, ali se ne mogu automatski izvršiti kroz batch fajl.
