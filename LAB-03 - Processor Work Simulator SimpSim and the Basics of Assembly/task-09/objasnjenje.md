# Zadatak 9 — Rotacija bitova, XOR, sabiranje i praćenje registra instrukcija (SimpSim)

Rešenje i detaljna analiza izvršavanja asemblerskog programa u **SimpSim (Simple Simulator)** arhitekturi, sa fokusom na kružno pomeranje bitova udesno (`ror`), bitovsku logičku operaciju ekskluzivno ILI (`xor`), sabiranje celih brojeva (`addi`) i praćenje registra instrukcija (`IR`) i programskog brojača (`PC`) korak po korak.

## Izvorni kod programa

```asm
; ucitavanje broja 47 heksadekadno u registar R1
load R1, 47h
; ucitavanje broja 73 heksadekadno u registar R2
load R2, 73h
; instrukcije iz zadatka
ror R1, 1
xor R1, R1, R2
addi R1, R1, R2
; zavrsetak programa
halt
```

## Detaljan postupak izračunavanja

### 1. Početne vrednosti registara (binarno)

* **`R1` (`47h`):** $4_{16} = 0100_2$, $7_{16} = 0111_2 \implies 0100\,0111_2$ (dekadno $71$)
* **`R2` (`73h`):** $7_{16} = 0111_2$, $3_{16} = 0011_2 \implies 0111\,0011_2$ (dekadno $115$)

### 2. Kružno pomeranje udesno (`ror R1, 1`)

Sadržaj registra `R1` (`47h` $= 0100\,0111_2$) rotira se za **1 mesto udesno** (najniži bit sa desne strane prelazi na najvišu poziciju sa leve strane):

* Pre rotacije: `0100 011` **`1`**
* Posle rotacije za 1 mesto udesno: **`1`** `010 0011` $= 1010\,0011_2$

Heksadecimalno: $1010_2 = \text{A}_{16}$ i $0011_2 = 3_{16}$, pa registar **`R1`** dobija vrednost **`A3h`** (dekadno $163$).

### 3. Bitovska logička operacija ekskluzivno ILI (`xor R1, R1, R2`)

Operacija `XOR` poredi odgovarajuće parove bitova iz registara `R1` (`A3h`) i `R2` (`73h`): rezultat je **`1`** kada su bitovi različiti, a **`0`** kada su isti.

```text
  1010 0011   (A3h)
⊕ 0111 0011   (73h)
-----------
  1101 0000   (D0h)
```

* Heksadecimalno: $1101_2 = \text{D}_{16}$ i $0000_2 = 0_{16}$, pa registar **`R1`** nakon ove instrukcije dobija vrednost **`D0h`** (dekadno $208$).

### 4. Sabiranje celih brojeva (`addi R1, R1, R2`)

Sabiraju se sadržaj registra `R1` (`D0h`) i sadržaj registra `R2` (`73h`):

```text
  1101 0000   (D0h)
+ 0111 0011   (73h)
-----------
1 0100 0011
```

Pošto su registri u SimpSim arhitekturi 8-bitni, nosilac (*carry*) `1` na višoj poziciji se ne smešta u 8-bitni registar, pa donjih 8 bita daju vrednost `0100 0011`$_2$, što je heksadecimalno **`43h`** (dekadno $67$) u registru **`R1`**.

## Tok izvršavanja programa korak po korak

* **Korak 1 (`load R1, 47h`):** U registar opšte namene `R1` učitava se heksadecimalna vrednost `47h` (dekadno $71$).
* **Korak 2 (`load R2, 73h`):** U registar opšte namene `R2` učitava se heksadecimalna vrednost `73h` (dekadno $115$).
* **Korak 3 (`ror R1, 1`):** Sadržaj registra `R1` (`47h` $= 0100\,0111_2$) kružno se rotira za 1 mesto udesno, pa `R1` postaje `A3h` ($1010\,0011_2$, dekadno $163$).
* **Korak 4 (`xor R1, R1, R2`):** Izvršava se bitovska `XOR` operacija između `R1` (`A3h`) i `R2` (`73h`), pa `R1` dobija vrednost `D0h` ($1101\,0000_2$, dekadno $208$).
* **Korak 5 (`addi R1, R1, R2`):** Sabiraju se `R1` (`D0h`) i `R2` (`73h`), a 8-bitni rezultat `43h` ($0100\,0011_2$, dekadno $67$) upisuje se u registar `R1`.
* **Korak 6 (`halt`):** Zaustavlja se rad procesora i završava izvršavanje programa.

## Praćenje registra instrukcija (`IR`) i programskog brojača (`PC`)

| Korak (*Step*) | Adresa | Instrukcija | Sadržaj **IR** | Novi **PC** | Izmenjeni registar / stanje |
| :---: | :---: | :--- | :---: | :---: | :--- |
| **Step 1** | `00h` | `load R1, 47h` | `2147` | `02h` | `R1 = 47h` ($71$) |
| **Step 2** | `02h` | `load R2, 73h` | `2273` | `04h` | `R2 = 73h` ($115$) |
| **Step 3** | `04h` | `ror R1, 1` | `A101` | `06h` | `R1 = A3h` ($163$) |
| **Step 4** | `06h` | `xor R1, R1, R2` | `9112` | `08h` | `R1 = D0h` ($208$) |
| **Step 5** | `08h` | `addi R1, R1, R2` | `5112` | `0Ah` | `R1 = 43h` ($67$, sa odbacenim nosiocem) |
| **Step 6** | `0Ah` | `halt` | `C000` | `0Ch` | Zaustavljanje programa |

## Konačno stanje registara `R1` i `R2`

* **`R1`**: `43h` ($67$) — konačan rezultat nakon operacija `ror`, `xor` i `addi`
* **`R2`**: `73h` ($115$) — početni operand učitan u registar `R2`