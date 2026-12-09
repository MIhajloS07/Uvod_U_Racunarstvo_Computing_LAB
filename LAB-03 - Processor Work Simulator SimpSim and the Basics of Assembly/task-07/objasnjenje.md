# Zadatak 7 — Logička operacija OR, rotacija bitova i praćenje registra instrukcija (SimpSim)

Rešenje i detaljna analiza izvršavanja asemblerskog programa u **SimpSim (Simple Simulator)** arhitekturi, sa fokusom na bitovsku logičku disjunkciju (`or`), kružno pomeranje bitova udesno (`ror`) i praćenje registra instrukcija (`IR`) i programskog brojača (`PC`) korak po korak.

## Izvorni kod programa

```asm
; ucitavanje heksadekadne vrednosti 48 u registar R1
load R1, 48h
; ucitavanje heksadekadne vrednosti 77 u registar R2
load R2, 77h
; instrukcije iz zadatka
or R1, R1, R2
ror R1, 2
; zavrsetak programa
halt
```

## Detaljan postupak izračunavanja

### 1. Početne vrednosti registara (binarno)

* **`R1` (`48h`):** $4_{16} = 0100_2$, $8_{16} = 1000_2 \implies 0100\,1000_2$ (dekadno $72$)
* **`R2` (`77h`):** $7_{16} = 0111_2$, $7_{16} = 0111_2 \implies 0111\,0111_2$ (dekadno $119$)

### 2. Bitovska logička operacija ILI (`or R1, R1, R2`)

Operacija `OR` poredi odgovarajuće parove bitova iz registara `R1` i `R2`: rezultat je **`1`** kad god je barem jedan od bitova jednak `1`, a **`0`** samo kada su oba bita `0`.

```text
  0100 1000   (48h)
∨ 0111 0111   (77h)
-----------
  0111 1111   (7Fh)
```

* Heksadecimalni zapis rezultata: $0111_2 = 7_{16}$ i $1111_2 = \text{F}_{16}$, pa se u registar **`R1`** upisuje **`7Fh`** (dekadno $127$).

### 3. Kružno pomeranje udesno (`ror R1, 2`)

Sadržaj registra `R1` (`7Fh` $= 0111\,1111_2$) rotira se za **2 mesta udesno** (dva najniža bita sa desne strane prelaze na dve najviše pozicije sa leve strane):

* Pre rotacije: `0111 11` **`11`**
* Posle rotacije za 2 mesta udesno: **`11`** `01 1111` $= 1101\,1111_2$

Heksadecimalno: $1101_2 = \text{D}_{16}$ i $1111_2 = \text{F}_{16}$, pa konačna vrednost u registru **`R1`** postaje **`DFh`** (dekadno $223$).

## Tok izvršavanja programa korak po korak

* **Korak 1 (`load R1, 48h`):** U registar opšte namene `R1` učitava se heksadecimalna vrednost `48h` (dekadno $72$).
* **Korak 2 (`load R2, 77h`):** U registar opšte namene `R2` učitava se heksadecimalna vrednost `77h` (dekadno $119$).
* **Korak 3 (`or R1, R1, R2`):** Izvršava se bitovska `OR` operacija nad registrima `R1` (`48h`) i `R2` (`77h`), a rezultat `7Fh` ($127$) upisuje se nazad u registar `R1`.
* **Korak 4 (`ror R1, 2`):** Sadržaj registra `R1` (`7Fh` $= 0111\,1111_2$) kružno se rotira za 2 mesta udesno, čime `R1` dobija konačnu vrednost `DFh` ($1101\,1111_2$, dekadno $223$).
* **Korak 5 (`halt`):** Zaustavlja se rad procesora i završava izvršavanje programa.

## Praćenje registra instrukcija (`IR`) i programskog brojača (`PC`)

| Korak (*Step*) | Adresa | Instrukcija | Sadržaj **IR** | Novi **PC** | Izmenjeni registar / stanje |
| :---: | :---: | :--- | :---: | :---: | :--- |
| **Step 1** | `00h` | `load R1, 48h` | `2148` | `02h` | `R1 = 48h` ($72$) |
| **Step 2** | `02h` | `load R2, 77h` | `2277` | `04h` | `R2 = 77h` ($119$) |
| **Step 3** | `04h` | `or R1, R1, R2` | `7112` | `06h` | `R1 = 7Fh` ($127$) |
| **Step 4** | `06h` | `ror R1, 2` | `A102` | `08h` | `R1 = DFh` ($223$) |
| **Step 5** | `08h` | `halt` | `C000` | `0Ah` | Zaustavljanje programa |

## Konačno stanje registara `R1`–`R2`

* **`R1`**: `DFh` ($223$) — konačan rezultat nakon operacija `or` i `ror`
* **`R2`**: `77h` ($119$) — drugi operand učitan na početku programa