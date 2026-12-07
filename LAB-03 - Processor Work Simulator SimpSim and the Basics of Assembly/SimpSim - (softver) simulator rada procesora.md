# SimpSim (Simple Simulator) – Pregled arhitekture i rada u asembleru

**SimpSim** je edukativni simulator procesora i asemblera zasnovan na **Fon Nojmanovoj arhitekturi** računara. Namenjen je razumevanju rada centralne procesorske jedinice (CPU), glavne memorije i izvršavanja instrukcija na najnižem (mašinskom) nivou.

---

## 1. Arhitektura i glavne komponente okruženja

SimpSim okruženje vizuelno prikazuje osnovne hardverske komponente računara i način na koji one međusobno komuniciraju tokom izvršavanja programa.

### Glavna memorija (Main Memory / RAM)
* **Kapacitet i organizacija:** Sastoji se od **256 memorijskih ćelija** (lokacija), adresiranih heksadekadno od `00` do `FF`.
* **Veličina ćelije:** Svaka memorijska ćelija skladišti **1 bajt (8 bita)** podataka, prikazan u vidu dve heksadekadne cifre (npr. `0A`, `FF`). Ukupan kapacitet simulirane memorije iznosi **256 bajtova** (odnosno $256 \times 8 = 2048\text{ bita}$).
* **Fon Nojmanov princip:** Instrukcije samog programa (mašinski kod) i podaci koje program obrađuje dele isti memorijski prostor i nalaze se u istoj RAM memoriji.

### Procesorski registri (CPU Registers)
* **Registri opšte namene (`R0` – `RF`):** Sa desne strane simulatora nalazi se **16 registara** označenih heksadekadno od `0` do `F`.
* **Kapacitet i uloga:** Svaki registar skladišti **1 bajt (8 bita)** podatka (dve heksadekadne cifre). Registri predstavljaju **najbržu memoriju** u računaru i služe za privremeno čuvanje podataka koje procesor trenutno obrađuje. Nakon završetka operacije, vrednost u registru može biti upisana nazad u RAM ili prepisana sledećim podatkom.
* **Program Counter (`PC`):** Specijalni registar koji čuva memorijsku adresu **sledeće** instrukcije koja treba da bude dohvaćena i izvršena.
* **Instruction Register (`IR`):** Specijalni registar koji čuva **trenutnu** instrukciju (veličine 2 bajta) koja se u tom trenutku dekodira i izvršava.

### Komande i konzola simulatora
* **Editor koda:** Prostor u kojem se piše izvorni asemblerski kod (`.asm`).
* **Dugme `Asm` (Assemble):** Prevodi (asemblira) ljudski čitljiv asemblerski kod u mašinski kod (niz bajtova/bitova) i upisuje ga direktno u odgovarajuće ćelije glavne memorije (RAM).
* **Dugme `Run` (i `Step`):** Pokreće kontinuirano izvršavanje programa iz memorije (dok opcija `Step` omogućava izvršavanje instrukciju po instrukciju radi lakšeg praćenja promena u registrima i memoriji).
* **Donji prozor (Output / Status konzola):** Prikazuje poruke simulatora, status prevođenja programa, kao i eventualne sintaksne greške ili nevalidne instrukcije u kodu.

---

## 2. Mašinski ciklus (Fetch – Decode – Execute)

Procesor izvršava svaku instrukciju kroz tri osnovna koraka:

1. **Fetch (Dohvatanje):** CPU čita 2 bajta iz RAM memorije sa adrese na koju pokazuje `PC`, smešta tu instrukciju u `IR`, i uvećava vrednost `PC`-a za 2 (kako bi pokazivao na narednu instrukciju).
2. **Decode (Dekodiranje):** Upravljačka jedinica analizira prvi bajt (odnosno prvu heksadekadnu cifru – *opcode*) u `IR` registru kako bi utvrdila o kojoj operaciji je reč.
3. **Execute (Izvršavanje):** Izvršava se zadata operacija (npr. učitavanje podatka iz memorije, sabiranje u aritmetičko-logičkoj jedinici ili promena `PC`-a kod instrukcija skoka).

