# Zadatak 4 — Indirektno adresiranje i praćenje registra instrukcija (SimpSim)

Rešenje i detaljna analiza izvršavanja asemblerskog programa u **SimpSim (Simple Simulator)** arhitekturi, sa objašnjenjem direktive `db`, indirektnog adresiranja preko registra (`[R1]`) i praćenja registra instrukcija (`IR`) i programskog brojača (`PC`) korak po korak.

---

## Izvorni kod programa

```asm
load R1, 0Ah
load R2, [R1]
load R3, 04d
addi R4, R2, R3
halt
db 1,2,3,4,5
```

---

## Objašnjenje direktive `db 1,2,3,4,5`

Direktiva **`db`** (*Define Byte*) nije izvršna instrukcija procesora, već asemblerska naredba kojom se u radnu memoriju (RAM) unapred upisuju zadati jednobajtni podaci. Svaka od pet prethodnih instrukcija u SimpSim-u zauzima po **2 bajta** (`00h–01h`, `02h–03h`, `04h–05h`, `06h–07h` i `08h–09h`), pa niz od 5 bajtova počinje na adresi **`0Ah`** (red `00`, kolona `..A` u prozoru *Main Memory*).

| Memorijska adresa | Sadržaj u RAM-u (Hex) | Sadržaj u RAM-u (Dec) |
| :---: | :---: | :---: |
| `0Ah` | `01` | `1` |
| `0Bh` | `02` | `2` |
| `0Ch` | `03` | `3` |
| `0Dh` | `04` | `4` |
| `0Eh` | `05` | `5` |

---

## Tok izvršavanja programa korak po korak

* **Korak 1 (`load R1, 0Ah`):** U registar opšte namene `R1` upisuje se heksadecimalna vrednost `0Ah` (dekadno `10`), koja u ovom programu služi kao pokazivač (memorijska adresa) na početak niza podataka.
* **Korak 2 (`load R2, [R1]`):** Koristi se indirektno adresiranje preko registra. Procesor čita adresu `0Ah` iz registra `R1`, pristupa memorijskoj lokaciji `0Ah` u RAM-u (gde se nalazi bajt `01`) i očitani 1-bajtni podatak upisuje u registar `R2`.
* **Korak 3 (`load R3, 04d`):** U registar opšte namene `R3` učitava se neposredna dekadna vrednost `04d` (heksadecimalno `04h`).
* **Korak 4 (`addi R4, R2, R3`):** Sabiraju se sadržaji registara `R2` (`01h`) i `R3` (`04h`), a dobijeni zbir (`05h`) upisuje se u registar `R4`.
* **Korak 5 (`halt`):** Zaustavlja se rad procesora i završava izvršavanje programa.

---

## Praćenje registra instrukcija (`IR`) i programskog brojača (`PC`)

U svakom *Step* ciklusu simulator učitava instrukciju sa adrese na koju pokazuje `PC`, uvećava `PC` za 2 bajta, smešta mašinski kod instrukcije u `IR` i izvršava je.

| Korak (*Step*) | Adresa | Instrukcija | Sadržaj **IR** | Novi **PC** | Izmenjeni registar / stanje |
| :---: | :---: | :--- | :---: | :---: | :--- |
| **Step 1** | `00h` | `load R1, 0Ah` | `210A` | `02h` | `R1 = 0Ah` (`10`) |
| **Step 2** | `02h` | `load R2, [R1]` | `D021` | `04h` | `R2 = 01h` (`1`) |
| **Step 3** | `04h` | `load R3, 04d` | `2304` | `06h` | `R3 = 04h` (`4`) |
| **Step 4** | `06h` | `addi R4, R2, R3` | `5423` | `08h` | `R4 = 05h` (`5`) |
| **Step 5** | `08h` | `halt` | `C000` | `0Ah` | Zaustavljanje programa |

---

## Konačno stanje registara `R1`–`R4`

* **`R1`**: `0Ah` (`10`) — memorijska adresa prvog bajta niza
* **`R2`**: `01h` (`1`) — vrednost učitana indirektno sa memorijske adrese `0Ah`
* **`R3`**: `04h` (`4`) — direktno učitana vrednost
* **`R4`**: `05h` (`5`) — rezultat sabiranja `R2 + R3`