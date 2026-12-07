# Asembler i primena u SimpSim simulatoru

Ovaj dokument predstavlja pregled osnovnih koncepata **asemblerskog programiranja** i njegovu praktičnu primenu u edukativnom simulatoru procesora **SimpSim (Simple Simulator)**. Namenjen je kao referenca za laboratorijske vežbe, razumevanje rada računarskog hardvera i organizaciju `.asm` zadataka.

---

## 1. Šta je asembler i kako funkcioniše?

**Asembler (Assembly language)** je programski jezik niskog nivoa koji se nalazi direktno iznad mašinskog koda (nula i jedinica). Dok procesor razume isključivo binarne instrukcije, asembler omogućava programeru da te instrukcije piše pomoću čitljivih tekstualnih skraćenica – **mnemonika** (npr. `LOAD`, `ADDI`, `STORE`, `JMP`).

### Od koda do izvršavanja u hardveru

1. **Izvorni kod (`.asm`):** Programer piše instrukcije i komentare u običnom tekstualnom fajlu. Komentari počinju znakom `;` i služe isključivo za dokumentovanje koda (prevodilac ih ignoriše).
2. **Asembliranje (Prevođenje):** Specijalizovani program – **asembler** – prevodi svaku mnemoničku instrukciju u njen tačan mašinski zapis (niz bitova / heksadekadnih bajtova) i smešta ga u glavnu memoriju.
3. **Izvršavanje na CPU-u:** Procesor dohvata mašinske instrukcije iz memorije i izvršava ih jednu po jednu menjajući stanje registara i memorije.

### Zašto se uči asembler?

* **Direktan uvid u rad procesora:** Pokazuje kako se promenljive, petlje (`for`, `while`) i grananja (`if`) iz viših programskih jezika svode na registre, memorijske adrese i skokove.
* **Razumevanje memorije i adresiranja:** Jasno se vidi razlika između vrednosti podatka i memorijske adrese na kojoj se taj podatak nalazi.
* **Osnova za sistemsko i embedded programiranje:** Koncepti registara, bitovskih operacija i mašinskog ciklusa su univerzalni i primenjuju se u radu sa mikrokontrolerima, drajverima i C/C++ optimizacijama.

---

## 2. Arhitektura SimpSim simulatora

**SimpSim** simulira jednostavan računar zasnovan na **Fon Nojmanovoj arhitekturi**, u kojoj se i mašinske instrukcije programa i podaci koje program obrađuje čuvaju u istoj glavnoj memoriji.

### Glavna memorija (Main Memory / RAM)

* **Organizacija:** Sastoji se od **256 memorijskih lokacija (ćelija)** adresiranih heksadekadno od `00` do `FF`.
* **Kapacitet ćelije:** Svaka ćelija čuva **1 bajt (8 bita)**, prikazan kao dve heksadekadne cifre (npr. `0A`, `3F`, `FF`). Ukupan kapacitet RAM-a je **256 bajtova** ($2048\text{ bita}$).

### Procesorski registri (CPU Registers)

* **Registri opšte namene (`R0` – `RF`):** Ukupno **16 registara** (označenih heksadekadno od `0` do `F`), kapaciteta po **1 bajt (8 bita)**. Predstavljaju najbržu memoriju u računaru i služe za privremeno čuvanje podataka tokom obrade. Kada procesor završi operaciju, rezultat se upisuje u memoriju ili se registar koristi za sledeći podatak.
* **Program Counter (`PC`):** Specijalni registar koji sadrži memorijsku adresu **sledeće** instrukcije koja treba da se izvrši.
* **Instruction Register (`IR`):** Specijalni registar koji čuva **trenutnu** instrukciju (veličine 2 bajta) dok se dekodira i izvršava.

### Elementi korisničkog interfejsa

* **Editor koda:** Prostor za pisanje i izmenu `.asm` programa.
* **Dugme `Asm`:** Prevodi asemblerski kod u mašinske bajtove i upisuje ih u RAM memoriju počevši od adrese `00`.
* **Dugme `Run` / `Step`:** `Run` pokreće izvršavanje programa do instrukcije `HALT`, dok `Step` izvršava program korak po korak (jedan mašinski ciklus po kliku).
* **Donji prozor (Output / Status):** Prikazuje status prevođenja, eventualne sintaksne greške, nevalidne instrukcije i poruke tokom izvršavanja.

---

## 3. Mašinski ciklus procesora (Fetch – Decode – Execute)

Svaka instrukcija u SimpSim-u zauzima **2 bajta** u memoriji i prolazi kroz tri faze:

1. **Fetch (Dohvatanje):** Procesor čita 2 bajta iz memorije sa adrese na koju pokazuje `PC`, upisuje ih u `IR` i uvećava `PC` za 2 kako bi pokazivao na sledeću instrukciju.
2. **Decode (Dekodiranje):** Upravljačka jedinica tumači prvu heksadekadnu cifru (*opcode*) u `IR` registru kako bi prepoznala o kojoj operaciji je reč.
3. **Execute (Izvršavanje):** Aritmetičko-logička jedinica (`ALU`) ili kontrola toka obavlja operaciju (računanje, upis u RAM, čitanje iz RAM-a ili skok na drugu adresu).

