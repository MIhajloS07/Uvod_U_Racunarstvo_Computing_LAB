# Dekoder, LED indikatori i multiplekser / Decoder, LED indicators, and multiplexer

## Srpski

Šema prikazuje vezu dekodera 3-u-8 i multipleksera 8-u-1, uz LED indikatore koji vizuelno prikazuju izlaze dekodera. Tri ulazna bita dekodera aktiviraju jedan od osam izlaza. Taj izlaz se vidi kao upaljen LED indikator, a svih osam izlaza dekodera povezano je i na osam podatkovnih ulaza multipleksera.

Druga grupa od tri bita upravlja selekcijom multipleksera. On prosleđuje izabrani dekoderski izlaz na svoj izlazni pin. Zato se ponašanje može proveriti menjajući ulaz dekodera, selekciju multipleksera i posmatrajući LED indikatore i konačni izlaz. Ova šema ilustruje dekodiranje i izbor jednog od više signala.

## English

This circuit connects a 3-to-8 decoder to an 8-to-1 multiplexer, with LED indicators showing the decoder outputs. The decoder's three input bits activate one of its eight outputs. That output appears as the lit LED, and all eight decoder outputs are also connected to the multiplexer’s eight data inputs.

A separate group of three bits controls the multiplexer selection. It routes the chosen decoder output to the final output pin. Try changing the decoder input and the multiplexer selection while watching the LEDs and final output. The circuit demonstrates decoding and selecting one of several signals.
