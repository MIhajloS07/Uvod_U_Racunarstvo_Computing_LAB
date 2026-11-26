@echo off
echo "KREIRANJE FOLDERA / CREATING FOLDER"

rem kreiranje batch skripte koja kreira zadatu strukturu foldera prema LAB vezbi
rem OVO URADITI PRE SVAKOG ZADATKA KOJI SE RADI (PRVO OVU SKRIPTU POKRECETE PA ONDA PISETE ZADATKE/TASKOVE)

pause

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
