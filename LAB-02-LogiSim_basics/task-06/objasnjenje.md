# Brojač po modulu 10 unapred / Modulo-10 Up Counter

**Zadatak / Task:** Realizovati i objasniti rad brojača po modulu 10 koji broji unapred (0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0, 1, …) / Implement and explain the operation of a modulo-10 up counter (0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0, 1, …).

---

## Objašnjenje na srpskom jeziku

### 1. Realizacija kola
Brojač po modulu 10 (dekadni ili BCD brojač) prolazi kroz ukupno **10 stabilnih stanja** (od `0000` do `1001`, odnosno dekadno od `0` do `9`), pa su za njegovu realizaciju potrebna **4 JK flip-flopa** ($Q_3, Q_2, Q_1, Q_0$, gde je $Q_0$ bit najmanje težine – LSB, a $Q_3$ bit najveće težine – MSB), jer je $2^3 < 10 \le 2^4$.

Svi flip-flopovi rade u režimu promene stanja (*toggle*), tako što su im ulazi spojeni na logičku jedinicu ($J = K = 1$). Kolo je realizovano kao asinhroni brojač sa okidanjem na opadajuću ivicu takta (*falling edge*):
* Glavni taktni signal (`CLK`) dovodi se na taktni ulaz prvog flip-flopa ($Q_0$).
* Izlaz svakog prethodnog flip-flopa vodi se na taktni ulaz sledećeg ($Q_0 \rightarrow \text{CLK}_1$, $Q_1 \rightarrow \text{CLK}_2$, $Q_2 \rightarrow \text{CLK}_3$).
* Za ograničavanje brojanja na modul 10 koristi se dvoulazna **AND** kapija na čije se ulaze dovode izlazi $Q_3$ i $Q_1$, dok je njen izlaz povezan na asinhroni reset ulaz (`CLR` / `0`) sva četiri flip-flopa.

### 2. Princip rada
Na početku je brojač u stanju `0000` (`0`). Sa svakom opadajućom ivicom ulaznog takta `CLK`, izlaz $Q_0$ menja svoje stanje ($0 \leftrightarrow 1$). Kada $Q_0$ pređe sa `1` na `0` (opadajuća ivica), okida sledeći flip-flop ($Q_1$), i tako redom kroz ceo lanac, čime kolo broji binarno unapred od `0000` (`0`) do `1001` (`9`).

Na desetom taktnom impulsu, posle stanja `1001` (`9`), brojač nakratko ulazi u stanje `1010` (`10`), gde su istovremeno aktivni izlazi $Q_3 = 1$ i $Q_1 = 1$. U tom trenutku **AND** kapija daje logičku jedinicu ($Q_3 \cdot Q_1 = 1 \cdot 1 = 1$) na asinhroni `CLR` ulaz svih flip-flopova i trenutno ih vraća u početno stanje `0000` (`0`), nakon čega se ciklus brojanja ponavlja od početka.

### 3. Tablica stanja

| Takt | $Q_3$ | $Q_2$ | $Q_1$ | $Q_0$ | Dekadna vrednost | Reset ($Q_3 \cdot Q_1$) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| 0 | 0 | 0 | 0 | 0 | **0** | 0 |
| 1 | 0 | 0 | 0 | 1 | **1** | 0 |
| 2 | 0 | 0 | 1 | 0 | **2** | 0 |
| 3 | 0 | 0 | 1 | 1 | **3** | 0 |
| 4 | 0 | 1 | 0 | 0 | **4** | 0 |
| 5 | 0 | 1 | 0 | 1 | **5** | 0 |
| 6 | 0 | 1 | 1 | 0 | **6** | 0 |
| 7 | 0 | 1 | 1 | 1 | **7** | 0 |
| 8 | 1 | 0 | 0 | 0 | **8** | 0 |
| 9 | 1 | 0 | 0 | 1 | **9** | 0 |
| 10 (prelaz) | 1 | 0 | 1 | 0 | **10 $\rightarrow$ 0** | **1 (Reset na `0000`)** |

---

## Explanation in English

### 1. Circuit Implementation
A modulo-10 counter (decade or BCD counter) sequences through **10 valid states** (from `0000` to `1001`, i.e., `0` to `9` in decimal). Because $2^3 < 10 \le 2^4$, the circuit requires **4 JK flip-flops** ($Q_3, Q_2, Q_1, Q_0$, where $Q_0$ is the Least Significant Bit – LSB, and $Q_3$ is the Most Significant Bit – MSB).

All flip-flops are configured in *toggle* mode by tying their inputs to logic high ($J = K = 1$). The circuit operates as an asynchronous ripple counter triggered on the **falling edge** of the clock:
* The external clock signal (`CLK`) is applied to the clock input of the first flip-flop ($Q_0$).
* The output of each stage drives the clock input of the next stage ($Q_0 \rightarrow \text{CLK}_1$, $Q_1 \rightarrow \text{CLK}_2$, $Q_2 \rightarrow \text{CLK}_3$).
* To truncate the sequence at modulo 10, a 2-input **AND** gate monitors outputs $Q_3$ and $Q_1$, and its output is connected to the asynchronous clear (`CLR` / `0`) input of all four flip-flops.

### 2. Principle of Operation
Initially, the counter starts at `0000` (`0`). On every falling edge of the input clock `CLK`, $Q_0$ toggles between `0` and `1`. Whenever $Q_0$ transitions from `1` to `0`, it triggers $Q_1$, propagating the count upward in binary from `0000` (`0`) through `1001` (`9`).

On the tenth clock pulse, immediately after `1001` (`9`), the counter momentarily reaches `1010` (`10`), where both $Q_3 = 1$ and $Q_1 = 1$. At that instant, the **AND** gate outputs logic `1` ($Q_3 \cdot Q_1 = 1 \cdot 1 = 1$) to the asynchronous `CLR` pins, immediately resetting all flip-flops back to `0000` (`0`) so the counting cycle repeats.

### 3. State Table

| Clock | $Q_3$ | $Q_2$ | $Q_1$ | $Q_0$ | Decimal Value | Reset ($Q_3 \cdot Q_1$) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| 0 | 0 | 0 | 0 | 0 | **0** | 0 |
| 1 | 0 | 0 | 0 | 1 | **1** | 0 |
| 2 | 0 | 0 | 1 | 0 | **2** | 0 |
| 3 | 0 | 0 | 1 | 1 | **3** | 0 |
| 4 | 0 | 1 | 0 | 0 | **4** | 0 |
| 5 | 0 | 1 | 0 | 1 | **5** | 0 |
| 6 | 0 | 1 | 1 | 0 | **6** | 0 |
| 7 | 0 | 1 | 1 | 1 | **7** | 0 |
| 8 | 1 | 0 | 0 | 0 | **8** | 0 |
| 9 | 1 | 0 | 0 | 1 | **9** | 0 |
| 10 (transient) | 1 | 0 | 1 | 0 | **10 $\rightarrow$ 0** | **1 (Resets to `0000`)** |