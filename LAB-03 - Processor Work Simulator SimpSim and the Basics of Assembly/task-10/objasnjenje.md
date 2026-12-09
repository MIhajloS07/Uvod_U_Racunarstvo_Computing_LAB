# Zadatak 10 — Petlje, uslovni skokovi i praćenje registara (SimpSim)

Rešenje i detaljno objašnjenje izvršavanja asemblerskog programa sa petljom u **SimpSim (Simple Simulator)** arhitekturi, sa praćenjem vrednosti registara (`R0`, `R1`, `R2`, `RF`), programskog brojača (`PC`) i registra instrukcija (`IR`) kroz iteracije.

## Izvorni kod programa (prilagođen Simple Simulator-u)

> Napomena: U **Simple Simulator-u** instrukcija `load` očekuje registar i memorijsku adresu/konstantu, dok se za kopiranje iz registra u registar (`RF <- R1`) koristi `move`. Na kraju je dodata labela `KrajProg` sa instrukcijom `halt` radi čistog zaustavljanja programa.

```asm
load R1, 5d
load R2, 1d
load R0, 7d
Labela1: move RF, R1
addi R1, R1, R2
jmpEQ RF=R0, KrajProg
jmp Labela1
KrajProg: halt
```

## Raspored instrukcija u memoriji (2 bajta po instrukciji)

* **`00h` (`21 05`):** `load R1, 05` — učitava dekadno `5d` (`05h`) u registar `R1`.
* **`02h` (`22 01`):** `load R2, 01` — učitava dekadno `1d` (`01h`) u registar `R2`.
* **`04h` (`20 07`):** `load R0, 07` — učitava dekadno `7d` (`07h`) u registar `R0`.
* **`06h` (`40 1F`):** `move RF, R1` (`Labela1`) — kopira trenutni sadržaj registra `R1` u registar `RF`.
* **`08h` (`51 12`):** `addi R1, R1, R2` — sabira `R1 + R2` i rezultat upisuje u `R1`.
* **`0Ah` (`BF 0E`):** `jmpEQ RF=R0, 0E` — ako je `RF == R0`, skače na adresu `0Eh` (`KrajProg`); u suprotnom nastavlja na `0Ch`.
* **`0Ch` (`B0 06`):** `jmp Labela1` (u simulatoru prikazano kao `jmpEQ R0=R0,06`) — skok nazad na adresu `06h` (`Labela1`).
* **`0Eh` (`C0 00`):** `halt` (`KrajProg`) — zaustavlja rad procesora i završava program.

## Kako radi petlja i zašto `R1` na kraju iznosi `08h`

Ključni detalj ovog zadatka je redosled izvršavanja unutar petlje (`Labela1`):

1. Prvo se **`RF`** postavlja na trenutnu vrednost registra **`R1`** (`move RF, R1`).
2. Zatim se **`R1`** uvećava za **`R2`** (`addi R1, R1, R2`).
3. Tek nakon toga **`jmpEQ RF=R0, KrajProg`** proverava da li je **`RF`** jednak **`R0`** (`07h`).

Zbog tog redosleda, u prolazu kada `RF` tek dobije vrednost `07h`, instrukcija `addi R1, R1, R2` već uveća `R1` sa `07h` na `08h` pre nego što uslov `RF == R0` postane tačan i preusmeri izvršavanje na `KrajProg` (`0Eh`).

## Tok izvršavanja (ključni koraci iz simulatora)

| Stanje / Korak | `PC` | `IR` | `R0` | `R1` | `R2` | `RF` | Šta se dešava |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| Posle `00h` (`load R1, 5d`) | `02` | `2105` | `00` | `05` | `00` | `00` | `R1` dobija `05h` ($5$) |
| Posle `02h` (`load R2, 1d`) | `04` | `2201` | `00` | `05` | `01` | `00` | `R2` dobija `01h` ($1$) |
| Posle `04h` (`load R0, 7d`) | `06` | `2007` | `07` | `05` | `01` | `00` | `R0` dobija `07h` ($7$) |
| 1. prolaz — `move` (`06h`) | `08` | `401F` | `07` | `05` | `01` | `05` | `RF` postaje `05h` |
| 1. prolaz — `addi` (`08h`) | `0A` | `5112` | `07` | `06` | `01` | `05` | `R1` postaje `06h` |
| 2. prolaz — `move` (`06h`) | `08` | `401F` | `07` | `06` | `01` | `06` | `RF` postaje `06h` |
| 2. prolaz — `addi` (`08h`) | `0A` | `5112` | `07` | `07` | `01` | `06` | `R1` postaje `07h` |
| Posle `0Ah` (`06h != 07h`) | `0C` | `BF0E` | `07` | `07` | `01` | `06` | Uslov nije ispunjen, prelazi se na `0Ch` |
| Skok nazad na `Labela1` (`0Ch`) | `06` | `B006` | `07` | `07` | `01` | `06` | Skok na adresu `06h` |
| 3. prolaz — `move` (`06h`) | `08` | `401F` | `07` | `07` | `01` | `07` | `RF` postaje `07h` |
| 3. prolaz — `addi` (`08h`) | `0A` | `5112` | `07` | `08` | `01` | `07` | `R1` postaje `08h` |
| Skok na `KrajProg` (`0Ah`) | `0E` | `BF0E` | `07` | `08` | `01` | `07` | `RF == R0` (`07h == 07h`), skok na `0Eh` |
| Posle `halt` (`0Eh`, `Halted`) | `10` | `C000` | `07` | `08` | `01` | `07` | Program je zaustavljen |

## Konačne vrednosti registara

* **`R0`**: `07h` ($7$)
* **`R1`**: `08h` ($8$)
* **`R2`**: `01h` ($1$)
* **`RF`**: `07h` ($7$)