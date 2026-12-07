# 4-u-1 multiplekser / 4-to-1 multiplexer

## Srpski

Multiplekser (MUX) je kombinaciono logičko kolo koje prosleđuje jedan od više ulaznih signala na jedan izlaz. U ovom 4-u-1 multiplekseru postoje četiri podatkovna ulaza (`l0`, `l1`, `l2`, `l3`), dva selekciona ulaza (`x1`, `x0`) i izlaz `Y`.

Dva selekciona bita daju četiri moguće kombinacije. Kombinacija `x1x0` određuje koji podatkovni ulaz stiže do izlaza:

| `x1` | `x0` | Izlaz `Y` |
|---:|---:|:---|
| 0 | 0 | `l0` |
| 0 | 1 | `l1` |
| 1 | 0 | `l2` |
| 1 | 1 | `l3` |

Kolo je sastavljeno od NOT, AND i OR kapija. NOT kapije prave negirane verzije selekcionih signala. AND kapije dekodiraju svaki par selekcionih bitova i propuštaju samo odgovarajući podatkovni ulaz. Na kraju OR kapije spajaju te četiri mogućnosti u jedan izlaz. Pošto je u svakom trenutku aktivna samo jedna kombinacija selekcionih uslova, izlaz je vrednost izabranog ulaza.

Logička jednačina kola je:

```text
Y = (l0 AND NOT x1 AND NOT x0)
 OR (l1 AND NOT x1 AND x0)
 OR (l2 AND x1 AND NOT x0)
 OR (l3 AND x1 AND x0)
```

**Primer:** ako je `x1=1` i `x0=0`, izabran je `l2`, pa je `Y=l2`. Ako `l2=1`, izlaz je 1; ako `l2=0`, izlaz je 0. Ostali podatkovni ulazi u tom trenutku ne utiču na izlaz.

## English

A multiplexer (MUX) is a combinational logic circuit that routes one of several input signals to a single output. This 4-to-1 multiplexer has four data inputs (`l0`, `l1`, `l2`, `l3`), two select inputs (`x1`, `x0`), and an output `Y`.

The two select bits have four possible combinations. The combination `x1x0` determines which data input reaches the output:

| `x1` | `x0` | Output `Y` |
|---:|---:|:---|
| 0 | 0 | `l0` |
| 0 | 1 | `l1` |
| 1 | 0 | `l2` |
| 1 | 1 | `l3` |

The circuit is built from NOT, AND, and OR gates. The NOT gates produce the complemented versions of the select signals. The AND gates decode each select-bit combination and allow only the corresponding data input through. Finally, the OR gates combine these four possibilities into one output. Since only one select condition is active at a time, the output equals the selected input.

The circuit's Boolean equation is:

```text
Y = (l0 AND NOT x1 AND NOT x0)
 OR (l1 AND NOT x1 AND x0)
 OR (l2 AND x1 AND NOT x0)
 OR (l3 AND x1 AND x0)
```

**Example:** when `x1=1` and `x0=0`, `l2` is selected, so `Y=l2`. If `l2=1`, the output is 1; if `l2=0`, the output is 0. The other data inputs do not affect the output in that moment.
