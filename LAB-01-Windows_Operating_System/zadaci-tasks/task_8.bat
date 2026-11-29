@echo off
set "pocetna=%cd%"

rem 8. Uneti od korisnika dva foldera (npr. c i k) i dva naziva fajla. Pozicionirati se u zadate foldere i kreirati 
rem tražene fajlove. Ako u datim folderima postoje fajlovi sa zadatim imenima, promeniti im imena a zatim 
rem kreirati prazne fajlove sa traženim imenima. U prvi fajl zapisati listu sakrivenih fajlova iz foldera C: a u 
rem drugi trenutno vreme i datum. Da li se i kako nabrojani koraci mogu izvršiti kroz grafički interfejs 
rem Windows-a?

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
dir C:\ /a:h > "%prvi_fajl%"

cd /d "%pocetna%\%drugi_folder%"
if exist "%drugi_fajl%" (
    ren "%drugi_fajl%" "promenjeno2.txt"
)
type nul > "%drugi_fajl%"
echo %date% %time% > "%drugi_fajl%"

rem Ovo su koraci koji se mogu izvršiti kroz graficki interfejs Windows-a:
rem 1. Otvoriti File Explorer.
rem 2. U prvom odabranom folderu proveriti da li fajl postoji, preimenovati ga po potrebi i napraviti novi tekstualni fajl.
rem 3. U File Explorer-u ukljuciti prikaz skrivenih stavki i rucno prepisati nazive skrivenih stavki sa diska C: u prvi fajl.
rem 4. Ponoviti korak 2 u drugom odabranom folderu.
rem 5. Pogledati datum i vreme na racunaru i rucno ih upisati u drugi fajl.
rem Napomena: Rucno prepisivanje je potrebno za sadrzaj; komanda "dir C:\ /a:h" to moze automatski uraditi u CMD-u.
pause