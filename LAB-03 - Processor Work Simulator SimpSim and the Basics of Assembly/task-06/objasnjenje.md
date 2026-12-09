# Zadatak 6 — Logička operacija XOR, rotacija bitova i praćenje registra instrukcija (SimpSim)

Rešenje i detaljna analiza izvršavanja asemblerskog programa u **SimpSim (Simple Simulator)** arhitekturi, sa fokusom na bitovsku ekskluzivnu disjunkciju (`xor`), kružno pomeranje bitova udesno (`ror`) i praćenje registra instrukcija (`IR`) i programskog brojača (`PC`) korak po korak.

## Izvorni kod programa

```asm
; ucitavanje 48 heksadecimalne vrednosti u registru R1
load R1, 48h
; ucitavanje 11 heksadecimalne vrednosti u registru R2
load R2, 11h
; niz naredbi iz zadatka
xor R3, R1, R2
ror R3, 1
; zavrsetak programa
halt
```

## Detaljan postupak izračunavanja

### 1. Početne vrednosti registara (binarno)

* **`R1` (`48h`):** $4_{16} = 0100_2$, $8_{16} = 1000_2 \implies 0100\,1000_2$ (dekadno $72$)
* **`R2` (`11h`):** $1_{16} = 0001_2$, $1_{16} = 0001_2 \implies 0001\,0001_2$ (dekadno $17$)

### 2. Bitovska operacija ekskluzivno ILI (`xor R3, R1, R2`)

Operacija `XOR` poredi odgovarajuće parove bitova iz registara `R1` i `R2`: kada su bitovi jednaki (paran broj jedinica u paru: `0 ⊕ 0` ili `1 ⊕ 1`), rezultat je **`0`**, a kada se razlikuju (neparan broj jedinica u paru: `1 ⊕ 0` ili `0 ⊕ 1`), rezultat je **`1`**.

```text
  0100 1000   (48h)
⊕ 0001 0001   (11h)
-----------
  0101 1001   (59h)
```

* Heksadecimalni zapis rezultata: $0101_2 = 5_{16}$ i $1001_2 = 9_{16}$, pa se u registar **`R3`** upisuje **`59h`** (dekadno $89$).

### 3. Kružno pomeranje udesno (`ror R3, 1`)

Sadržaj registra `R3` (`59h` $= 0101\,1001_2$) rotira se za **1 mesto udesno** (najniži bit sa desne strane prelazi na najviše mesto sa leve strane):

* Pre rotacije: `0101 100` **`1`**
* Posle rotacije za 1 mesto udesno: **`1`** `010 1100` $= 1010\,1100_2$

Heksadecimalno: $1010_2 = \text{A}_{16}$ i $1100_2 = \text{C}_{16}$, pa konačna vrednost u registru **`R3`** postaje **`ACh`** (dekadno $172$).

## Tok izvršavanja programa korak po korak

* **Korak 1 (`load R1, 48h`):** U registar opšte namene `R1` učitava se heksadecimalna vrednost `48h` (dekadno $72$).
* **Korak 2 (`load R2, 11h`):** U registar opšte namene `R2` učitava se heksadecimalna vrednost `11h` (dekadno $17$).
* **Korak 3 (`xor R3, R1, R2`):** Izvršava se bitovska `XOR` operacija nad registrima `R1` (`48h`) i `R2` (`11h`), a rezultat `59h` ($89$) upisuje se u registar `R3`.
* **Korak 4 (`ror R3, 1`):** Sadržaj registra `R3` (`59h` $= 0101\,1001_2$) kružno se rotira za 1 mesto udesno, čime `R3` dobija konačnu vrednost `ACh` ($1010\,1100_2$, dekadno $172$).
* **Korak 5 (`halt`):** Zaustavlja se rad procesora i završava izvršavanje programa.

## Praćenje registra instrukcija (`IR`) i programskog brojača (`PC`)

| Korak (*Step*) | Adresa | Instrukcija | Sadržaj **IR** | Novi **PC** | Izmenjeni registar / stanje |
| :---: | :---: | :--- | :---: | :---: | :--- |
| **Step 1** | `00h` | `load R1, 48h` | `2148` | `02h` | `R1 = 48h` ($72$) |
| **Step 2** | `02h` | `load R2, 11h` | `2211` | `04h` | `R2 = 11h` ($17$) |
| **Step 3** | `04h` | `xor R3, R1, R2` | `9312` | `06h` | `R3 = 59h` ($89$) |
| **Step 4** | `06h` | `ror R3, 1` | `A301` | `08h` | `R3 = ACh` ($172$) |
| **Step 5** | `08h` | `halt` | `C000` | `0Ah` | Zaustavljanje programa |

## Konačno stanje registara `R1`–`R3`

* **`R1`**: `48h` ($72$) — početni prvi operand
* **`R2`**: `11h` ($17$) — početni drugi operand
* **`R3`**: `ACh` ($172$) — konačan rezultat nakon operacija `xor` i `ror`