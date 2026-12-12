# SR Flip-Flop — Princip rada i realizacija / Principle of Operation and Implementation

## 🇷🇸 Srpski jezik

### 1. Cilj zadatka
Proučiti rad **SR flip-flopa** (*Set-Reset flip-flop*), realizovati ga pomoću osnovnih logičkih kola (**I / AND**, **ILI / OR**, **NE / NOT**, odnosno ekvivalentnih **NI / NAND** kola) i objasniti rad realizovanog sekvencijalnog kola.

### 2. Princip rada SR flip-flopa
**SR flip-flop** je osnovno bistabilno sekvencijalno logičko kolo sa dva informaciona ulaza — **S** (*Set* — postavljanje na `1`) i **R** (*Reset* — brisanje na `0`), taktnim ulazom (**Clock Pulse / CLK**) i dva komplementarna izlaza ($Q_n$ i $\overline{Q_n}$).

Karakteristična jednačina SR flip-flopa glasi:

$$Q_{n+1} = S + \overline{R}Q_n, \quad \text{uz ograničenje } S \cdot R = 0$$

#### Tablica stanja

| Takt ($CLK$) | Ulaz $S$ | Ulaz $R$ | Trenutno stanje ($Q_n$) | Naredno stanje ($Q_{n+1}$) | Režim rada |
| :---: | :---: | :---: | :---: | :---: | :--- |
| `0` | $X$ | $X$ | $Q_n$ | $Q_n$ | Pamćenje (neaktivan takt) |
| `1` | `0` | `0` | $Q_n$ | $Q_n$ | Pamćenje (*Hold*) |
| `1` | `0` | `1` | $Q_n$ | `0` | Resetovanje (*Reset*) |
| `1` | `1` | `0` | $Q_n$ | `1` | Postavljanje (*Set*) |
| `1` | `1` | `1` | $Q_n$ | $?$ | Zabranjeno / nedefinisano stanje |

### 3. Realizacija pomoću I (AND), ILI (OR) i NE (NOT) kola
Realizovani sinhroni SR flip-flop sastoji se iz dva stepena realizovana pomoću četiri **NI (NAND)** kola (gde svako NI kolo predstavlja kombinaciju jednog **I (AND)** kola i jednog **NE (NOT)** kola na njegovom izlazu):

1. **Ulazni upravljački stepen (dva dvoulazna NI / NAND kola):**
   * **Gornje ulazno kolo:** Prima signale $S$ i $CLK$, pa daje izlaz $\overline{S \cdot CLK}$.
   * **Donje ulazno kolo:** Prima signale $R$ i $CLK$, pa daje izlaz $\overline{R \cdot CLK}$.
2. **Izlazna memorijska ćelija (dva unakrsno spregnuta NI / NAND kola):**
   * **Gornje izlazno kolo:** Formira izlaz $Q_n$ na osnovu gornjeg ulaznog signala i povratne veze sa $\overline{Q_n}$.
   * **Donje izlazno kolo:** Formira komplementarni izlaz $\overline{Q_n}$ na osnovu donjeg ulaznog signala i povratne veze sa $Q_n$.

### 4. Objašnjenje rada realizovanog kola
1. **Kada je $CLK = 0$ (neaktivan takt):**
   * Izlazi oba ulazna NI kola su jednaki logičkoj jedinici (`1`), bez obzira na vrednosti ulaza $S$ i $R$.
   * Unakrsno spregnuta izlazna kola zadržavaju prethodno upisano stanje ($Q_{n+1} = Q_n$).
2. **Kada je $CLK = 1$ i $S = 0, R = 0$ (režim pamćenja):**
   * Izlazi oba ulazna NI kola ponovo ostaju na `1`, pa kolo čuva postojeće stanje na izlazima $Q_n$ i $\overline{Q_n}$.
3. **Kada je $CLK = 1$ i $S = 1, R = 0$ (postavljanje / *Set*):**
   * Gornje ulazno NI kolo daje `0`, što postavlja izlaz gornjeg izlaznog kola na $Q_n = 1$.
   * Povratna sprega šalje $Q_n = 1$ na donje izlazno kolo (gde je drugi ulaz `1`), pa ono daje $\overline{Q_n} = 0$.
