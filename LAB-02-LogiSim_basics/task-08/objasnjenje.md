# JK Flip-Flop — Princip rada i realizacija (SR / EN)

---

## Srpski jezik

### 1. Cilj zadatka
Proučiti rad **JK flip-flopa**, realizovati ga korišćenjem osnovnih logičkih kola (**I / AND**, **ILI / OR**, **NE / NOT**, odnosno ekvivalentnih **NI / NAND** i **NILI / NOR** kola) i objasniti njegov rad kroz stanja ulaza, povratne sprege i taktni signal (`CLK`).

### 2. Princip rada JK flip-flopa
**JK flip-flop** je sinhrono sekvencijalno logičko kolo sa dva informaciona ulaza (**J** i **K**) i taktnim ulazom (**CLK**). Za razliku od osnovnog SR flip-flopa koji ima zabranjeno stanje ($S=1, R=1$), JK flip-flop pri kombinaciji $J=1$ i $K=1$ vrši promenu (**toggle**) trenutnog stanja izlaza.

Karakteristična jednačina JK flip-flopa glasi:

$$Q_{n+1} = J\overline{Q_n} + \overline{K}Q_n$$

#### Tablica stanja

| CLK | J | K | $Q_n$ | $Q_{n+1}$ | Režim rada |
| :---: | :---: | :---: | :---: | :---: | :--- |
| `0` | X | X | $Q_n$ | $Q_n$ | Pamćenje (neaktivan takt) |
| `1` | `0` | `0` | $Q_n$ | $Q_n$ | Pamćenje (*Hold*) |
| `1` | `0` | `1` | $Q_n$ | `0` | Resetovanje (*Reset*) |
| `1` | `1` | `0` | $Q_n$ | `1` | Postavljanje (*Set*) |
| `1` | `1` | `1` | `0` | `1` | Komplementiranje (*Toggle*) |
| `1` | `1` | `1` | `1` | `0` | Komplementiranje (*Toggle*) |

### 3. Realizacija i objašnjenje rada kola
Na realizovanoj šemi (sa dva troulazna **NI / NAND** kola na ulazu i dva unakrsno spregnuta **NI / NAND** kola na izlazu, gde se svako NI kolo može predstaviti kao **I + NE**):

* **Kada je `CLK = 0`:** Ulazna kola su neaktivna, pa promene na `J` i `K` ne menjaju izlaze $Q$ i $\overline{Q}$.
* **Kada je `CLK = 1` i `J = 0, K = 0`:** Kolo zadržava postojeće stanje ($Q_{n+1} = Q_n$).
* **Kada je `CLK = 1` i `J = 1, K = 0`:** Izlaz se postavlja na $Q = 1$ ($\overline{Q} = 0$).
* **Kada je `CLK = 1` i `J = 0, K = 1`:** Izlaz se resetuje na $Q = 0$ ($\overline{Q} = 1$).
* **Kada je `CLK = 1` i `J = 1, K = 1`:** Povratne veze sa izlaza usmeravaju signal na odgovarajuću granu tako da se stanje izlaza invertuje ($0 \to 1$ ili $1 \to 0$). U simulatoru je preporučljivo koristiti kratak taktni impuls (`0 -> 1 -> 0`) kako se signal ne bi višestruko obrtao tokom jednog dugog taktnog nivoa.

---

## English

### 1. Task Objective
Study the operation of a **JK flip-flop**, implement it using basic logic gates (**AND**, **OR**, **NOT**, or equivalent **NAND** and **NOR** gates), and explain how it operates across input combinations, feedback paths, and the clock signal (`CLK`).

### 2. Operating Principle of a JK Flip-Flop
A **JK flip-flop** is a synchronous sequential logic circuit with two data inputs (**J** and **K**) and a clock input (**CLK**). Unlike a basic SR flip-flop, which has an invalid/forbidden state ($S=1, R=1$), a JK flip-flop **toggles** its output state when both $J=1$ and $K=1$ are active during an enabled clock.

Its characteristic equation is:

$$Q_{n+1} = J\overline{Q_n} + \overline{K}Q_n$$

#### Truth / State Table

| CLK | J | K | $Q_n$ | $Q_{n+1}$ | Operating Mode |
| :---: | :---: | :---: | :---: | :---: | :--- |
| `0` | X | X | $Q_n$ | $Q_n$ | Hold (inactive clock) |
| `1` | `0` | `0` | $Q_n$ | $Q_n$ | Hold / No change |
| `1` | `0` | `1` | $Q_n$ | `0` | Reset |
| `1` | `1` | `0` | $Q_n$ | `1` | Set |
| `1` | `1` | `1` | `0` | `1` | Toggle |
| `1` | `1` | `1` | `1` | `0` | Toggle |

### 3. Circuit Implementation and Explanation
In the implemented circuit (using two 3-input **NAND** gates on the input stage and two cross-coupled **NAND** gates on the output stage, where each NAND gate can be built from **AND + NOT**):

* **When `CLK = 0`:** The input steering gates are disabled, so changes on `J` and `K` do not affect $Q$ and $\overline{Q}$.
* **When `CLK = 1` and `J = 0, K = 0`:** The flip-flop holds its current state ($Q_{n+1} = Q_n$).
* **When `CLK = 1` and `J = 1, K = 0`:** The output is set to $Q = 1$ ($\overline{Q} = 0$).
* **When `CLK = 1` and `J = 0, K = 1`:** The output is reset to $Q = 0$ ($\overline{Q} = 1$).
* **When `CLK = 1` and `J = 1, K = 1`:** Output feedback paths steer the active signal so the output toggles ($0 \to 1$ or $1 \to 0$). In a simulator, use a short clock pulse (`0 -> 1 -> 0`) to avoid continuous toggling while `CLK = 1`.