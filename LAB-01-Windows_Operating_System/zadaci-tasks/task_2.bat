@echo off
set "pocetna=%cd%"

rem 2. Uneti od korisnika folder u koji treba preći (npr. d) i naziv fajla. U traženi fajl zapisati sadržaj tekućeg 
rem foldera. Iskopirati zatim fajl iz ovog foldera u folder k. Postaviti da fajl bude read-only u folderu k. Preći u 
rem folder k a zatim pokrenuti notepad.exe sa otvorenim tekstualnim fajlom. Da li se i kako nabrojani koraci 
rem mogu izvršiti kroz grafički interfejs Windows-a?    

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

set /p folder_name="Unesite naziv foldera: "
set /p file_name="Unesite naziv fajla: "

cd /d "%folder_name%"
dir > "%file_name%"

copy "%file_name%" "%pocetna%\c\k\%file_name%"
attrib +r "%pocetna%\c\k\%file_name%"

cd /d "%pocetna%\c\k\"
start notepad.exe "%file_name%"

rem Ovo su koraci koji se mogu izvršiti kroz grafički interfejs Windows-a:
rem 1. Otvoriti File Explorer.
rem 2. Navigirati do željenog foldera (npr. d).
rem 3. Desni klik u folderu i odabrati "New" > "Text Document" da se kreira novi fajl.
rem 4. Uneti naziv fajla i otvoriti ga dvostrukim klikom.
rem 5. Kopirati sadržaj trenutnog foldera u fajl (može se koristiti komanda "dir" u Command Prompt-u i kopirati rezultat).
rem 6. Kopirati fajl u folder k (može se koristiti drag-and-drop ili desni klik > "Copy" i zatim "Paste" u folder k).
rem 7. Desni klik na fajl u folderu k, odabrati "Properties" , i u odeljku "Attributes" označiti "Read-only".

