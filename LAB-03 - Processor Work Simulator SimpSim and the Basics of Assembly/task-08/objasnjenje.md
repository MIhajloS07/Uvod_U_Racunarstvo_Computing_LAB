# Zadatak 8 — Logička operacija AND, rotacija bitova i praćenje registra instrukcija (SimpSim)

Rešenje i detaljna analiza izvršavanja asemblerskog programa u **SimpSim (Simple Simulator)** arhitekturi, sa fokusom na bitovsku logičku konjunkciju (`and`), kružno pomeranje bitova udesno (`ror`) i praćenje registra instrukcija (`IR`) i programskog brojača (`PC`) korak po korak.

## Izvorni kod programa

```asm
; ucitavanje broja 4F heksadekadno u registar R1
load R1, 4Fh
; ucitavanje broja 15 heksadekadno u registar R2
load R2, 15h
; instrukcije iz zadatka
and R3, R1, R2
ror R3, 3
; zavrsetak programa
halt
```

## Detaljan postupak izračunavanja

### 1. Početne vrednosti registara (binarno)

* **`R1` (`4Fh`):** $4_{16} = 0100_2$, $\text{F}_{16} = 1111_2 \implies 0100\,1111_2$ (dekadno $79$)
* **`R2` (`15h`):** $1_{16} = 0001_2$, $5_{16} = 0101_2 \implies 0001\,0101_2$ (dekadno $21$)

### 2. Bitovska logička operacija I (`and R3, R1, R2`)

Operacija `AND` poredi odgovarajuće parove bitova iz registara `R1` i `R2`: rezultat je **`1`** samo tamo gde su **oba** bitovna para jednaka `1`, a u svim ostalim slučajevima je **`0`**.

```text
  0100 1111   (4Fh)
∧ 0001 0101   (15h)
-----------
  0000 0101   (05h)
```

* Heksadecimalni zapis rezultata: $0000_2 = 0_{16}$ i $0101_2 = 5_{16}$, pa se u registar **`R3`** upisuje **`05h`** (dekadno $5$).

### 3. Kružno pomeranje udesno (`ror R3, 3`)

Sadržaj registra `R3` (`05h` $= 0000\,0101_2$) rotira se za **3 mesta udesno** (tri najniža bita sa desne strane prelaze na tri najviše pozicije sa leve strane):

* Pre rotacije: `0000 0` **`101`**
* Posle rotacije za 3 mesta udesno: **`101`** `0 0000` $= 1010\,0000_2$

Heksadecimalno: $1010_2 = \text{A}_{16}$ i $0000_2 = 0_{16}$, pa konačna vrednost u registru **`R3`** postaje **`A0h`** (dekadno $160$).

## Tok izvršavanja programa korak po korak

* **Korak 1 (`load R1, 4Fh`):** U registar opšte namene `R1` učitava se heksadecimalna vrednost `4Fh` (dekadno $79$).
* **Korak 2 (`load R2, 15h`):** U registar opšte namene `R2` učitava se heksadecimalna vrednost `15h` (dekadno $21$).
* **Korak 3 (`and R3, R1, R2`):** Izvršava se bitovska `AND` operacija nad registrima `R1` (`4Fh`) i `R2` (`15h`), a rezultat `05h` ($5$) upisuje se u registar `R3`.
* **Korak 4 (`ror R3, 3`):** Sadržaj registra `R3` (`05h` $= 0000\,0101_2$) kružno se rotira za 3 mesta udesno, čime `R3` dobija konačnu vrednost `A0h` ($1010\,0000_2$, dekadno $160$).
* **Korak 5 (`halt`):** Zaustavlja se rad procesora i završava izvršavanje programa.

## Praćenje registra instrukcija (`IR`) i programskog brojača (`PC`)

| Korak (*Step*) | Adresa | Instrukcija | Sadržaj **IR** | Novi **PC** | Izmenjeni registar / stanje |
| :---: | :---: | :--- | :---: | :---: | :--- |
| **Step 1** | `00h` | `load R1, 4Fh` | `214F` | `02h` | `R1 = 4Fh` ($79$) |
| **Step 2** | `02h` | `load R2, 15h` | `2215` | `04h` | `R2 = 15h` ($21$) |
| **Step 3** | `04h` | `and R3, R1, R2` | `8312` | `06h` | `R3 = 05h` ($5$) |
| **Step 4** | `06h` | `ror R3, 3` | `A303` | `08h` | `R3 = A0h` ($160$) |
| **Step 5** | `08h` | `halt` | `C000` | `0Ah` | Zaustavljanje programa |

## Konačno stanje registara `R1`–`R3`

* **`R1`**: `4Fh` ($79$) — početni operand učitan u registar `R1`
* **`R2`**: `15h` ($21$) — početni operand učitan u registar `R2`
* **`R3`**: `A0h` ($160$) — konačan rezultat nakon operacija `and` i `ror`