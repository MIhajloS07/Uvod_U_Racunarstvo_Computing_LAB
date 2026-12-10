# Zadatak 14 — Čitanje koda iz memorije (`[R1]`), uslovni skok i praćenje registara

## Tekst zadatka

> Nakon izvršenja narednog skupa instrukcija šta se nalazi u registrima `R0`, `R1`, `R2` i `RF`. Pratiti vrednosti registara instrukciju po instrukciju, kao i sadržaj registra instrukcija. Koliko puta se izvrši naredba `addi`?

```asm
          load    R1, 5d
          load    R2, 3d
          load    R0, 15d
Labela1:  load    RF, [R1]
          addi    R1, R1, R2
          jmpLE   RF<=R0, KrajProg
          jmp     Labela1
KrajProg: halt
```

---

## Kratak odgovor

* **Broj izvršenja instrukcije `addi`:** **1 put** (uslov `RF <= R0` je ispunjen već u prvoj iteraciji jer se na memorijskoj adresi `05` nalazi vrednost `0F`, pa važi `0F <= 0F`).
* **Konačno stanje registara nakon izvršenja programa:**
  * `R0 = 0F` ($15_{10}$)
  * `R1 = 08` ($8_{10}$)
  * `R2 = 03` ($3_{10}$)
  * `RF = 0F` ($15_{10}$)

---

## Praćenje izvršavanja korak po korak (uključujući `PC` i `IR`)

| Korak | Adresa | Instrukcija | `IR` (Registar instrukcija) | `PC` (posle izvršenja) | `R0` | `R1` | `R2` | `RF` | Opis operacije |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **1.** | `00` | `load R1, 05` | `2105` | `02` | `00` | **`05`** | `00` | `00` | Učitavanje vrednosti `5d` (`05` hex) u `R1` |
| **2.** | `02` | `load R2, 03` | `2203` | `04` | `00` | `05` | **`03`** | `00` | Učitavanje vrednosti `3d` (`03` hex) u `R2` |
| **3.** | `04` | `load R0, 0F` | `200F` | `06` | **`0F`** | `05` | `03` | `00` | Učitavanje vrednosti `15d` (`0F` hex) u `R0` |
| **4.** | `06` | `load RF, [R1]` | `D0F1` | `08` | `0F` | `05` | `03` | **`0F`** | Indirektno čitanje iz RAM-a sa adrese `05` (gde stoji `0F`) |
| **5.** | `08` | `addi R1, R1, R2` | `5112` | `0A` | `0F` | **`08`** | `03` | `0F` | **1. izvršenje `addi`:** $05_{16} + 03_{16} = 08_{16}$ ($5 + 3 = 8$) |
| **6.** | `0A` | `jmpLE RF<=R0, 0E` | `FF0E` | **`0E`** | `0F` | `08` | `03` | `0F` | Uslov `0F <= 0F` je tačan → skok na `KrajProg` (`0E`) |
| **7.** | `0E` | `halt` | `C000` | `10` / stop | `0F` | `08` | `03` | `0F` | Zaustavljanje izvršavanja programa |

---

## Detaljno objašnjenje rada programa

1. **Inicijalizacija registara (`00`–`04`):**
   * `load R1, 5d` upisuje `05` u `R1` (mašinski kod: `21 05`).
   * `load R2, 3d` upisuje `03` u `R2` (mašinski kod: `22 03`).
   * `load R0, 15d` upisuje `0F` u `R0` (mašinski kod: `20 0F`).

2. **Zašto `RF` dobija vrednost `0F` (`load RF, [R1]`):**
   * Uglaste zagrade `[R1]` označavaju **indirektno adresiranje** — procesor čita bajt iz glavne memorije (`Main Memory`) sa adrese upisane u registru `R1` (`05`).
   * Kako se sam program učitava u RAM od adrese `00`, raspored prvih bajtova u memoriji je:
     * `00`: `21`, `01`: `05`
     * `02`: `22`, `03`: `03`
     * `04`: `20`, **`05`: `0F`**
   * Na adresi `05` se upravo nalazi drugi bajt instrukcije `load R0, 0F`, pa se vrednost **`0F`** učitava u registar `RF` (što se u simulatoru vidi i u ASCII prozoru desno).

3. **Sabiranje i izlazak iz petlje (`08`–`0E`):**
   * Instrukcija `addi R1, R1, R2` sabira `05` i `03`, pa u `R1` smešta **`08`**.
   * Uslovni skok `jmpLE RF<=R0, KrajProg` (`FF 0E`) proverava da li važi `0F <= 0F` ($15 \le 15$). Pošto je uslov **tačan**, `PC` skače direktno na adresu `0E` (`halt`) i program se završava posle **jednog** prolaza kroz petlju.