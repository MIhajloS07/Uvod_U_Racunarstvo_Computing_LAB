# T Flip-Flop — Princip rada i realizacija / Principle of Operation and Implementation

---

## 🇷🇸 Srpski jezik

### 1. Uvod i princip rada T flip-flopa

**T flip-flop** (engl. *Toggle flip-flop*) je sinhrono sekvencijalno logičko kolo koje ima jedan informacioni ulaz ($T$), jedan taktni ulaz ($CLK$) i dva komplementarna izlaza ($Q$ i $\overline{Q}$). Njegova osnovna uloga je da pri aktivnom taktnom signalu menja (invertuje) svoje izlazno stanje kada je ulaz $T = 1$, odnosno da pamti prethodno stanje kada je $T = 0$.

Karakteristična jednačina T flip-flopa glasi:

$$Q_{n+1} = T \oplus Q_n = T\overline{Q_n} + \overline{T}Q_n$$

#### Tablica istinitosti (prelaza)

| Takt ($CLK$) | Ulaz ($T$) | Trenutno stanje ($Q_n$) | Naredno stanje ($Q_{n+1}$) | Režim rada |
| :---: | :---: | :---: | :---: | :--- |
| $0$ | $X$ | $Q_n$ | $Q_n$ | Pamćenje (neaktivan takt) |
| $1$ | $0$ | $0$ | $0$ | Pamćenje ($Q_{n+1} = Q_n$) |
| $1$ | $0$ | $1$ | $1$ | Pamćenje ($Q_{n+1} = Q_n$) |
| $1$ | $1$ | $0$ | $1$ | Komplementiranje / Toggle ($Q_{n+1} = \overline{Q_n}$) |
| $1$ | $1$ | $1$ | $0$ | Komplementiranje / Toggle ($Q_{n+1} = \overline{Q_n}$) |

---

### 2. Realizacija pomoću I (AND), ILI (OR) i NE (NOT) kola

Kolo je realizovano kao sinhroni SR leč sa povratnom spregom sa izlaza na ulaze:

1. **Ulazna upravljačka mreža (dva troulazna I / AND kola):**
   * **Gornje I kolo (1):** Formira signal za resetovanje ($R$) povezivanjem ulaza $T$, takta $CLK$ i izlaza $Q$:
     $$R = T \cdot CLK \cdot Q$$
   * **Donje I kolo (2):** Formira signal za setovanje ($S$) povezivanjem ulaza $T$, takta $CLK$ i komplementarnog izlaza $\overline{Q}$:
     $$S = T \cdot CLK \cdot \overline{Q}$$

2. **Izlazna memorijska ćelija (dva unakrsno spregnuta NILI / NOR kola, tj. ILI + NE):**
   * Svako NILI kolo sastoji se od jednog **ILI (OR)** kola na čijem je izlazu vezano **NE (NOT)** kolo.
   * **Gornje NILI kolo (3):** Daje izlaz $Q = \overline{R + \overline{Q}}$.
   * **Donje NILI kolo (4):** Daje komplementarni izlaz $\overline{Q} = \overline{S + Q}$.

---

### 3. Objašnjenje rada realizovanog kola po stanjima

1. **Kada je $CLK = 0$ (neaktivan takt):**
   * Bez obzira na vrednost ulaza $T$, oba troulazna I kola na jednom od ulaza imaju logičku nulu ($0$), pa su njihovi izlazi $R = 0$ i $S = 0$.
   * Unakrsno spregnuta NILI (ILI + NE) kola zadržavaju prethodno upisano stanje na izlazima $Q$ i $\overline{Q}$.

2. **Kada je $CLK = 1$ i $T = 0$ (režim pamćenja):**
   * Pošto je $T = 0$, izlazi oba I kola ponovo ostaju na logičkoj nuli ($R = 0, S = 0$).
   * Stanje na izlazima $Q$ i $\overline{Q}$ ostaje nepromenjeno.

3. **Kada je $CLK = 1$ i $T = 1$ (režim komplementiranja / *toggle*):**
   * **Ako je trenutno stanje $Q = 0$ ($\overline{Q} = 1$):**
     * Gornje I kolo ima ulaze $(1, 1, 0) \implies R = 0$.
     * Donje I kolo ima ulaze $(1, 1, 1) \implies S = 1$.
     * Signal $S = 1$ na ulazu donjeg NILI kola postavlja njegov izlaz na $\overline{Q} = 0$.
     * Povratna veza $\overline{Q} = 0$ dolazi na ulaz gornjeg NILI kola (gde je $R = 0$), čime izlaz prelazi u stanje $Q = 1$.
   * **Ako je trenutno stanje $Q = 1$ ($\overline{Q} = 0$):**
     * Gornje I kolo ima ulaze $(1, 1, 1) \implies R = 1$.
     * Donje I kolo ima ulaze $(1, 1, 0) \implies S = 0$.
     * Signal $R = 1$ na ulazu gornjeg NILI kola resetuje izlaz na $Q = 0$.
     * Povratna veza $Q = 0$ dolazi na ulaz donjeg NILI kola (gde je $S = 0$), pa komplementarni izlaz prelazi u $\overline{Q} = 1$.

