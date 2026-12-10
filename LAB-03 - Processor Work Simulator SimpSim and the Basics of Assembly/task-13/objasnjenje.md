# Zadatak 13 — Indirektno adresiranje, uslovni skok i praćenje registara

## Tekst zadatka

> Nakon izvršenja narednog skupa instrukcija šta se nalazi u registrima `R0`, `R1`, `R2` i `RF`. Pratiti vrednosti registara instrukciju po instrukciju, kao i sadržaj registra instrukcija. Koliko puta se izvrši naredba `addi`?

```asm
          load    R1, 15d
          load    R2, 4d
          load    R0, 5d
Labela1:  load    RF, [R1]
          addi    R1, R1, R2
          jmpLE   RF<=R0, KrajProg
          jmp     Labela1
KrajProg: halt
```

---

## Kratak odgovor

* **Broj izvršenja instrukcije `addi`:** **1 put** (uslov `RF <= R0` je ispunjen već u prvoj iteraciji jer se na adresi `0F` u RAM memoriji nalazi vrednost `00`).
* **Konačno stanje registara nakon izvršenja programa:**
  * `R0 = 05` ($5_{10}$)
  * `R1 = 13` ($19_{10}$)
  * `R2 = 04` ($4_{10}$)
  * `RF = 00` ($0_{10}$)

---

## Praćenje izvršavanja korak po korak (uključujući `PC` i `IR`)

| Korak | Adresa | Instrukcija | `IR` (Registar instrukcija) | `PC` (posle izvršenja) | `R0` | `R1` | `R2` | `RF` | Opis operacije |
| :---: | :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **1.** | `00` | `load R1, 0F` | `210F` | `02` | `00` | **`0F`** | `00` | `00` | Učitavanje vrednosti `15d` (`0F` hex) u `R1` |
| **2.** | `02` | `load R2, 04` | `2204` | `04` | `00` | `0F` | **`04`** | `00` | Učitavanje vrednosti `4d` (`04` hex) u `R2` |
| **3.** | `04` | `load R0, 05` | `2005` | `06` | **`05`** | `0F` | `04` | `00` | Učitavanje vrednosti `5d` (`05` hex) u `R0` |
| **4.** | `06` | `load RF, [R1]` | `D0F1` | `08` | `05` | `0F` | `04` | **`00`** | Indirektno čitanje iz RAM-a sa adrese `0F` (vrednost `00`) |
| **5.** | `08` | `addi R1, R1, R2` | `5112` | `0A` | `05` | **`13`** | `04` | `00` | **1. izvršenje `addi`:** $0F_{16} + 04_{16} = 13_{16}$ ($15 + 4 = 19$) |
| **6.** | `0A` | `jmpLE RF<=R0, 0E` | `FF0E` | **`0E`** | `05` | `13` | `04` | `00` | Uslov `00 <= 05` je tačan → skok na `KrajProg` (`0E`) |
| **7.** | `0E` | `halt` | `C000` | `10` / stop | `05` | `13` | `04` | `00` | Zaustavljanje izvršavanja programa |

---

## Detaljno objašnjenje rada programa

1. **Konverzija dekadnih vrednosti u heksadecimalne:**
   * Sufiks `d` označava dekadni zapis. Prilikom asembliranja (`Asm`), simulator prevodi zadate konstante u heksadecimalni oblik:
     * $15_{10} = \text{0F}_{16}$
     * $4_{10} = \text{04}_{16}$
     * $5_{10} = \text{05}_{16}$

2. **Indirektno adresiranje (`load RF, [R1]`):**
   * Uglaste zagrade `[R1]` označavaju da se u registar `RF` ne upisuje sama vrednost iz `R1` (`0F`), već **sadržaj memorijske lokacije čija se adresa nalazi u `R1`**.
   * Svaka ćelija glavne memorije (`Main Memory`) u **Simple Simulatoru** čuva **1 bajt** (8 bita, odnosno dve heksadecimalne cifre).
   * Na adresi `0F` (prvi red `00`, poslednja kolona `..F`) podrazumevano se nalazi `00`, pa registar `RF` dobija vrednost `00`.

3. **Aritmetička operacija i izlazak iz petlje:**
   * Instrukcija `addi R1, R1, R2` sabira trenutne vrednosti iz `R1` (`0F`) i `R2` (`04`) i rezultat `13` ($19_{10}$) smešta nazad u `R1`.
   * Instrukcija `jmpLE RF<=R0, KrajProg` ( prevedena kao `FF,0E`) poredi vrednosti u registrima `RF` i `R0`. Pošto je `00 <= 05` **tačno**, programski brojač (`PC`) odmah dobija adresu `0E` (`KrajProg`), preskače bezuslovni skok `jmp Labela1` (`B0,06`) i zaustavlja rad na instrukciji `halt` (`C0,00`).

> **Napomena:** Ukoliko bi se pre pokretanja programa u RAM memoriju na adresu `0F` ručno upisala vrednost strogo veća od `05` (npr. `0A`), uslov `RF <= R0` ne bi bio ispunjen u prvom prolazu, pa bi petlja nastavila da čita adrese `13`, `17`, `1B` itd. sve dok ne naiđe na bajt čija je vrednost manja ili jednaka `05`.