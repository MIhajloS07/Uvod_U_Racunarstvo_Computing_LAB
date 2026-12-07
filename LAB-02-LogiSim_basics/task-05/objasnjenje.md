# Brojač po modulu 8 koji broji unazad — Logisim / Modulo-8 Down Counter

---

## Srpski (SR)

### 1. Cilj zadatka
Realizovati i objasniti rad sinhronog 3-bitnog brojača po modulu 8 koji broji unazad kroz stanja:
`7 -> 6 -> 5 -> 4 -> 3 -> 2 -> 1 -> 0 -> 7 -> ...` (u binarnom zapisu `Q2 Q1 Q0`: `111 -> 110 -> 101 -> 100 -> 011 -> 010 -> 001 -> 000 -> 111`, gde je $Q_2$ najznačajniji bit — MSB, a $Q_0$ najmanje značajan bit — LSB).

> **Napomena o nizovima:** Potpuni niz po modulu 8 ima svih 8 stanja od `7` (`111`) do `0` (`000`), nakon čega se ciklično vraća na `7` (`111`). Ako zadatak u belešci navodi kraći zapis (`7, 6, 5, 4, 3, 2, 1, ...`), u punom modulu 8 između `1` (`001`) i ponovnog `7` (`111`) nalazi se i stanje `0` (`000`).

---

### 2. Princip rada i logičke jednačine
Brojač koristi **tri JK flip-flopa** povezana na zajednički taktni signal `clk` (uz korišćenje `Clock` komponente u Logisimu radi stabilnih i predvidivih impulsa) i upravljački/omogućavajući ulaz `pin = 1`.

Kod brojanja **unazad**, bit niže težine menja stanje kada prelazi sa `0` na `1` (odnosno kada je prethodno stanje tog bita bilo `0`, što odgovara komplementu $\overline{Q}$):

* **Prvi flip-flop ($Q_0$, LSB):**
  $$J_0 = K_0 = \text{pin} = 1$$
  Menja stanje ($0 \leftrightarrow 1$) pri svakom aktivnom taktnom impulsu dok je `pin = 1`.

* **Drugi flip-flop ($Q_1$):**
  $$J_1 = K_1 = \overline{Q_0}$$
  Menja stanje samo kada je prethodna vrednost $Q_0 = 0$ (odnosno kada je komplementarni signal $\overline{Q_0} = 1$).

* **Treći flip-flop ($Q_2$, MSB):**
  $$J_2 = K_2 = \overline{Q_1} \cdot \overline{Q_0}$$
  Menja stanje samo kada su oba niža bita jednaka `0` ($Q_1 = 0$ i $Q_0 = 0$, odnosno kada izlaz `AND` kapije sa ulazima $\overline{Q_1}$ i $\overline{Q_0}$ daje `1`).

---

### 3. Povezivanje u Logisimu
1. **Taktni signal (`clk`):** Koristi `Clock` komponentu povezanu na taktni ulaz sva tri JK flip-flopa.
2. **Omogućavanje (`pin`):** Postavi ulaz `pin` na `1` i poveži ga na `J0` i `K0` prvog flip-flopa.
3. **Pobuda drugog flip-flopa ($Q_1$):** Invertuj izlaz prvog flip-flopa ($\overline{Q_0}$, preko `NOT` kapije ili komplementarnog izlaza) i dovedi ga na `J1` i `K1`.
4. **Pobuda trećeg flip-flopa ($Q_2$):** Dovedi $\overline{Q_0}$ i $\overline{Q_1}$ na ulaze `AND` kapije, a izlaz `AND` kapije spoji na `J2` i `K2`.
5. **Izlazi (`Q2`, `Q1`, `Q0`):** Izlaze `Q` sva tri flip-flopa vodi direktno na indikatore `Q0`, `Q1` i `Q2` (bez `NOT` kapija na samim indikatorima), a broj čitaj kao `Q2 Q1 Q0`.

---

### 4. Tabela stanja i prelaza (brojanje unazad)

