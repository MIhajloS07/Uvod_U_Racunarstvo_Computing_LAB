# Zadatak 11 — Indirektno adresiranje, petlja i praćenje registara (SimpSim)

Rešenje i detaljno objašnjenje izvršavanja asemblerskog programa sa indirektnim adresiranjem i dekrementirajućom petljom u **SimpSim (Simple Simulator)** arhitekturi, uz praćenje vrednosti registara (`R0`, `R1`, `R2`, `RF`), programskog brojača (`PC`) i registra instrukcija (`IR`).

## Izvorni kod programa

```
load R1, 8d
load R2, -1d
load R0, 5d
Labela1: load RF, [R1]
addi R1, R1, R2
jmpEQ RF=R0, KrajProg
jmp Labela1
KrajProg: halt

```

## Raspored instrukcija u memoriji (2 bajta po instrukciji)

* **`00h` (`21 08`):** `load R1, 08` — učitava dekadno `8d` (`08h`) u registar `R1`.

* **`02h` (`22 FF`):** `load R2, FF` — učitava dekadno `-1d` (`FFh` u dvojnom komplementu) u registar `R2`.

* **`04h` (`20 05`):** `load R0, 05` — učitava dekadno `5d` (`05h`) u registar `R0`.

* **`06h` (`D0 F1`):** `load RF, [R1]` (`Labela1`) — indirektno čita bajt iz glavne memorije sa adrese koja se nalazi u registru `R1` i upisuje ga u `RF`.

* **`08h` (`51 12`):** `addi R1, R1, R2` — sabira `R1 + R2` (odnosno smanjuje `R1` za `1` po modulu `256`, pri čemu nosilac otpada).

* **`0Ah` (`BF 0E`):** `jmpEQ RF=R0, 0E` — ako je `RF == R0`, skače na `0Eh` (`KrajProg`); inače prelazi na `0Ch`.

* **`0Ch` (`B0 06`):** `jmp Labela1` (u simulatoru prikazano kao `jmpEQ R0=R0,06`) — skok nazad na adresu `06h` (`Labela1`).

* **`0Eh` (`C0 00`):** `halt` (`KrajProg`) — zaustavlja rad procesora.

## Kako radi petlja i koliko puta se izvršava `addi`

Instrukcija `load RF, [R1]` ne prenosi sadržaj registra `R1` u `RF`, već koristi vrednost iz `R1` kao memorijsku adresu i odatle čita bajt. Kako se `R1` smanjuje redom sa `08h` na `07h`, `06h` i `05h`, učitavaju se bajtovi iz tog dela memorije (`51h`, `F1h`, `D0h`, i na adresi `05h` vrednost `05h`).

Tek kada `R1` dođe na `05h` i `load RF, [R1]` učita vrednost `05h` u `RF`, uslov `RF == R0` (`05h == 05h`) na adresi `0Ah` postaje tačan i program skače na `KrajProg` (`0Eh`).

Naredba **`addi R1, R1, R2`** izvršava se ukupno **4 puta**:

1. **1. izvršenje:** `R1` prelazi sa `08h` na `07h`.

2. **2. izvršenje:** `R1` prelazi sa `07h` na `06h`.

3. **3. izvršenje:** `R1` prelazi sa `06h` na `05h`.

4. **4. izvršenje:** `R1` prelazi sa `05h` na `04h`.

## Tok izvršavanja (ključni koraci)

| Korak | `PC` | `IR` | `R0` | `R1` | `R2` | `RF` | Šta se dešava | 
| ----- | ----- | ----- | ----- | ----- | ----- | ----- | ----- | 
| Posle `00h` (`load R1, 8d`) | `02` | `2108` | `00` | `08` | `00` | `00` | `R1` dobija `08h` | 
| Posle `02h` (`load R2, -1d`) | `04` | `22FF` | `00` | `08` | `FF` | `00` | `R2` dobija `FFh` ($-1$) | 
| Posle `04h` (`load R0, 5d`) | `06` | `2005` | `05` | `08` | `FF` | `00` | `R0` dobija `05h` | 
| 1. prolaz — `06h` (`load RF,[R1]`) | `08` | `D0F1` | `05` | `08` | `FF` | `51` | Učitan `mem[08h] = 51h` | 
| 1. prolaz — `08h` (`addi`) | `0A` | `5112` | `05` | `07` | `FF` | `51` | 1. izvršenje `addi`: `R1 = 07h` | 
| 2. prolaz — `06h` (`load RF,[R1]`) | `08` | `D0F1` | `05` | `07` | `FF` | `F1` | Učitan `mem[07h] = F1h` | 
| 2. prolaz — `08h` (`addi`) | `0A` | `5112` | `05` | `06` | `FF` | `F1` | 2. izvršenje `addi`: `R1 = 06h` | 
| 3. prolaz — `06h` (`load RF,[R1]`) | `08` | `D0F1` | `05` | `06` | `FF` | `D0` | Učitan `mem[06h] = D0h` | 
| 3. prolaz — `08h` (`addi`) | `0A` | `5112` | `05` | `05` | `FF` | `D0` | 3. izvršenje `addi`: `R1 = 05h` | 
| 4. prolaz — `06h` (`load RF,[R1]`) | `08` | `D0F1` | `05` | `05` | `FF` | `05` | Učitan `mem[05h] = 05h` | 
| 4. prolaz — `08h` (`addi`) | `0A` | `5112` | `05` | `04` | `FF` | `05` | 4. izvršenje `addi`: `R1 = 04h` | 
| Skok na `KrajProg` (`0Ah`) | `0E` | `BF0E` | `05` | `04` | `FF` | `05` | `RF == R0` (`05h == 05h`), skok na `0Eh` (`halt`) | 

## Konačne vrednosti registara i broj izvršenja `addi`

* **`R0`**: `05h` ($5$)

* **`R1`**: `04h` ($4$)

* **`R2`**: `FFh` ($-1$)

* **`RF`**: `05h` ($5$)

* **Broj izvršenja `addi`**: **4 puta**