@echo off
set "pocetna=%cd%"

rem 3. Uneti od korisnika dva foldera (npr. c, i k) i dva naziva fajla. Pozicionirati se u zadate foldere i kreirati 
rem tražene fajlove. Pomeriti kreirane fajlove u folder b i postaviti ih da budu hidden. Preći u folder b. Da li se 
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

set /p folder_jedan="Unesite naziv prvog foldera: "
set /p folder_dva="Unesite naziv drugog foldera: "
set /p file_jedan="Unesite naziv prvog fajla: "
set /p file_dva="Unesite naziv drugog fajla: "

cd /d "%pocetna%\%folder_jedan%"
type nul > "%file_jedan%"

cd /d "%pocetna%\%folder_dva%"
type nul > "%file_dva%"

move "%pocetna%\%folder_jedan%\%file_jedan%" "%pocetna%\b\%file_jedan%"
move "%pocetna%\%folder_dva%\%file_dva%" "%pocetna%\b\%file_dva%"
attrib +h "%pocetna%\b\%file_jedan%"
attrib +h "%pocetna%\b\%file_dva%"
cd /d "%pocetna%\b"

rem Ovo su koraci koji se mogu izvršiti kroz grafički interfejs Windows-a:
rem 1. Otvoriti File Explorer.
rem 2. Navigirati do željenog foldera (npr. c).
rem 3. Desni klik u folderu i odabrati "New" > "Text Document" da se kreira novi fajl.
rem 4. Uneti naziv fajla i otvoriti ga dvostrukim klikom.
rem 5. Ponoviti korake 2-4 za drugi folder (npr. k).
rem 6. Iz svakog odabranog foldera premestiti odgovarajuci fajl u folder b pomocu "Cut" i "Paste".
rem 7. U folderu b oznaciti oba fajla, otvoriti "Properties" i ukljuciti atribut "Hidden".
rem 8. U folderu b ukljuciti prikaz skrivenih stavki da bi se proverili fajlovi.
rem Napomena: GUI omogucava rucno obavljanje koraka; batch skripta ih izvrsava automatski.
