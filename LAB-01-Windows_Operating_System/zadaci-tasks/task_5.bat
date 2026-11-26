@echo off

rem 5. Uneti od korisnika dva foldera (npr. c i k) i dva naziva fajla. Pozicionirati se u zadate foldere i kreirati 
rem tražene fajlove. Ako u datim folderima postoje fajlovi sa zadatim imenima, promeniti im imena a zatim 
rem kreirati prazne fajlove sa traženim imenima. Pomeriti kreirane fajlove u folder b i postaviti ih da budu 
rem hidden. Preći u folder a. Da li se i kako nabrojani koraci mogu izvršiti kroz grafički interfejs Windows-a? 

set /p prvi_folder="Unesi prvi folder: "
set /p drugi_folder="Unesi drugi folder: "
set /p prvi_fajl="Unesi prvi fajl: "
set /p drugi_fajl="Unesi drugi fajl: "

cd /d "..\%prvi_folder%"
if exist "%prvi_fajl%" (
	ren "%prvi_fajl%" "promenjeno1.txt"
)
type nul > "%prvi_fajl%"
move "%prvi_fajl%" "..\b\%prvi_fajl%"
attrib +h "..\b\%prvi_fajl%"

cd ..
cd /d "%drugi_folder%"
if exist "%drugi_fajl%" (
	ren "%drugi_fajl%" "promenjeno2.txt"
)
type nul > "%drugi_fajl%"
move "%drugi_fajl%" "..\b\%drugi_fajl%"
attrib +h "..\b\%drugi_fajl%"

cd ..
cd /d "a"

rem Ovo su koraci koji se mogu izvršiti kroz grafički interfejs Windows-a:
rem 1. Otvoriti File Explorer.
rem 2. Navigirati do željenog foldera (npr. c).
rem 3. Proveriti da li fajl sa zadatim imenom postoji. Ako
rem 4. Ako fajl postoji, desni klik na njega i odabrati "Rename" da se promeni ime fajla na promenjeno1.txt.
rem 5. Desni klik u folderu i odabrati "New" > "Text Document" da se kreira novi fajl sa zadatim imenom.
rem 6. Ponoviti korake 2-5 za drugi folder (npr. k).
rem 7. Selektovati oba fajla, desni klik i odabrati "Cut".
rem 8. Navigirati do foldera b, desni klik i odabrati "Paste" da se premeste fajlovi.
rem 9. Selektovati oba fajla u folderu b, desni klik i odabrati "Properties", zatim u odeljku "Attributes" označiti "Hidden".
rem 10. Navigirati do foldera a da se vidi da su fajlovi sada skriveni.
rem Napomena: Koraci 7-10 se mogu izvršiti i kroz grafički interfejs Windows-a, ali se ne mogu automatski izvršiti kroz batch fajl.