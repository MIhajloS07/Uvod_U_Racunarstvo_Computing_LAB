# Zadatak 15 — Rotacija udesno (`ror`), indirektno adresiranje i praćenje registara

## Tekst zadatka

> Nakon izvršenja narednog skupa instrukcija šta se nalazi u registrima `R0`, `R1`, `R2` i `RF`. Pratiti vrednosti registara instrukciju po instrukciju, kao i sadržaj registra instrukcija. Koliko puta će se izvršiti rotiranje sadržaja registra `R2` za jedno mesto udesno?

```
          load    R1, 4d
          load    R2, 3d
          load    R0, 01d
Labela1:  load    RF, [R1]
          addi    R1, R1, R2
          ror     R2, 1
          jmpLE   RF<=R0, KrajProg
          jmp     Labela1
KrajProg: halt
```

## Kratak odgovor

* **Koliko puta se izvrši rotiranje `R2` za jedno mesto udesno (`ror R2, 1`):** **2 puta** (po jednom u svakom od dva kruga petlje).
* **Koliko puta se izvrši naredba `addi`:** **2 puta**.
* **Stanje registara na kraju simulacije (korak 12, `PC = 10`, `IR = FF10`, zaustavljanje na `10: C0,00 halt`):**
  * `R0 = 01` ($1_{10}$)
  * `R1 = 88` ($136_{10}$)
  * `R2 = C0` ($192_{10}$)
  * `RF = F1` ($241_{10}$)

---

## Kako radi rotacija udesno (`ror R2, 1`) na 8-bitnom registru

Instrukcija `ror R2, 1` (**Rotate Right by 1**) pomera sve bitove registra `R2` za jedno mesto udesno, pri čemu najmanje značajan bit (LSB, bit $0$) prelazi na mesto najznačajnijeg bita (MSB, bit $7$):

* **1. rotacija (`03` $\rightarrow$ `81`):**
  * Početna vrednost u `R2`: `03` hex = `0000 0011` binarno.
  * LSB bit (`1`) prelazi na MSB poziciju, ostali se pomeraju udesno: `1000 0001` binarno = **`81`** hex.
* **2. rotacija (`81` $\rightarrow$ `C0`):**
  * Vrednost pre rotacije: `81` hex = `1000 0001` binarno.
  * LSB bit (`1`) prelazi na MSB poziciju, ostali se pomeraju udesno: `1100 0000` binarno = **`C0`** hex.

---

## Praćenje izvršavanja korak po korak (uključujući `PC` i `IR`)

| Korak | Adresa | Instrukcija | `IR` | `PC` (posle izvršenja) | `R0` | `R1` | `R2` | `RF` | Opis izvršenja |
| :---: | :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **1.** | `00` | `load R1, 04` | `2104` | `02` | `00` | **`04`** | `00` | `00` | Učitavanje `4d` (`04` hex) u `R1` |
| **2.** | `02` | `load R2, 03` | `2203` | `04` | `00` | `04` | **`03`** | `00` | Učitavanje `3d` (`03` hex) u `R2` |
| **3.** | `04` | `load R0, 01` | `2001` | `06` | **`01`** | `04` | `03` | `00` | Učitavanje `01d` (`01` hex) u `R0` |
| **4.** | `06` | `load RF, [R1]` | `D0F1` | `08` | `01` | `04` | `03` | **`20`** | Čita bajt iz RAM-a sa adrese `04` (gde je `20`) |
| **5.** | `08` | `addi R1, R1, R2` | `5112` | `0A` | `01` | **`07`** | `03` | `20` | **1. `addi`:** $04_{16} + 03_{16} = 07_{16}$ |
| **6.** | `0A` | `ror R2, 1` | `A201` | `0C` | `01` | `07` | **`81`** | `20` | **1. rotacija udesno:** `0000 0011` $\rightarrow$ `1000 0001` (`81`) |
| **7.** | `0C` | `jmpLE RF<=R0, 10` | `FF10` | `0E` | `01` | `07` | `81` | `20` | Uslov `20 <= 01` nije ispunjen, prelazi na `0E` |
| **8.** | `0E` | `jmpEQ R0=R0, 06` | `B006` | **`06`** | `01` | `07` | `81` | `20` | Povratak na početak petlje (`06`) |
| **9.** | `06` | `load RF, [R1]` | `D0F1` | `08` | `01` | `07` | `81` | **`F1`** | Čita bajt iz RAM-a sa adrese `07` (gde je `F1`) |
| **10.** | `08` | `addi R1, R1, R2` | `5112` | `0A` | `01` | **`88`** | `81` | `F1` | **2. `addi`:** $07_{16} + 81_{16} = 88_{16}$ |
| **11.** | `0A` | `ror R2, 1` | `A201` | `0C` | `01` | `88` | **`C0`** | `F1` | **2. rotacija udesno:** `1000 0001` $\rightarrow$ `1100 0000` (`C0`) |
| **12.** | `0C` | `jmpLE RF<=R0, 10` | `FF10` | **`10`** | `01` | `88` | `C0` | `F1` | Skok na `10` (`halt`) prema snimku simulacije |

---

## Napomena uz simulaciju

U prvom prolazu kroz petlju `RF` dobija `20` sa adrese `04` u memoriji, `R1` postaje `07`, a `R2` se rotira prvi put na `81`. U drugom prolazu `RF` dobija `F1` sa adrese `07`, `R1` prelazi na `88`, a `R2` se rotira drugi put na `C0`, nakon čega simulacija na 12. koraku prelazi na adresu `10` (`halt`).