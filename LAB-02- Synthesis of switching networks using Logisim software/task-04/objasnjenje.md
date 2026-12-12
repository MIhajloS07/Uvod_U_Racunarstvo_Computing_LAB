# Brojač po modulu 4 (Modulo-4 Up Counter) — Princip rada i realizacija / Principle of Operation and Implementation

## 🇷🇸 Srpski jezik

### 1. Cilj zadatka

Realizovati i objasniti rad **brojača po modulu 4** koji broji unapred kroz sekvencu $0, 1, 2, 3, 0, 1, 2, 3, 0, \dots$ (odnosno binarno $00 \to 01 \to 10 \to 11 \to 00$) korišćenjem dva **JK flip-flopa** i zajedničkog taktnog signala (`clk`) u simulacionom okruženju Logisim.

### 2. Princip rada brojača po modulu 4

Brojač po modulu 4 ima $n = 2$ flip-flopa, što mu omogućava ukupno $2^2 = 4$ različita stanja ($0, 1, 2, 3$ u dekadnom, odnosno $00, 01, 10, 11$ u binarnom sistemu). Pošto oba flip-flopa dobijaju isti taktni signal (`clk`), u pitanju je **sinhroni brojač**.

* **Prvi flip-flop (bit najmanje težine — LSB, $Q_0$):** Ulazi $J_0$ i $K_0$ su spojeni zajedno i vezani na kontrolni ulaz (`pin`). Kada je `pin = 1` (omogućeno brojanje), na svakom aktivnom taktnom impulsu važi $J_0 = 1$ i $K_0 = 1$, pa $Q_0$ menja stanje (*toggle*: $0 \to 1 \to 0 \to 1$).
* **Drugi flip-flop (bit veće težine — MSB, $Q_1$):** Ulazi $J_1$ i $K_1$ su spojeni na izlaz prvog flip-flopa ($J_1 = K_1 = Q_0$). Zbog toga drugi flip-flop menja stanje (*toggle*) samo na onom taktnom impulsu kada je $Q_0 = 1$, dok pamti prethodno stanje (*hold*) kada je $Q_0 = 0$.

#### Tablica prelaza stanja

| Trenutno stanje ($Q_1 Q_0$) | Dekadno | Pobuda 1. FF ($J_0, K_0$) | Pobuda 2. FF ($J_1, K_1 = Q_0$) | Naredno stanje ($Q_1^+ Q_0^+$) | Dekadno |
| :---: | :---: | :---: | :---: | :---: | :---: |
| `0 0` | $0$ | `1, 1` (*toggle*) | `0, 0` (*hold*) | `0 1` | $1$ |
| `0 1` | $1$ | `1, 1` (*toggle*) | `1, 1` (*toggle*) | `1 0` | $2$ |
| `1 0` | $2$ | `1, 1` (*toggle*) | `0, 0` (*hold*) | `1 1` | $3$ |
| `1 1` | $3$ | `1, 1` (*toggle*) | `1, 1` (*toggle*) | `0 0` | $0$ |

### 3. Realizacija i simulacija u Logisimu

1. **Ulazni signali:**
   * `clk` dovodi zajednički taktni signal na oba JK flip-flopa.
   * `pin` (postavljen na `1`) dovodi logičku jedinicu na ulaze $J_0$ i $K_0$ prvog flip-flopa i aktivira brojanje.

2. **Međusobna veza flip-flopova:**
   * Izlaz $Q_0$ prvog (levog) flip-flopa vodi na ulaze $J_1$ i $K_1$ drugog (desnog) flip-flopa.

3. **Izlazi i provera rada:**
   * Dva desna izlazna indikatora prate stanja izlaza $Q$ prvog flip-flopa ($Q_0$, bit manje težine — LSB) i drugog flip-flopa ($Q_1$, bit veće težine — MSB).
   * Pošto su kola u ovoj simulaciji osetljiva na nivo (ne na ivicu), pri držanju `pin = 1` potrebno je davati kratke taktne impulse (`clk`: `0 -> 1 -> 0`) i pratiti niz `00 -> 01 -> 10 -> 11 -> 00`.

---

## 🇬🇧 English Language

### 1. Task Objective

Implement and explain the operation of a **modulo-4 up counter** counting forward through the sequence $0, 1, 2, 3, 0, 1, 2, 3, 0, \dots$ (binary $00 \to 01 \to 10 \to 11 \to 00$) using two **JK flip-flops** and a common clock signal (`clk`) in Logisim.

### 2. Principle of Operation

A modulo-4 counter consists of $n = 2$ flip-flops, providing $2^2 = 4$ distinct states ($0, 1, 2, 3$ in decimal, or $00, 01, 10, 11$ in binary). Because both flip-flops share the same clock signal (`clk`), the circuit operates as a **synchronous counter**.

* **First flip-flop (Least Significant Bit — LSB, $Q_0$):** Inputs $J_0$ and $K_0$ are tied together to the control input (`pin`). When `pin = 1` (counting enabled), $J_0 = 1$ and $K_0 = 1$ on every active clock pulse, causing $Q_0$ to **toggle** ($0 \to 1 \to 0 \to 1$).
* **Second flip-flop (Most Significant Bit — MSB, $Q_1$):** Inputs $J_1$ and $K_1$ are connected to the output of the first flip-flop ($J_1 = K_1 = Q_0$). As a result, $Q_1$ **toggles** only on a clock pulse when $Q_0 = 1$, and **holds** its previous value when $Q_0 = 0$.

#### State Transition Table

| Current State ($Q_1 Q_0$) | Decimal | 1st FF Inputs ($J_0, K_0$) | 2nd FF Inputs ($J_1, K_1 = Q_0$) | Next State ($Q_1^+ Q_0^+$) | Decimal |
| :---: | :---: | :---: | :---: | :---: | :---: |
| `0 0` | $0$ | `1, 1` (*toggle*) | `0, 0` (*hold*) | `0 1` | $1$ |
| `0 1` | $1$ | `1, 1` (*toggle*) | `1, 1` (*toggle*) | `1 0` | $2$ |
| `1 0` | $2$ | `1, 1` (*toggle*) | `0, 0` (*hold*) | `1 1` | $3$ |
| `1 1` | $3$ | `1, 1` (*toggle*) | `1, 1` (*toggle*) | `0 0` | $0$ |

### 3. Implementation and Simulation in Logisim

1. **Input Signals:**
   * `clk` provides the common clock signal to both JK flip-flops.
   * `pin` (set to `1`) supplies logic `1` to $J_0$ and $K_0$ of the first flip-flop to enable counting.

2. **Inter-Stage Connection:**
   * The $Q_0$ output of the first (left) flip-flop drives the $J_1$ and $K_1$ inputs of the second (right) flip-flop.

3. **Outputs and Verification:**
   * The two output indicators on the right display the $Q$ outputs of the first flip-flop ($Q_0$, LSB) and the second flip-flop ($Q_1$, MSB).
   * Because the simulated flip-flops respond to clock levels rather than strict edges, keep `pin = 1` and apply brief clock pulses (`clk`: `0 -> 1 -> 0`) step by step to observe the sequence `00 -> 01 -> 10 -> 11 -> 00`.