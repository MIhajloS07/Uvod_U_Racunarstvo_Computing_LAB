# Poređenje 16-bitnih brojeva / Comparing 16-bit numbers

## Srpski

Ova šema poredi dva 16-bitna broja pomoću komparatora podešenog na neoznačeni (unsigned) režim. Izlazi označavaju da li je gornji broj veći od donjeg (`>`), jednak njemu (`=`), ili manji (`<`). Za konkretne vrednosti aktivira se odgovarajući izlaz.

Ulazni pinovi su višebitni, pa se njihova vrednost menja klikom na pin i podešavanjem potrebnih bitova u Logisim-u. Uporedite, na primer, jednake brojeve, zatim broj koji je veći i broj koji je manji. Pošto je režim neoznačeni, svi bitovi se tumače kao deo nenegativnog binarnog broja.

## English

This circuit compares two 16-bit numbers using a comparator configured for unsigned values. Its outputs indicate whether the upper number is greater than (`>`), equal to (`=`), or less than (`<`) the lower number. The matching output activates for the given input values.

The input pins are multi-bit, so change their values in Logisim by clicking a pin and setting the required bits. Try equal numbers, then a larger and a smaller number. Since the comparator is unsigned, every bit is interpreted as part of a non-negative binary value.
