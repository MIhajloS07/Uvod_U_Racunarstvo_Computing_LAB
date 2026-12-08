# Zadatak 3 — Rotiranje sadržaja registra ulevo

## Opis zadatka
Dodeliti vrednost `8` registru `R1`, a potom izvršiti rotiranje sadržaja registra `R1` za jedno mesto ulevo. Prikazati sadržaj registra `R1` i registra instrukcije (`IR`), kao i rezultate pri promeni vrednosti registra `R1`.

## Asemblerski kod (`zadatak_03.asm`)
```asm
; dodela vrednosti 8 registru R1
load R1, 08
; rotacija ulevo za 1 bit (ekvivalentno rotaciji udesno za 7 bita)
ror R1, 7
; izlaz programa
halt
```

## Napomena o rotaciji ulevo u SimpSim arhitekturi
SimpSim (Brookshear) arhitektura poseduje isključivo instrukciju za **kružnu rotaciju udesno** (`ror`, opkod `A`), dok posebna instrukcija za rotaciju ulevo ne postoji.

Pošto svaki registar ima tačno **1 bajt (8 bita)** i rotacija je kružna (bit koji izađe sa jedne strane odmah ulazi na drugu stranu), pomeranje za $k$ mesta ulevo ekvivalentno je pomeranju za $(8 - k)$ mesta udesno:
* **1 mesto ulevo** $\rightarrow$ `ror R1, 7` ($8 - 1 = 7$ mesta udesno)
* **2 mesta ulevo** $\rightarrow$ `ror R1, 6` ($8 - 2 = 6$ mesta udesno)
* **3 mesta ulevo** $\rightarrow$ `ror R1, 5` ($8 - 3 = 5$ mesta udesno)

## Rezultati nakon izvršenja
* **Registar `R1`:** `10` heksadekadno (`0001 0000` binarno, `16` dekadno) — početna vrednost `08` (`0000 1000` binarno) pomerena je kružno za 7 mesta udesno, odnosno za 1 mesto ulevo.
* **Registar instrukcije (`IR`):** `C000` (mašinski kod poslednje izvršene instrukcije `halt`), dok `PC` pokazuje na adresu `06`.
* **Glavna memorija (`RAM`):** Adrese `00–05` sadrže mašinski kod `21 08 A1 07 C0 00`.

### Primeri promene vrednosti registra `R1` (rotacija za 1 mesto ulevo / `ror R1, 7`)
* `R1 = 80` (`1000 0000` binarno) $\rightarrow$ `01` (`0000 0001` binarno — najznačajniji bit prelazi na najnižu poziciju)
* `R1 = 01` (`0000 0001` binarno) $\rightarrow$ `02` (`0000 0010` binarno)
* `R1 = 00` (`0000 0000` binarno) $\rightarrow$ `00`
* `R1 = FF` (`1111 1111` binarno) $\rightarrow$ `FF`