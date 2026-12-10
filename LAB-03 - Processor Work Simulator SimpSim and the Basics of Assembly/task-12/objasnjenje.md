# Zadatak 12 — Beskonačna petlja i stanje registara (`addi` i `jmp`)

## Tekst zadatka

> Koliko puta će se izvršiti instrukcija `addi` u narednom skupu instrukcija? Nakon izvršenja narednog skupa instrukcija šta se nalazi u registrima `R1` i `R2` nakon dva izvršenja instrukcije `addi`?

```asm
          load    R1, 0
          load    R2, 1
NextChar: addi    R1, R1, R2
          jmp     NextChar
```

---

## Kratak odgovor

* **Broj izvršenja instrukcije `addi`:** **Beskonačno mnogo puta** (program ulazi u beskonačnu petlju jer nema uslova za izlazak).
* **Stanje registara nakon dva izvršenja `addi`:**
  * `R1 = 2` (`02` u heksadecimalnom zapisu)
  * `R2 = 1` (`01` u heksadecimalnom zapisu)

---

## Praćenje izvršavanja korak po korak

| Korak | Instrukcija | Opis operacije | `R1` (dec / hex) | `R2` (dec / hex) |
| :---: | :--- | :--- | :---: | :---: |
| **1.** | `load R1, 0` | Učitavanje početne vrednosti `0` u registar `R1` | `0` / `00` | `0` / `00` |
| **2.** | `load R2, 1` | Učitavanje početne vrednosti `1` u registar `R2` | `0` / `00` | `1` / `01` |
| **3.** | `addi R1, R1, R2` | **1. izvršenje `addi`:** $R1 = 0 + 1 = 1$ | `1` / `01` | `1` / `01` |
| **4.** | `jmp NextChar` | Bezuslovni skok nazad na labelu `NextChar` | `1` / `01` | `1` / `01` |
| **5.** | `addi R1, R1, R2` | **2. izvršenje `addi`:** $R1 = 1 + 1 = 2$ | `2` / `02` | `1` / `01` |
| **6.** | `jmp NextChar` | Ponovni skok na `NextChar` (petlja se nastavlja u beskonačnost) | `2` / `02` | `1` / `01` |

---

## Detaljno objašnjenje

1. **Labela i skok (`NextChar` i `jmp`):**
   * Labela `NextChar` u asemblerskom kodu predstavlja simboličko ime za memorijsku adresu na kojoj je smeštena instrukcija `addi R1, R1, R2`.
   * Prilikom asembliranja (`Asm`), ceo program se prevodi u mašinski kod (binarni zapis, u simulatoru prikazan heksadecimalno) i upisuje u glavnu memoriju (`Main Memory`).
   * Instrukcija `jmp NextChar` vrši **bezuslovni skok** tako što u programski brojač (`PC`) upisuje adresu labele `NextChar`, pa se tok izvršavanja stalno vraća na početak petlje.

2. **Ponašanje registara i preljev (Overflow):**
   * Registar `R2` služi kao korak inkrementiranja i njegova vrednost ostaje nepromenjena (`1`).
   * Registar `R1` se u svakoj iteraciji uvećava za `1`. Pošto su registri u **Simple Simulatoru** 8-bitni, vrednost u `R1` raste od `00` do maksimalnih `FF` ($255_{10}$), nakon čega dolazi do preljeva (`wrap-around`) na `00`, pa ponovo `01`, `02` itd.
   * Tokom beskonačne petlje **RAM memorija se ne puni novim podacima** — procesor samo neprekidno čita i izvršava iste mašinske instrukcije sa već zauzetih memorijskih adresa.

3. **Napomena uz prikaz u Simple Simulatoru:**
   * Klikom na **Asm** kod se prevodi i smešta u RAM.
   * Klikom na **Step** program se izvršava instrukciju po instrukciju (pri čemu `PC` pokazuje na adresu naredne instrukcije, a `IR` sadrži trenutnu instrukciju), dok **Run** pokreće kontinuirano izvršavanje.
   * Na priloženim snimcima ekrana iz simulatora korišćena je instrukcija `jmpEQ R0=R0,04` umesto `jmp NextChar` — pošto je uslov `R0 = R0` uvek tačan, dobija se identičan efekat bezuslovnog skoka na adresu `04` (`addi R1, R1, R2`).