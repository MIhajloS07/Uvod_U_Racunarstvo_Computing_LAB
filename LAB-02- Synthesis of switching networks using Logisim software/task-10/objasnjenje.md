# Poređenje 16-bitnih brojeva: jednaki ulazi / Comparing 16-bit numbers: equal inputs

## Srpski

Šema dovodi dva 16-bitna broja na ulaze komparatora. Komparator istovremeno računa tri moguća odnosa: prvi broj je veći (`>`), brojevi su jednaki (`=`), ili je prvi broj manji (`<`). Tri izlazna pina odgovaraju tim rezultatima; za određeni par brojeva aktivan je samo odgovarajući izlaz.

U ovom primeru oba 16-bitna ulaza imaju istu vrednost, zato je aktivan izlaz `=`. Promenom bilo kog ulaza može se proveriti kako se rezultat menja. Šema koristi komparator širine 16 bita.

## English

Two 16-bit numbers are connected to the comparator. It checks three possible relationships: the first number is greater (`>`), the numbers are equal (`=`), or the first number is less (`<`). The three output pins report these results; only the matching output is active for a given pair of numbers.

Both 16-bit inputs have the same value in this example, so the `=` output is active. Change either input to see how the result changes. The circuit uses a 16-bit comparator.
