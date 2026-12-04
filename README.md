<div align="center">

<img src="assets/banner.svg" alt="Uvod u računarstvo – Computing Lab" width="100%"/>

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows-0078D6?logo=windows&logoColor=white)](#)
[![Batch](https://img.shields.io/badge/scripting-Batch-4D4D4D?logo=windowsterminal&logoColor=white)](#)
[![Logisim](https://img.shields.io/badge/simulation-Logisim-orange)](#)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![Issues](https://img.shields.io/github/issues/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB)](https://github.com/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB/issues)
[![Last commit](https://img.shields.io/github/last-commit/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB)](https://github.com/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB/commits/main)

**🌐 Jezik / Language:** [🇷🇸 Srpski](#-srpski) · [🇬🇧 English](#-english)

<img src="assets/terminal.svg" alt="Animated terminal demo" width="720"/>

</div>

---

# 🇷🇸 Srpski

## O projektu

Ovaj repozitorijum sadrži **rešenja laboratorijskih vežbi** iz predmeta **Uvod u računarstvo** na **Elektronskom fakultetu u Nišu**. Uz svako rešenje nalazi se tekst zadatka, objašnjenje postupka i, gde je primenljivo, skripta ili simulacija.

> **Cilj:** da studentima bude referenca za učenje i proveru, a ne gotov kod za prepisivanje.

## Teme koje se pokrivaju

| Oblast | Alati |
|---|---|
| Operativni sistem Windows, administracija | CMD, PowerShell |
| Batch skriptovanje | `.bat` / `.cmd` |
| Logička kola i digitalna logika | Logisim |
| Simulacija asemblera | Asembler simulator |
| Računarske mreže | Packet Tracer / alati komandne linije |
| Web osnove | HTML, pocetak web razvoja |

## 🗂️ Pregled vežbi

| Vežba | Tema | Status |
|---|---|---|
| [LAB-01](LAB-01-Windows_Operating_System) | Windows operativni sistem | ✅ Objavljeno |
| [LAB-02](LAB-02-LogiSim_basics) | LogiSim osnove | U trenutnoj pripremi |
| LAB-03 | _uskoro_ | ⏳ U pripremi |
| ... | ... | ... |

> Tabela se dopunjuje kako se vežbe dodaju.

## Struktura repozitorijuma

```text
Uvod_U_Racunarstvo_Computing_LAB/
├── assets/                       # Slike i animacije za README
├── .github/                      # Šabloni za issue i pull request
├── _TEMPLATE_LAB/                # Šablon za novu vežbu
├── LAB-01-Windows_Operating_System/
│   ├── README.md                 # Tekst zadatka + objašnjenje
│   └── resenje/                  # Skripte, projekti, slike
├── CONTRIBUTING.md
├── LICENSE
└── README.md
```

## Pokretanje

```bat
:: 1. Kloniraj repozitorijum
git clone https://github.com/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB.git

:: 2. Uđi u željenu vežbu
cd Uvod_U_Racunarstvo_Computing_LAB\LAB-01-Windows_Operating_System

:: 3. Otvori fajl u odredjenom softveru na osnovu laboratorijske vezbe i testiraj na svom racunaru
```

⚠️ **Pre pokretanja** pročitaj skriptu. Batch skripte mogu da prave, premeštaju i brišu fajlove, pa ih isprobaj u testnom folderu.

## 🤝 Doprinos

Doprinosi su dobrodošli. Ako neko ima volje i znanja, može da:

- **prijavi grešku** u rešenju ili u tekstu zadatka ([Issues](../../issues/new/choose)),
- **predloži izmenu** kroz Pull Request,
- **predloži bolje ili kraće rešenje**,
- **popravi prevod** ili dodavanje komentara.

Detalji su u [CONTRIBUTING.md](CONTRIBUTING.md). Kratko:

1. Napravi **Fork** repozitorijuma.
2. Napravi granu: `git checkout -b izmena/lab01-zadatak2`
3. Commituj izmene: `git commit -m "LAB-01: ispravljen zadatak 2"`
4. Pošalji granu: `git push origin izmena/lab01-zadatak2`
5. Otvori **Pull Request**.

## ⚠️ Akademska čestitost

Rešenja su objavljena u **edukativne svrhe**. Predavanje tuđeg rada kao svog može imati posledice po tebe prema pravilima fakulteta. Koristi rešenja da razumeš gradivo, pa onda napiši svoje.

Tekstovi zadataka pripadaju autorima kursa / Elektronskom fakultetu u Nišu. Ako smatraš da neki sadržaj ne treba da bude javan, otvori issue ili me kontaktiraj, pa ću ga ukloniti.

## Licenca

Kod i rešenja su pod [MIT licencom](LICENSE). © 2026 Mihajlo Stoiljković.

---

# 🇬🇧 English

## About

This repository contains **solutions to the lab exercises** for the **Introduction to Computing** (*Uvod u računarstvo*) course at the **Faculty of Electronic Engineering, University of Niš**. Each solution comes with the task text, an explanation of the approach and, where applicable, a script or simulation.

> **Goal:** to serve as a learning and checking reference, not as ready-made code to copy.

## Topics covered

| Area | Tools |
|---|---|
| Windows OS and administration | CMD, PowerShell |
| Batch scripting | `.bat` / `.cmd` |
| Logic gates and digital logic | Logisim |
| Assembly simulation | Assembly simulator |
| Computer networks | Packet Tracer / command-line tools |
| Web basics | HTML |

## Lab overview

| Lab | Topic | Status |
|---|---|---|
| [LAB-01](LAB-01-Windows_Operating_System) | Windows Operating System | ✅ Published |
| LAB-02 | _coming soon_ | ⏳ In progress |
| LAB-03 | _coming soon_ | ⏳ In progress |
| ... | ... | ... |

> The table is updated as labs are added.

## Repository structure

```text
Uvod_U_Racunarstvo_Computing_LAB/
├── assets/                       # README images and animations
├── .github/                      # Issue and pull request templates
├── _TEMPLATE_LAB/                # Template for a new lab
├── LAB-01-Windows_Operating_System/
│   ├── README.md                 # Task text + explanation
│   └── resenje/                  # Scripts, projects, images
├── CONTRIBUTING.md
├── LICENSE
└── README.md
```

## Getting started

```bat
:: 1. Clone the repository
git clone https://github.com/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB.git

:: 2. Enter the lab you want
cd Uvod_U_Racunarstvo_Computing_LAB\LAB-01-Windows_Operating_System

:: 3. Open the file in the specified software according to the lab exercise and test it on your computer
```

⚠️ **Read the script before running it.** Batch scripts can create, move and delete files, so try them in a test folder first.

## 🤝 Contributing

Contributions are welcome. Anyone who wants to help can:

- 🐛 **report a mistake** in a solution or in a task text ([Issues](../../issues/new/choose)),
- ✏️ **propose a change** via Pull Request,
- 💡 **suggest a better or shorter solution**,
- 🌍 **improve translations** or add comments.

See [CONTRIBUTING.md](CONTRIBUTING.md) for details. In short:

1. **Fork** the repository.
2. Create a branch: `git checkout -b fix/lab01-task2`
3. Commit your changes: `git commit -m "LAB-01: fix task 2"`
4. Push the branch: `git push origin fix/lab01-task2`
5. Open a **Pull Request**.

## ⚠️ Academic integrity

Solutions are published for **educational purposes**. Submitting someone else's work as your own may have consequences under your faculty's rules. Use the solutions to understand the material, then write your own.

Task texts belong to the course authors / Faculty of Electronic Engineering, Niš. If you believe any content should not be public, open an issue or contact me and I will remove it.

## 📄 License

Code and solutions are released under the [MIT License](LICENSE). © 2026 Mihajlo Stoiljković.

---

<div align="center">

⭐ Ako ti je repozitorijum pomogao, ostavi zvezdicu · If this helped you, leave a star ⭐

</div>