---

## 4. Pregled najvažnijih SimpSim komandi

Sve konstante i memorijske adrese u SimpSim-u zapisuju se **heksadekadno**.

### Prenos podataka

| Instrukcija | Sintaksa | Opis |
| :--- | :--- | :--- |
| **`LOAD`** *(konstanta)* | `LOAD R1, 0A` | Upisuje neposrednu heksadekadnu vrednost `0A` u registar `R1`. |
| **`LOAD`** *(memorija)* | `LOAD R1, [40]` | Čita bajt sa memorijske adrese `40` i upisuje ga u `R1`. |
| **`STORE`** | `STORE R1, [40]` | Upisuje vrednost iz registra `R1` na memorijsku adresu `40`. |
| **`MOVE`** | `MOVE R2, R1` | Kopira sadržaj registra `R1` u registar `R2` (`R1` ostaje nepromenjen). |

### Aritmetičke i logičke operacije

| Instrukcija | Sintaksa | Opis |
| :--- | :--- | :--- |
| **`ADDI`** | `ADDI R3, R1, R2` | Sabira cele brojeve u `R1` i `R2` (komplement dvojke) i smešta rezultat u `R3`. |
| **`ADDF`** | `ADDF R3, R1, R2` | Sabira brojeve u pokretnom zarezu (*floating-point*) iz `R1` i `R2` u `R3`. |
| **`AND`** | `AND R3, R1, R2` | Logičko **I** bit-po-bit nad `R1` i `R2` (korisno za maskiranje bitova). |
| **`OR`** | `OR R3, R1, R2` | Logičko **ILI** bit-po-bit nad `R1` i `R2` (korisno za setovanje bitova). |
| **`XOR`** | `XOR R3, R1, R2` | Logičko **EKSKLUZIVNO ILI** bit-po-bit nad `R1` i `R2`. |
| **`ROR`** | `ROR R1, 2` | Rotira bitove u registru `R1` udesno za zadati broj pozicija (ovde 2). |

### Kontrola toka i kraj programa

| Instrukcija | Sintaksa | Opis |
| :--- | :--- | :--- |
| **`JMP`** | `JMP LABELA` | Bezuslovni skok na zadatu labelu (menja `PC` na adresu labele). |
| **`JMPEQ`** | `JMPEQ R1=R0, LABELA` | Uslovni skok na labelu ako je vrednost u `R1` jednaka vrednosti u `R0`. |
| **`HALT`** | `HALT` | Zaustavlja izvršavanje programa i rad CPU-a. |

*(Napomena: U zavisnosti od verzije simulatora, adrese u `LOAD`/`STORE` instrukcijama pišu se u uglastim zagradama `[40]` ili bez njih — proveriti u ugrađenom Help meniju simulatora).*

---

## 5. Praktični primeri

### Primer 1: Sabiranje dva broja i čuvanje rezultata

```asm
; Zadatak: Sabrati brojeve 10 (0x0A) i 5 (0x05) i rezultat upisati na adresu 0x30

        LOAD R1, 0A      ; Ucitavanje prvog sabirka u R1
        LOAD R2, 05      ; Ucitavanje drugog sabirka u R2
        ADDI R3, R1, R2  ; R3 = R1 + R2 (rezultat je 0x0F = 15)
        STORE R3, [30]   ; Upis rezultata iz R3 na memorijsku adresu 30
        HALT             ; Kraj programa
```

### Primer 2: Petlja sa brojačem

```asm
; Zadatak: Uvecavati brojac u R1 od 0 do 5 i sacuvati krajnju vrednost na adresi 0x50

        LOAD R0, 05          ; Ciljna vrednost (5) u R0 za poredjenje
        LOAD R1, 00          ; Inicijalizacija brojaca na 0 u R1
        LOAD R2, 01          ; Korak uvecanja (+1) u R2

PETLJA: JMPEQ R1=R0, KRAJ    ; Ako je R1 jednako R0, skoci na KRAJ
        ADDI R1, R1, R2      ; Uvecaj brojac: R1 = R1 + 1
        JMP PETLJA           ; Vrati se na pocetak petlje

KRAJ:   STORE R1, [50]       ; Sacuvaj konacnu vrednost brojaca na adresu 50
        HALT                 ; Zaustavi izvrsavanje
```

---

## 6. Preporuke za organizaciju GitHub repozitorijuma

* **Čuvanje koda:** Svaki zadatak čuvati u zasebnom `.asm` fajlu (npr. `lab01_zadatak1.asm`). GitHub automatski prepoznaje `.asm` ekstenziju i boji sintaksu.
* **Bez specijalnih karaktera:** U komentarima i nazivima labela koristiti isključivo engleski alfabet (izbegavati `č, ć, ž, š, đ`), jer starije verzije simulatora mogu prijaviti grešku pri učitavanju fajla.
* **Direktno otvaranje u simulatoru:** Fajl preuzet sa GitHub-a može se direktno otvoriti u SimpSim-u putem menija **File -> Open**, nakon čega se klikom na **Asm** i **Step / Run** program odmah testira.