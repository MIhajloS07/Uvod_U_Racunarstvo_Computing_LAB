# Zadatak 5 — Negativni brojevi (potpuni komplement), rotacija bitova i praćenje registra instrukcija (SimpSim)

Rešenje i detaljna analiza izvršavanja asemblerskog programa u **SimpSim (Simple Simulator)** arhitekturi, sa fokusom na zapis negativnih brojeva u registru `R2` (potpuni komplement / komplement dvojke), kružno pomeranje bitova udesno (`ror`) i praćenje registra instrukcija (`IR`) i programskog brojača (`PC`) korak po korak.

---

## Izvorni kod programa

```asm
load R1,8d
load R2,-12d
addi R3,R1,R2
ror R3,2
halt
```

---

## Objašnjenje sadržaja registra `R2` (`-12d`)

Registri u SimpSim arhitekturi su 8-bitni, a negativni celi brojevi se zapisuju u **potpunom komplementu (komplementu dvojke)**:

1. **Binarni zapis pozitivnog broja $+12$ (8-bitno):**
   $$12_{10} = 0000\,1100_2$$

2. **Inverzija svih bitova (komplement jedinice):**
   $$1111\,0011_2$$

3. **Dodavanje jedinice ($+1$) — potpuni komplement (komplement dvojke):**
   $$1111\,0011_2 + 1_2 = 1111\,0100_2$$

4. **Heksadecimalni zapis:**
   * Prva četiri bita: $1111_2 = \text{F}_{16}$
   * Druga četiri bita: $0100_2 = 4_{16}$
   * Rezultat u registru **`R2`** je **`F4h`**.

---

## Objašnjenje operacija sabiranja (`addi`) i rotacije (`ror`)

1. **Sabiranje (`addi R3,R1,R2`):**
   * Sabiraju se $8_{10}$ (`08h`) i $-12_{10}$ (`F4h`):
     $$8 + (-12) = -4_{10}$$
   * U 8-bitnom potpunom komplementu, $-4$ se zapisuje kao $1111\,1100_2$, što je heksadecimalno **`FCh`** u registru `R3`.

2. **Kružno pomeranje udesno (`ror R3,2`):**
   * Sadržaj registra `R3` (`FCh` $= 1111\,1100_2$) rotira se za **2 mesta udesno** (najniža dva bita sa desne strane prelaze na najviša dva mesta sa leve strane):
     * Početno stanje: `1111 11` **`00`**
     * Posle rotacije za 2 mesta udesno: **`00`** `11 1111` $= 0011\,1111_2$
   * Heksadecimalno: $0011_2 = 3_{16}$ i $1111_2 = \text{F}_{16}$, pa nova vrednost u registru **`R3`** postaje **`3Fh`** (dekadno $63$).

---

## Tok izvršavanja programa korak po korak

* **Korak 1 (`load R1,8d`):** U registar opšte namene `R1` učitava se dekadna vrednost $8$ (heksadecimalno `08h`).
* **Korak 2 (`load R2,-12d`):** U registar opšte namene `R2` učitava se vrednost $-12$ predstavljena u potpunom komplementu kao `F4h`.
* **Korak 3 (`addi R3,R1,R2`):** Izvršava se zbir registara `R1` (`08h`) i `R2` (`F4h`), a rezultat $-4$ (`FCh`) upisuje se u registar `R3`.
* **Korak 4 (`ror R3,2`):** Sadržaj registra `R3` (`FCh` $= 1111\,1100_2$) kružno se rotira za 2 mesta udesno, čime `R3` dobija novu vrednost `3Fh` ($0011\,1111_2$, dekadno $63$).
* **Korak 5 (`halt`):** Zaustavlja se rad procesora i završava izvršavanje programa.

---

## Praćenje registra instrukcija (`IR`) i programskog brojača (`PC`)

U svakom *Step* ciklusu simulator učitava instrukciju sa adrese na koju pokazuje `PC`, uvećava `PC` za 2 bajta, smešta mašinski kod instrukcije u `IR` i izvršava je.

| Korak (*Step*) | Adresa | Instrukcija | Sadržaj **IR** | Novi **PC** | Izmenjeni registar / stanje |
| :---: | :---: | :--- | :---: | :---: | :--- |
| **Step 1** | `00h` | `load R1,8d` | `2108` | `02h` | `R1 = 08h` ($8$) |
| **Step 2** | `02h` | `load R2,-12d` | `22F4` | `04h` | `R2 = F4h` ($-12$) |
| **Step 3** | `04h` | `addi R3,R1,R2` | `5312` | `06h` | `R3 = FCh` ($-4$) |
| **Step 4** | `06h` | `ror R3,2` | `A302` | `08h` | `R3 = 3Fh` ($63$) |
| **Step 5** | `08h` | `halt` | `C000` | `0Ah` | Zaustavljanje programa |

---

## Konačno stanje registara `R1`–`R3`

* **`R1`**: `08h` ($8$) — direktno učitana pozitivna vrednost
* **`R2`**: `F4h` ($-12$) — negativan broj zapisan u potpunom komplementu
* **`R3`**: `3Fh` ($63$) — zbir `R1 + R2` (`FCh`) nakon rotacije za 2 bita udesno