@echo off
set "pocetna=%cd%"

rem 5. Uneti od korisnika dva foldera (npr. c i k) i dva naziva fajla. Pozicionirati se u zadate foldere i kreirati 
rem tražene fajlove. Ako u datim folderima postoje fajlovi sa zadatim imenima, promeniti im imena a zatim 
rem kreirati prazne fajlove sa traženim imenima. Pomeriti kreirane fajlove u folder b i postaviti ih da budu 
rem hidden. Preći u folder a. Da li se i kako nabrojani koraci mogu izvršiti kroz grafički interfejs Windows-a? 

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
move "%prvi_fajl%" "%pocetna%\b\%prvi_fajl%"
attrib +h "%pocetna%\b\%prvi_fajl%"

cd ..
cd /d "%pocetna%\%drugi_folder%"
if exist "%drugi_fajl%" (
	ren "%drugi_fajl%" "promenjeno2.txt"
)
type nul > "%drugi_fajl%"
move "%drugi_fajl%" "%pocetna%\b\%drugi_fajl%"
attrib +h "%pocetna%\b\%drugi_fajl%"

cd ..
cd /d "%pocetna%\a"

rem Ovo su koraci koji se mogu izvršiti kroz grafički interfejs Windows-a:
rem 1. Otvoriti File Explorer.
rem 2. Navigirati do željenog foldera (npr. c).
rem 3. Proveriti da li fajl sa zadatim imenom postoji. 
rem 4. Ako fajl postoji, desni klik na njega i odabrati "Rename" da se promeni ime fajla na promenjeno1.txt.
rem 5. Desni klik u folderu i odabrati "New" > "Text Document" da se kreira novi fajl sa zadatim imenom.
rem 6. Ponoviti korake 2-5 za drugi folder (npr. k).
rem 7. Iz svakog foldera premestiti odgovarajuci fajl u folder b pomocu "Cut" i "Paste".
rem 8. U folderu b oznaciti oba fajla, otvoriti "Properties" i ukljuciti atribut "Hidden".
rem 9. U folderu b ukljuciti prikaz skrivenih stavki da bi se proverili fajlovi.
rem Napomena: Ovi koraci mogu se obaviti rucno kroz GUI; batch skripta ih izvrsava automatski.