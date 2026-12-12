# Multiplekser 4-u-1 / 4-to-1 Multiplexer

## Srpski

Multiplekser 4-u-1 ima četiri jednobitna informacijska ulaza (`D0`–`D3`), dva kontrolna (selekciona) bita i jedan izlaz. Kontrolni bitovi biraju jedan od četiri ulaza: `00` bira `D0`, `01` bira `D1`, `10` bira `D2`, a `11` bira `D3`. Izabrani bit se prosleđuje na izlaz.

Prema zadatku, četiri podatkovna ulaza povezuju se sa četiri bita poslednje cifre indeksa zapisane u 8421 BCD kodu. Kontrolne ulaze čine dva bita najmanje težine iste cifre. Zato rezultat zavisi od cifre vašeg indeksa: prvo pronađite odgovarajući BCD zapis, zatim očitajte bit koji selekcija izabere.

**Primer za indeks `21126`:** poslednja cifra je `6`, čiji je BCD zapis `0110`. Na podatkovne ulaze se redom dovode `0, 1, 1, 0`; dva najmanje značajna bita daju selekciju `10`. Multiplekser bira treći ulaz (`D2`), pa je izlaz `1`. To odgovara vrednostima prikazanim u priloženoj šemi.

## English

A 4-to-1 multiplexer has four one-bit data inputs (`D0`–`D3`), two control (select) bits, and one output. The control bits select one of the four inputs: `00` selects `D0`, `01` selects `D1`, `10` selects `D2`, and `11` selects `D3`. The selected bit is routed to the output.

For this exercise, connect the four data inputs to the four bits of the last index digit in 8421 BCD. The two least significant bits of that same digit drive the select inputs. The result therefore depends on your index digit: write it in BCD, then read the data bit selected by its two least significant bits.

**Example for index `21126`:** the last digit is `6`, whose BCD representation is `0110`. The data inputs receive `0, 1, 1, 0` in order; the two least significant bits give the select value `10`. The multiplexer selects the third input (`D2`), so the output is `1`. This matches the values shown in the supplied circuit.