> **Napomena za simulaciju (Logisim):** Pošto je ovo kolo nivoom osetljivo, kada su istovremeno $T = 1$ i $CLK = 1$, signal neprekidno kruži kroz povratnu spregu i izaziva oscilovanje (*Oscillation apparent*). Zbog toga se u simulaciji takt zadaje kratkim impulsom ($CLK: 0 \rightarrow 1 \rightarrow 0$), dok se u praksi ovaj problem rešava korišćenjem Master-Slave strukture ili okidanjem na ivicu takta (*edge-triggered*).

---

## 🇬🇧 English Language

### 1. Introduction and Principle of Operation

A **T flip-flop** (*Toggle flip-flop*) is a synchronous sequential logic circuit with one data input ($T$), one clock input ($CLK$), and two complementary outputs ($Q$ and $\overline{Q}$). Its primary function is to invert (toggle) its output state on an active clock signal when $T = 1$, or hold (memorize) its current state when $T = 0$.

The characteristic equation of the T flip-flop is:

$$Q_{n+1} = T \oplus Q_n = T\overline{Q_n} + \overline{T}Q_n$$

#### Truth (State Transition) Table

| Clock ($CLK$) | Input ($T$) | Current State ($Q_n$) | Next State ($Q_{n+1}$) | Operating Mode |
| :---: | :---: | :---: | :---: | :--- |
| $0$ | $X$ | $Q_n$ | $Q_n$ | Hold / Memory (inactive clock) |
| $1$ | $0$ | $0$ | $0$ | Hold / Memory ($Q_{n+1} = Q_n$) |
| $1$ | $0$ | $1$ | $1$ | Hold / Memory ($Q_{n+1} = Q_n$) |
| $1$ | $1$ | $0$ | $1$ | Toggle ($Q_{n+1} = \overline{Q_n}$) |
| $1$ | $1$ | $1$ | $0$ | Toggle ($Q_{n+1} = \overline{Q_n}$) |

---

### 2. Implementation Using AND, OR, and NOT Gates

The circuit is implemented as a gated SR latch with feedback connections from the outputs back to the input gates:

1. **Input Steering Network (two 3-input AND gates):**
   * **Upper AND gate (1):** Generates the Reset signal ($R$) by combining input $T$, clock $CLK$, and output $Q$:
     $$R = T \cdot CLK \cdot Q$$
   * **Lower AND gate (2):** Generates the Set signal ($S$) by combining input $T$, clock $CLK$, and complementary output $\overline{Q}$:
     $$S = T \cdot CLK \cdot \overline{Q}$$

2. **Output Memory Cell (two cross-coupled NOR gates, i.e., OR + NOT):**
   * Each NOR gate consists of an **OR** gate followed by a **NOT** gate at its output.
   * **Upper NOR gate (3):** Produces output $Q = \overline{R + \overline{Q}}$.
   * **Lower NOR gate (4):** Produces complementary output $\overline{Q} = \overline{S + Q}$.

---

### 3. Step-by-Step Circuit Operation Analysis

1. **When $CLK = 0$ (Inactive Clock):**
   * Regardless of the value at input $T$, both 3-input AND gates receive a logic `0` from the clock line, forcing their outputs to $R = 0$ and $S = 0$.
   * The cross-coupled NOR (OR + NOT) latch retains its previously stored state at $Q$ and $\overline{Q}$.

2. **When $CLK = 1$ and $T = 0$ (Hold / Memory Mode):**
   * Since $T = 0$, the outputs of both AND gates remain at logic `0` ($R = 0, S = 0$).
   * The outputs $Q$ and $\overline{Q}$ remain unchanged.

3. **When $CLK = 1$ and $T = 1$ (Toggle Mode):**
   * **Case A — Current state is $Q = 0$ ($\overline{Q} = 1$):**
     * Upper AND gate receives $(1, 1, 0) \implies R = 0$.
     * Lower AND gate receives $(1, 1, 1) \implies S = 1$.
     * Signal $S = 1$ drives the lower NOR gate output to $\overline{Q} = 0$.
     * This $\overline{Q} = 0$ feedback signal feeds into the upper NOR gate (alongside $R = 0$), switching the main output to $Q = 1$.
   * **Case B — Current state is $Q = 1$ ($\overline{Q} = 0$):**
     * Upper AND gate receives $(1, 1, 1) \implies R = 1$.
     * Lower AND gate receives $(1, 1, 0) \implies S = 0$.
     * Signal $R = 1$ drives the upper NOR gate output to $Q = 0$.
     * This $Q = 0$ feedback signal feeds into the lower NOR gate (alongside $S = 0$), switching the complementary output to $\overline{Q} = 1$.

> **Simulation Note (Logisim):** Because this implementation is level-sensitive, holding both $T = 1$ and $CLK = 1$ simultaneously causes the signal to continuously loop through the feedback path, resulting in a race-around condition (*Oscillation apparent*). In simulation, apply a brief clock pulse ($CLK: 0 \rightarrow 1 \rightarrow 0$); in practical hardware, this is resolved using a Master-Slave configuration or an edge-triggered design.