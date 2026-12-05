# Napomena za izradu laboratorijske vežbe

Ova laboratorijska vežba predstavlja uvod u logičko projektovanje uz pomoć različitih modula (**kombinacionih i sekvencijalnih**), **registara** i **osnovnih i izvedenih logičkih funkcija**.

Vecina zadataka je koncipirano tako da se ulazni bitovi na module postavljaju na osnovu vašeg **broja indeksa**. U priloženim rešenjima vežbe su urađene na osnovu konkretnog primera broja indeksa — kada učitate vežbu, potrebno je da prilagodite ulazne bitove prema sopstvenom broju indeksa.

---

## Primer rada sa brojem indeksa

Pretpostavimo da je broj indeksa **`21126`**. Svaka cifra u **8421 BCD kodu** predstavlja se kao 4-bitna binarna vrednost, gde težine bitova sleva nadesno iznose **8, 4, 2 i 1**:

* Poslednja cifra indeksa `21126` je **`6`**.
* U 4-bitnom zapisu u 8421 kodu cifra `6` glasi **`0110`** ($0\cdot 8 + 1\cdot 4 + 1\cdot 2 + 0\cdot 1 = 6$).
* **Bit najveće težine (MSB)** je prvi bit sleva (težina `8`), što je u ovom slučaju **`0`**.
* **Bit najmanje težine (LSB)** je poslednji bit zdesna (težina `1`), što je u ovom slučaju **`0`**.

---

## Kako da podesite ulaze i proverite izlaz u Logisim-u

1. Otvorite šemu / modul u **Logisim**-u.
2. Odredite potrebne bitove na osnovu vašeg broja indeksa i pravila zadatka.
3. Izaberite alatku **Hand pointer** (ruka) i klikom promenite stanja ulaznih pinova na modulu.
4. Očitajte dobijeni izlaz modula i prijavite rezultat asistentu.
