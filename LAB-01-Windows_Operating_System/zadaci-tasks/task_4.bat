@echo off
set "pocetna=%cd%"

rem 4. Uneti od korisnika folder u koji treba preći (npr. d) i naziv fajla. Ako u izabranom folderu postoji fajl 
rem sa zadatim imenom, promeniti ime postojećem fajlu u nesto.txt a u traženi fajl zapisati sadržaj tekućeg 
rem foldera. Iskopirati zatim fajl iz ovog foldera u folder k. Postaviti da fajl bude read-only u folderu k. Preći u 
rem folder k. Da li se i kako nabrojani koraci mogu izvršiti kroz grafički interfejs Windows-a? 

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

set /p folder="Unesi naziv foldera: "
set /p fajl="Unesi naziv fajla: "

cd /d "%folder%" 
if exist "%fajl%" (
    ren "%fajl%" "nesto.txt"
)

dir > "%fajl%"

copy "%fajl%" "%pocetna%\c\k\%fajl%"
attrib +r "%pocetna%\c\k\%fajl%"

cd /d "%pocetna%\c\k"  

rem Ovo su koraci koji se mogu izvršiti kroz grafički interfejs Windows-a:
rem 1. Otvoriti File Explorer.
rem 2. Navigirati do željenog foldera (npr. d).
rem 3. Proveriti da li fajl sa zadatim imenom postoji. 
rem 4. Ako fajl postoji, desni klik na njega i odabrati "Rename" da se promeni ime fajla na nesto.txt.
rem 5. Desni klik u folderu i odabrati "New" > "Text Document" da se kreira novi fajl sa zadatim imenom.
rem 6. Listu foldera prikazati komandom "dir" u Command Prompt-u i rucno je prepisati u fajl.
rem 7. Kopirati fajl u folder k (može se koristiti drag-and-drop ili desni klik > "Copy" i zatim "Paste" u folder k).
rem 8. Desni klik na fajl u folderu k, odabrati "Properties" , i u odeljku "Attributes" označiti "Read-only".
rem Napomena: Ovi koraci mogu se obaviti rucno kroz GUI; batch skripta ih izvrsava automatski.