| Korak | Trenutno stanje `(Q2 Q1 Q0)` | Dekadno | `J2=K2` ($\overline{Q_1}\overline{Q_0}$) | `J1=K1` ($\overline{Q_0}$) | `J0=K0` | Sledeće stanje `(Q2+ Q1+ Q0+)` |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 1 | `111` | 7 | 0 | 0 | 1 | `110` (6) |
| 2 | `110` | 6 | 0 | 1 | 1 | `101` (5) |
| 3 | `101` | 5 | 0 | 0 | 1 | `100` (4) |
| 4 | `100` | 4 | 1 | 1 | 1 | `011` (3) |
| 5 | `011` | 3 | 0 | 0 | 1 | `010` (2) |
| 6 | `010` | 2 | 0 | 1 | 1 | `001` (1) |
| 7 | `001` | 1 | 0 | 0 | 1 | `000` (0) |
| 8 | `000` | 0 | 1 | 1 | 1 | `111` (7) |

---
---

## English (EN)

### 1. Objective
Implement and explain the operation of a synchronous 3-bit modulo-8 down counter counting through:
`7 -> 6 -> 5 -> 4 -> 3 -> 2 -> 1 -> 0 -> 7 -> ...` (in binary as `Q2 Q1 Q0`: `111 -> 110 -> 101 -> 100 -> 011 -> 010 -> 001 -> 000 -> 111`, where $Q_2$ is the Most Significant Bit — MSB, and $Q_0$ is the Least Significant Bit — LSB).

> **Note on sequence notation:** A full modulo-8 cycle contains all 8 states from `7` (`111`) down to `0` (`000`) before wrapping back around to `7` (`111`). If a short notation writes `7, 6, 5, 4, 3, 2, 1, ...`, a full modulo-8 counter passes through `0` (`000`) before returning to `7` (`111`).

---

### 2. Operating Principle and Excitation Equations
The counter uses **three JK flip-flops** driven by a shared clock signal `clk` (using a Logisim `Clock` component for clean, controlled transitions) and an enable input `pin = 1`.

In a **down counter**, a higher-order bit toggles when the lower-order bit(s) are in the `0` state (meaning their complemented outputs $\overline{Q}$ are `1`):

* **First flip-flop ($Q_0$, LSB):**
  $$J_0 = K_0 = \text{pin} = 1$$
  Toggles ($0 \leftrightarrow 1$) on each active clock edge while `pin = 1`.

* **Second flip-flop ($Q_1$):**
  $$J_1 = K_1 = \overline{Q_0}$$
  Toggles only when $Q_0 = 0$ (i.e., $\overline{Q_0} = 1$).

* **Third flip-flop ($Q_2$, MSB):**
  $$J_2 = K_2 = \overline{Q_1} \cdot \overline{Q_0}$$
  Toggles only when both lower bits are `0` ($Q_1 = 0$ and $Q_0 = 0$, i.e., when the `AND` gate fed by $\overline{Q_1}$ and $\overline{Q_0}$ outputs `1`).

---

### 3. Logisim Wiring Guide
1. **Clock (`clk`):** Connect a `Clock` component to the clock inputs of all three JK flip-flops.
2. **Enable (`pin`):** Set `pin` to `1` and connect it to `J0` and `K0` of the first flip-flop.
3. **Second flip-flop excitation ($Q_1$):** Connect $\overline{Q_0}$ (via a `NOT` gate or the complemented output) to `J1` and `K1`.
4. **Third flip-flop excitation ($Q_2$):** Feed $\overline{Q_0}$ and $\overline{Q_1}$ into an `AND` gate and connect its output to `J2` and `K2`.
5. **Outputs (`Q2`, `Q1`, `Q0`):** Route the direct `Q` outputs of all three flip-flops to indicators `Q0`, `Q1`, and `Q2` (no `NOT` gates on the output indicators), and read the value as `Q2 Q1 Q0`.

---

### 4. State Transition Table (Down Counting)

| Step | Current State `(Q2 Q1 Q0)` | Decimal | `J2=K2` ($\overline{Q_1}\overline{Q_0}$) | `J1=K1` ($\overline{Q_0}$) | `J0=K0` | Next State `(Q2+ Q1+ Q0+)` |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 1 | `111` | 7 | 0 | 0 | 1 | `110` (6) |
| 2 | `110` | 6 | 0 | 1 | 1 | `101` (5) |
| 3 | `101` | 5 | 0 | 0 | 1 | `100` (4) |
| 4 | `100` | 4 | 1 | 1 | 1 | `011` (3) |
| 5 | `011` | 3 | 0 | 0 | 1 | `010` (2) |
| 6 | `010` | 2 | 0 | 1 | 1 | `001` (1) |
| 7 | `001` | 1 | 0 | 0 | 1 | `000` (0) |
| 8 | `000` | 0 | 1 | 1 | 1 | `111` (7) |