4. **Kada je $CLK = 1$ i $S = 0, R = 1$ (resetovanje / *Reset*):**
   * Donje ulazno NI kolo daje `0`, što postavlja izlaz donjeg izlaznog kola na $\overline{Q_n} = 1$.
   * Povratna sprega šalje $\overline{Q_n} = 1$ na gornje izlazno kolo (gde je drugi ulaz `1`), pa ono prelazi u stanje $Q_n = 0$.
5. **Kada je $CLK = 1$ i $S = 1, R = 1$ (zabranjeno stanje):**
   * Oba ulazna NI kola daju `0`, što prisiljava oba izlaza ($Q_n$ i $\overline{Q_n}$) da istovremeno budu `1` (čime prestaju da budu komplementarni), a nakon povratka takta na `0` naredno stanje postaje nepredvidivo.

---

## 🇬🇧 English Language

### 1. Task Objective
Study the operation of an **SR flip-flop** (*Set-Reset flip-flop*), implement it using basic logic gates (**AND**, **OR**, **NOT**, or equivalent **NAND** gates), and explain how the implemented sequential circuit works.

### 2. Principle of Operation
An **SR flip-flop** is a fundamental bistable sequential logic circuit with two data inputs — **S** (*Set* to `1`) and **R** (*Reset* to `0`), a clock input (**Clock Pulse / CLK**), and two complementary outputs ($Q_n$ and $\overline{Q_n}$).

Its characteristic equation is:

$$Q_{n+1} = S + \overline{R}Q_n, \quad \text{subject to } S \cdot R = 0$$

#### State Table

| Clock ($CLK$) | Input $S$ | Input $R$ | Current State ($Q_n$) | Next State ($Q_{n+1}$) | Operating Mode |
| :---: | :---: | :---: | :---: | :---: | :--- |
| `0` | $X$ | $X$ | $Q_n$ | $Q_n$ | Hold (inactive clock) |
| `1` | `0` | `0` | $Q_n$ | $Q_n$ | Hold / Memory |
| `1` | `0` | `1` | $Q_n$ | `0` | Reset |
| `1` | `1` | `0` | $Q_n$ | `1` | Set |
| `1` | `1` | `1` | $Q_n$ | $?$ | Invalid / Forbidden state |

### 3. Implementation Using AND, OR, and NOT Gates
The implemented synchronous SR flip-flop consists of two stages built from four **NAND** gates (where each NAND gate is equivalent to an **AND** gate followed by a **NOT** gate):

1. **Input Steering Stage (two 2-input NAND gates):**
   * **Upper input gate:** Combines $S$ and $CLK$ to produce $\overline{S \cdot CLK}$.
   * **Lower input gate:** Combines $R$ and $CLK$ to produce $\overline{R \cdot CLK}$.
2. **Output Memory Cell (two cross-coupled NAND gates):**
   * **Upper output gate:** Produces $Q_n$ using the upper steering signal and feedback from $\overline{Q_n}$.
   * **Lower output gate:** Produces $\overline{Q_n}$ using the lower steering signal and feedback from $Q_n$.

### 4. Step-by-Step Circuit Operation
1. **When $CLK = 0$ (Inactive Clock):**
   * Both input NAND gates output logic `1` regardless of $S$ and $R$, keeping the cross-coupled latch in its previous state ($Q_{n+1} = Q_n$).
2. **When $CLK = 1$ and $S = 0, R = 0$ (Hold Mode):**
   * Both input NAND gates remain at logic `1`, preserving the stored values of $Q_n$ and $\overline{Q_n}$.
3. **When $CLK = 1$ and $S = 1, R = 0$ (Set Mode):**
   * The upper input NAND gate outputs `0`, forcing the upper output gate to $Q_n = 1$, while feedback drives the lower output gate to $\overline{Q_n} = 0$.
4. **When $CLK = 1$ and $S = 0, R = 1$ (Reset Mode):**
   * The lower input NAND gate outputs `0`, forcing the lower output gate to $\overline{Q_n} = 1$, while feedback drives the upper output gate to $Q_n = 0$.
5. **When $CLK = 1$ and $S = 1, R = 1$ (Forbidden / Invalid State):**
   * Both input NAND gates output `0`, forcing both $Q_n$ and $\overline{Q_n}$ to `1` simultaneously (violating complementarity) and leaving an unpredictable state once the clock returns to `0`.