---

## 3. Pregled osnovnih asemblerskih instrukcija

Komentari u asembleru počinju znakom tačka-zarez (`;`). Sve što se nalazi desno od znaka `;` do kraja tog reda simulator ignoriše prilikom prevođenja.

| Instrukcija | Primer sintakse | Opis operacije |
| :--- | :--- | :--- |
| **`LOAD`** *(konstanta)* | `LOAD R1, 05` | Upisuje neposrednu heksadekadnu vrednost `05` u registar `R1`. |
| **`LOAD`** *(memorija)* | `LOAD R1, [40]` | Čita 1 bajt sa memorijske adrese `40` i upisuje ga u `R1`. |
| **`STORE`** | `STORE R1, [40]` | Upisuje sadržaj registra `R1` na memorijsku adresu `40`. |
| **`MOVE`** | `MOVE R2, R1` | Kopira vrednost iz registra `R1` u registar `R2`. |
| **`ADDI`** | `ADDI R3, R1, R2` | Sabira cele brojeve u `R1` i `R2` (komplement dvojke) i upisuje u `R3`. |
| **`ADDF`** | `ADDF R3, R1, R2` | Sabira brojeve u pokretnom zarezu (*floating-point*) iz `R1` i `R2` i upisuje u `R3`. |
| **`OR` / `AND` / `XOR`** | `AND R3, R1, R2` | Izvršava logičke operacije bit-po-bit nad sadržajem registara `R1` i `R2`. |
| **`ROR`** | `ROR R1, 2` | Rotira bitove u registru `R1` udesno za zadati broj mesta (ovde 2). |
| **`JMP`** | `JMP LABELA` | Bezuslovni skok na zadatu labelu (menja vrednost registra `PC`). |
| **`JMPEQ`** | `JMPEQ R1=R0, LABELA` | Uslovni skok na labelu ako je vrednost u `R1` jednaka vrednosti u `R0`. |
| **`HALT`** | `HALT` | Zaustavlja rad procesora i označava kraj izvršavanja programa. |

*(Napomena: U zavisnosti od verzije simulatora, memorijske adrese u instrukcijama `LOAD` i `STORE` se pišu sa uglastim zagradama `[40]` ili bez njih).*

---

## 4. Primer jednostavnog programa

```asm
; Program: Sabiranje dva broja i upis rezultata u memoriju
; Autor: Student

        LOAD R0, 00      ; Postavljanje nule u R0 (referentni registar)
        LOAD R1, 0A      ; Ucitavanje prvog broja (0x0A = 10) u R1
        LOAD R2, 05      ; Ucitavanje drugog broja (0x05 = 5) u R2
        ADDI R3, R1, R2  ; Sabiranje R1 i R2, rezultat (0x0F = 15) ide u R3
        STORE R3, [30]   ; Upis rezultata iz R3 na memorijsku adresu 30
        HALT             ; Zaustavljanje programa
```

---

## 5. Dobre prakse za rad i čuvanje koda na GitHub-u

* **Format fajlova:** Asemblerske programe čuvati kao obične tekstualne fajlove sa ekstenzijom `.asm` (npr. `zadatak_01.asm`). GitHub automatski prepoznaje ovu ekstenziju i primenjuje bojenje sintakse (*syntax highlighting*).
* **Kodiranje karaktera:** Koristiti isključivo standardne ASCII karaktere (bez slova `č, ć, ž, š, đ` čak i u komentarima), jer starije verzije simulatora mogu prijaviti grešku prilikom učitavanja fajla.
* **Učitavanje u simulator:** Umesto ručnog prekucavanja, `.asm` fajl se u SimpSim-u može direktno otvoriti putem opcije **File -> Open**, nakon čega je potrebno kliknuti na **Asm**, a zatim na **Run** ili **Step**.