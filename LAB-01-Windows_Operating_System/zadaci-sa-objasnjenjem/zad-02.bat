@echo off

rem -- 
rem a) Napraviti fajl a.txt sa svojim imenom, prezimenom i brojem indeksa (koristiti redirekciju)
rem --

set /p ime="Unesite svoje ime: "
set /p prezime="Unesite svoje prezime: "
set /p indeks="Unesite svoj broj indeksa: "
echo %ime% > a.txt
echo %prezime% >> a.txt
echo %indeks% >> a.txt


rem -- 
rem b) Promeniti naziv fajlu na podaci.txt
rem --

ren a.txt podaci.txt

rem -- 
rem c) Napraviti kopiju fajla sa nazivom kopija.txt
rem --

copy podaci.txt kopija.txt

rem -- 
rem d) Prikazati sadrzaj fajla kopija.txt
rem --

echo "Sadrzaj fajla kopija.txt: "
type kopija.txt

rem -- 
rem e) Sakriti fajl podaci.txt a postaviti da fajl kopija.txt bude samo za citanje (read-only)
rem --

attrib +h podaci.txt
attrib +r kopija.txt

rem -- 
rem f) U fajl podaci.txt upisati listu trenutno aktivnih procesa a zatim koristeći komandu za pretragu pronaći proces explorer.exe unutar zapisanog tekstualnog fajla.
rem Prilikom upisa obrisati prethodni sadrzaj fajla.
rem --

tasklist > podaci.txt
findstr /i "explorer.exe" podaci.txt