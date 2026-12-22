# LAB-05 --- PING i TRACERT

## 1. Uvod

`PING` i `TRACERT` su mrežni dijagnostički programi dostupni u Windows
operativnom sistemu. Pokreću se iz komandne linije (CMD ili PowerShell),
a koriste se za proveru mrežne povezanosti i analizu putanje do
udaljenog uređaja.

Iako oba programa mogu koristiti ICMP protokol, njihova namena nije
ista:

-   **PING** proverava da li odredište odgovara na ICMP zahteve i meri
    vreme odziva.
-   **TRACERT** prikazuje mrežne čvorove (rutere) kroz koje prolazi
    putanja do odredišta.

## 2. PING

### 2.1. Namena i princip rada

`PING` je mrežni dijagnostički program koji služi za proveru dostupnosti
udaljenog mrežnog uređaja i merenje vremena odziva.

PING koristi **ICMP (Internet Control Message Protocol)**. Komunikacija
se zasniva na razmeni dve vrste poruka:

1.  **ICMP Echo Request** --- zahtev koji naš računar šalje odredišnom
    uređaju.
2.  **ICMP Echo Reply** --- odgovor koji odredišni uređaj vraća našem
    računaru, ukoliko je odgovaranje na takve zahteve dozvoljeno.

Vreme od slanja zahteva do prijema odgovora naziva se **RTT (Round-Trip
Time)** i izražava se u milisekundama (ms).

### 2.2. Korišćenje programa

Primer komande:

``` cmd
ping google.com
```

Kada unesemo naziv domena umesto IP adrese, Windows najpre pokušava da
ga razreši pomoću DNS-a (Domain Name System). DNS pronalazi odgovarajuću
IP adresu, nakon čega PING šalje ICMP zahteve ka toj adresi.

U Windows operativnom sistemu, podrazumevano se šalju **4 zahteva**, a
veličina podataka u svakom zahtevu iznosi **32 bajta**.

Po završetku, prikazuje se izveštaj koji sadrži:

-   broj poslatih paketa;
-   broj primljenih odgovora;
-   broj izgubljenih paketa i procenat gubitka;
-   minimalno, maksimalno i prosečno vreme odziva.

### 2.3. Tumačenje rezultata

-   **Reply from...** --- primljen je odgovor od odredišne IP adrese.
-   **Request timed out** --- odgovor nije primljen u predviđenom
    vremenskom intervalu.
-   **Destination host unreachable** --- prijavljeno je da odredišni
    host nije dostupan preko dostupne mrežne putanje.

Važno je da neuspešan PING ne znači nužno da je server nedostupan.
Firewall, ruter ili sam server mogu biti podešeni tako da blokiraju ili
ne odgovaraju na ICMP zahteve. Zbog toga sajt može normalno da radi
preko HTTP/HTTPS protokola, iako PING ne dobija odgovor.

## 3. TRACERT

### 3.1. Namena i princip rada

`TRACERT` je mrežni dijagnostički program koji služi za prikaz putanje
kojom paketi prolaze od izvornog računara do odredišnog mrežnog uređaja.

Za razliku od PING-a, koji proverava dostupnost odredišta i meri vreme
odziva, TRACERT prikazuje mrežne čvorove, odnosno rutere kroz koje
prolazi putanja.

U Windows operativnom sistemu, TRACERT koristi ICMP poruke i princip
postepenog povećavanja TTL vrednosti.

### 3.2. Šta je TTL?

**TTL (Time To Live)** je polje u IPv4 zaglavlju koje ograničava broj
rutera kroz koje paket može da prođe. Svaki ruter koji prosledi paket
smanjuje TTL vrednost za 1. Kada vrednost dostigne 0, ruter odbacuje
paket i obično šalje izvoru ICMP Time Exceeded poruku.

Iako naziv znači „vreme života", TTL se u IPv4 mrežama praktično koristi
kao ograničenje broja mrežnih skokova (hopova), a ne kao vreme izraženo
u sekundama.

### 3.3. Kako TRACERT koristi TTL?

TRACERT šalje probe sa postepeno povećanim TTL vrednostima:

1.  Prva proba šalje se sa TTL vrednošću 1. Prvi ruter smanjuje TTL na
    0, odbacuje paket i šalje ICMP Time Exceeded poruku.
