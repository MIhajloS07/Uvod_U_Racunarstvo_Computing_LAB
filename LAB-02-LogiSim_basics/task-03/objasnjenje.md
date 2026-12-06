# Demultiplekser 1-u-4 / 1-to-4 Demultiplexer

## Srpski

Demultiplekser 1-u-4 ima jedan jednobitni informacijski ulaz, dva kontrolna (selekciona) bita i četiri izlaza. Kontrolna kombinacija `00` bira `Y0`, `01` bira `Y1`, `10` bira `Y2`, a `11` bira `Y3`. Vrednost informacijskog ulaza prosleđuje se na izabrani izlaz; ostali izlazi su `0`.

Prema zadatku, informacijski ulaz dobija vrednost najznačajnijeg bita poslednje cifre indeksa zapisane u 8421 BCD kodu. Kontrolni ulazi dobijaju dva bita najveće težine BCD zapisa druge cifre zdesna. Demultiplekser šalje ulazni bit na izlaz koji odredi ta kontrolna kombinacija.

**Primer za indeks `21126`:** najznačajniji bit poslednje cifre `6` (`0110`) je `0`, pa je informacijski ulaz `0`. Druga cifra zdesna je `2` (`0010`); njena dva bita najveće težine daju selekciju `00`, koja bira `Y0`. Pošto je ulaz `0`, izabrani izlaz je takođe `0`, kao i ostali izlazi.

## English

A 1-to-4 demultiplexer has one one-bit data input, two control (select) bits, and four outputs. Select value `00` chooses `Y0`, `01` chooses `Y1`, `10` chooses `Y2`, and `11` chooses `Y3`. The data input's value is routed to the selected output; the other outputs are `0`.

For this exercise, the data input is the most significant bit of the last index digit in 8421 BCD. The control inputs are the two most significant bits of the BCD representation of the second digit from the right. The demultiplexer routes the input bit to the output chosen by that control combination.

**Example for index `21126`:** the most significant bit of the last digit `6` (`0110`) is `0`, so the data input is `0`. The second digit from the right is `2` (`0010`); its two most significant bits give select value `00`, which chooses `Y0`. Since the input is `0`, the selected output is also `0`, as are the other outputs.
