# Multiplekser 8-u-1 / 8-to-1 Multiplexer

## Srpski

Multiplekser 8-u-1 ima osam jednobitnih informacijskih ulaza (`D0`–`D7`), tri kontrolna (selekciona) bita i jedan izlaz. Selekcija `000` bira `D0`, a `111` bira `D7`; izabrani bit se prosleđuje na izlaz.

Prema zadatku, osam informacijskih ulaza povezuje se redom sa po četiri BCD bita poslednje dve cifre indeksa. Tri kontrolna bita su tri bita najveće težine BCD zapisa treće cifre zdesna. Ta kombinacija bira jedan od osam informacijskih bitova.

**Primer za indeks `21126`:** poslednje dve cifre su `2` i `6`, pa je niz ulaza `0010 0110`. Treća cifra zdesna je `1`; njen BCD zapis je `0001`, a tri bita najveće težine su `000`. Bira se prvi ulaz (`D0`), čija je vrednost `0`, pa je izlaz `0`.

## English

An 8-to-1 multiplexer has eight one-bit data inputs (`D0`–`D7`), three control (select) bits, and one output. Select value `000` chooses `D0`, while `111` chooses `D7`; the selected bit is routed to the output.

For this exercise, connect the eight data inputs in order to the four BCD bits of each of the last two index digits. The three control bits are the three most significant bits of the BCD representation of the third digit from the right. This combination selects one of the eight data bits.

**Example for index `21126`:** the last two digits are `2` and `6`, giving the input sequence `0010 0110`. The third digit from the right is `1`; its BCD representation is `0001`, whose three most significant bits are `000`. The first input (`D0`) is selected; its value is `0`, so the output is `0`.
