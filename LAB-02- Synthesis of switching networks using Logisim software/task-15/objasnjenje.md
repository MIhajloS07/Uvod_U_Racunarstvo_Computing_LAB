# Dekodiranje selekcionih bitova pomoću kapija / Decoding select bits with logic gates

## Srpski

Prikazana šema koristi tri ulaza (`x1`, `x2`, `x3`), tri NOT kapije i osam AND kapija. NOT kapije prave negirane vrednosti ulaza, a svaka AND kapija prepoznaje jednu konkretnu kombinaciju ulaznih bitova: od `000` do `111`. Zbog toga se za bilo koju kombinaciju aktivira tačno jedan izlaz. Ovo je realizacija dekodera 3-u-8 od osnovnih kapija.

Takav dekodirani signal može da služi kao izborni signal za 8-u-1 multiplekser: svaki izlaz upravlja prolaskom svog podatkovnog ulaza, a zatim se grane spajaju OR kapijama u jedan izlaz. U ovoj datoteci prikazan je dekoderski deo — AND izlazi su izloženi zasebno, bez podatkovnih ulaza i završnog OR stepena. Menjajte `x1`, `x2` i `x3` i posmatrajte koji se od osam izlaznih pinova aktivira.

## English

The shown circuit uses three inputs (`x1`, `x2`, `x3`), three NOT gates, and eight AND gates. The NOT gates create complemented input values, and each AND gate recognizes one specific input combination, from `000` to `111`. Exactly one output activates for any input combination. This is a 3-to-8 decoder built from basic gates.

Such decoded signals can serve as selection terms in an 8-to-1 multiplexer: each term controls its corresponding data input, and OR gates then combine the branches into one output. This file shows the decoder section: the AND outputs are exposed separately, without data inputs or the final OR stage. Change `x1`, `x2`, and `x3` and observe which of the eight output pins activates.