2.  Sledeća proba šalje se sa TTL vrednošću 2, pa odgovor vraća drugi
    ruter.
3.  Postupak se nastavlja povećavanjem TTL vrednosti, čime se otkrivaju
    naredni ruteri na putanji.
4.  Kada se stigne do odredišta i primi odgovarajući odgovor, TRACERT
    završava praćenje.

### 3.4. Korišćenje programa

Primer komande:

``` cmd
tracert google.com
```

Moguće je uneti i direktnu IP adresu. Ako se unese naziv domena, Windows
prvo obavlja DNS razrešavanje kako bi dobio IP adresu odredišta.

Ako se komanda `tracert` pokrene bez odredišne adrese, prikazuje se
pomoć sa načinom korišćenja i dostupnim parametrima.

### 3.5. Tumačenje rezultata

Rezultati se prikazuju u tabeli. Svaki red predstavlja jedan mrežni
skok, odnosno jedan korak na putanji do odredišta.

-   **Prva kolona** --- redni broj mrežnog skoka.
-   **Naredne tri kolone** --- tri odvojena merenja vremena odziva,
    izražena u milisekundama (ms).
-   **Poslednja kolona** --- naziv i/ili IP adresa rutera, ukoliko su
    dostupni.

Primer ilustrativnog izlaza:

``` text
Tracing route to example.com

  1     1 ms     1 ms     2 ms  192.168.1.1
  2     8 ms     9 ms     8 ms  10.0.0.1
  3     *        *        *     Request timed out
  4    15 ms    14 ms    16 ms  203.0.113.1
```

Treći čvor nije odgovorio na probe u predviđenom vremenu, ali naredni
čvor jeste. To pokazuje da izostanak odgovora jednog rutera ne mora da
znači da je putanja prekinuta.

### 3.6. Promene putanje i mogući problemi

Prilikom ponovljenog izvršavanja TRACERT komande ne mora se uvek dobiti
identična putanja. Promene u rutiranju, opterećenje mreže i raspodela
saobraćaja mogu dovesti do toga da paketi do istog odredišta prolaze
kroz različite mrežne čvorove.

Poruka `Request timed out` znači da očekivani odgovor nije primljen u
predviđenom vremenskom intervalu. To ne mora nužno da znači da je ruter
neispravan ili nedostupan. Mogući uzroci su:

-   filtriranje ICMP saobraćaja pomoću firewall-a;
-   podešavanje rutera da ne odgovara na određene ICMP zahteve;
-   gubitak paketa ili privremeno zagušenje mreže;
-   stvarni problem u mrežnoj putanji.

Zbog toga TRACERT pomaže u dijagnostici mrežnih problema, ali sam po
sebi ne dokazuje da je uređaj na kojem je izostao odgovor neispravan.

## 4. Poređenje PING i TRACERT programa

  -----------------------------------------------------------------------
  Osobina                 PING                    TRACERT
  ----------------------- ----------------------- -----------------------
  Osnovna namena          Provera dostupnosti i   Prikaz putanje do
                          vremena odziva          odredišta

  Protokol                ICMP                    ICMP u Windows IPv4
                                                  implementaciji

  Glavni princip          Echo Request / Echo     Postepeno povećavanje
                          Reply                   TTL vrednosti

  Rezultat                Odgovori, gubitak       Mrežni skokovi i
                          paketa i RTT            vremena odziva
  -----------------------------------------------------------------------

## 5. Zaključak

PING i TRACERT predstavljaju osnovne alate za mrežnu dijagnostiku u
Windows operativnom sistemu. PING se koristi za proveru dostupnosti
udaljenog uređaja i merenje vremena odziva, dok TRACERT omogućava
praćenje putanje kroz mrežne čvorove.

Oba alata mogu koristiti ICMP protokol, a prilikom unošenja naziva
domena koristi se DNS kako bi se naziv preveo u IP adresu. Važno je
imati u vidu da izostanak ICMP odgovora ne mora nužno da znači da
odredišni uređaj ili mrežna putanja ne funkcionišu.

------------------------------------------------------------------------

*Laboratorijska vežba 05 --- Mrežna dijagnostika: PING i TRACERT.*
