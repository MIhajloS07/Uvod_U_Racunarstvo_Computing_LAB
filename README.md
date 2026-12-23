<div align="center">

<img src="assets/banner.svg" alt="Uvod u računarstvo – Computing Lab" width="100%"/>

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows-0078D6?logo=windows&logoColor=white)](#)
[![Batch](https://img.shields.io/badge/scripting-Batch-4D4D4D?logo=windowsterminal&logoColor=white)](#)
[![Logisim](https://img.shields.io/badge/simulation-Logisim-orange)](#)
[![Assembly](https://img.shields.io/badge/assembly-SimpSim-6E4C13)](#)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](https://github.com/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB/pulls)
[![Issues](https://img.shields.io/github/issues/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB)](https://github.com/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB/issues)
[![Last commit](https://img.shields.io/github/last-commit/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB)](https://github.com/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB/commits/main)

**🌐 Jezik / Language:** [🇷🇸 Srpski](#-srpski) · [🇬🇧 English](#-english)

<img src="assets/terminal.svg" alt="Animated terminal demo" width="720"/>

</div>

---

# 🇷🇸 Srpski

## O projektu

Ovaj repozitorijum sadrži **rešenja laboratorijskih vežbi** iz predmeta **Uvod u računarstvo** na **Elektronskom fakultetu u Nišu**. Uz rešenja se nalazi objašnjenje postupka i, gde je primenljivo, skripta, simulacija ili asemblerski program sa snimcima ekrana korak po korak.

> **Cilj:** da studentima bude referenca za učenje i proveru, a ne gotov kod za prepisivanje.

## Teme koje se pokrivaju

| Oblast | Alati |
|---|---|
| Operativni sistem Windows i komandna linija | CMD |
| Batch skriptovanje | `.bat` |
| Logička kola i digitalna logika | Logisim |
| Simulacija rada procesora i osnove asemblera | SimpSim (Simple Simulator) |

> Nove oblasti se dodaju kako stižu nove vežbe.

## 🗂️ Pregled vežbi

| Vežba | Tema | Status |
|---|---|---|
| [LAB-01](LAB-01-Windows_Operating_System) | Windows operativni sistem i batch skripte | 🟢 Objavljeno |
| [LAB-02](LAB-02-LogiSim_basics) | Logisim osnove | 🟢 Objavljeno |
| [LAB-03](LAB-03%20-%20Processor%20Work%20Simulator%20SimpSim%20and%20the%20Basics%20of%20Assembly) | SimpSim simulator i osnove asemblera | 🟢 Objavljeno |
| [LAB-04](LAB-04-%20Synthesis%20of%20switching%20networks%20using%20Logisim%20software%20-%20advanced) | Logisim naprednije | 🟢 Objavljeno |
| [LAB-05]([https://github.com/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB/tree/main](https://github.com/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB/tree/main/LAB-05%20-%20Computer%20Networks%20and%20Web)) | Racunarske mreze i internet | 🟢 Objavljeno |

> Tabela se dopunjuje kako se vežbe dodaju.

## Struktura repozitorijuma

```text
Uvod_U_Racunarstvo_Computing_LAB/
├── .github/                      # Šabloni za issue i pull request
├── _TEMPLATE_LAB/                # Šablon za novu vežbu
├── assets/                       # Slike i animacije za README
├── LAB-01-Windows_Operating_System/
│   ├── zadaci-tasks/             # Batch rešenja (task_1.bat … task_15.bat)
│   └── zadaci-sa-objasnjenjem/   # Izabrani zadaci sa objašnjenjem
├── LAB-02-LogiSim_basics/
│   ├── task-01/ … task-15/       # Logisim kola (.circ) + dokumentacija
│   └── NAPOMENA-OBAVEZNO-PROCITATI.md
├── LAB-03 - Processor Work Simulator SimpSim and the Basics of Assembly/
│   ├── task-01/ … task-15/       # program.asm + objasnjenje.md + snimci ekrana
│   └── *.md                      # Uvod u SimpSim i asemblerski jezik
├── LICENSE
└── README.md
```

## Pokretanje

```bat
:: 1. Kloniraj repozitorijum
git clone https://github.com/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB.git

:: 2. Uđi u željenu vežbu
cd Uvod_U_Racunarstvo_Computing_LAB\LAB-01-Windows_Operating_System

:: 3. Otvori fajl u softveru za tu vežbu i testiraj ga na svom računaru
```

| Vežba | Kako otvoriti |
|---|---|
| LAB-01 | Pokreni `.bat` fajl iz CMD-a |
| LAB-02 | Otvori `.circ` fajl u Logisim-u |
| LAB-03 | Otvori `program.asm` u SimpSim-u, pa ga asembliraj i izvrši |

⚠️ **Pre pokretanja** pročitaj skriptu. Batch skripte mogu da prave, premeštaju i brišu fajlove, pa ih isprobaj u testnom folderu.

## 🤝 Doprinos

Doprinosi su dobrodošli. Ako neko ima volje i znanja, može da:

- 🐛 **prijavi grešku** u rešenju ili u tekstu zadatka ([Issues](../../issues/new/choose)),
- ✏️ **predloži izmenu** kroz Pull Request,
- 💡 **predloži bolje ili kraće rešenje**,
- 🌍 **popravi prevod** ili doda komentare.

Ukratko:

1. Napravi **Fork** repozitorijuma.
2. Napravi granu: `git checkout -b izmena/lab01-zadatak2`
3. Commituj izmene: `git commit -m "LAB-01: ispravljen zadatak 2"`
4. Pošalji granu: `git push origin izmena/lab01-zadatak2`
5. Otvori **Pull Request**.

## ⚠️ Akademska čestitost

Rešenja su objavljena u **edukativne svrhe**. Predavanje tuđeg rada kao svog može imati posledice po tebe prema pravilima fakulteta. Koristi rešenja da razumeš gradivo, pa onda napiši svoje.

Tekstovi zadataka pripadaju autorima kursa / Elektronskom fakultetu u Nišu. Ako smatraš da neki sadržaj ne treba da bude javan, otvori issue ili me kontaktiraj, pa ću ga ukloniti.

## 📄 Licenca

Kod i rešenja su pod [MIT licencom](LICENSE). © 2026 Mihajlo Stoiljković.

---

# 🇬🇧 English

## About

This repository contains **solutions to the lab exercises** for the **Introduction to Computing** (*Uvod u računarstvo*) course at the **Faculty of Electronic Engineering, University of Niš**. The solutions come with an explanation of the approach and, where applicable, a script, a simulation, or an assembly program with step-by-step screenshots.

> **Goal:** to serve as a learning and checking reference, not as ready-made code to copy.

## Topics covered

| Area | Tools |
|---|---|
| Windows OS and the command line | CMD |
| Batch scripting | `.bat` |
| Logic gates and digital logic | Logisim |
| Processor simulation and assembly basics | SimpSim (Simple Simulator) |

> New topics are added as new labs come in.

## 🗂️ Lab overview

| Lab | Topic | Status |
|---|---|---|
| [LAB-01](LAB-01-Windows_Operating_System) | Windows operating system and batch scripts | ✅ Published |
| [LAB-02](LAB-02-LogiSim_basics) | Logisim basics | ✅ Published |
| [LAB-03](LAB-03%20-%20Processor%20Work%20Simulator%20SimpSim%20and%20the%20Basics%20of%20Assembly) | SimpSim simulator and assembly basics | ✅ Published |
| [LAB-04](LAB-04-%20Synthesis%20of%20switching%20networks%20using%20Logisim%20software%20-%20advanced) | Logisim advanced | ✅ Published |
| [LAB-05]([https://github.com/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB/tree/main](https://github.com/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB/tree/main/LAB-05%20-%20Computer%20Networks%20and%20Web)) | ✅ Published |

> The table is updated as labs are added.

## Repository structure

```text
Uvod_U_Racunarstvo_Computing_LAB/
├── .github/                      # Issue and pull request templates
├── _TEMPLATE_LAB/                # Template for a new lab
├── assets/                       # README images and animations
├── LAB-01-Windows_Operating_System/
│   ├── zadaci-tasks/             # Batch solutions (task_1.bat … task_15.bat)
│   └── zadaci-sa-objasnjenjem/   # Selected tasks with explanations
├── LAB-02-LogiSim_basics/
│   ├── task-01/ … task-15/       # Logisim circuits (.circ) + documentation
│   └── NAPOMENA-OBAVEZNO-PROCITATI.md
├── LAB-03 - Processor Work Simulator SimpSim and the Basics of Assembly/
│   ├── task-01/ … task-15/       # program.asm + objasnjenje.md + screenshots
│   └── *.md                      # Intro to SimpSim and assembly language
├── LICENSE
└── README.md
```

## Getting started

```bat
:: 1. Clone the repository
git clone https://github.com/MIhajloS07/Uvod_U_Racunarstvo_Computing_LAB.git

:: 2. Enter the lab you want
cd Uvod_U_Racunarstvo_Computing_LAB\LAB-01-Windows_Operating_System

:: 3. Open the file in the software for that lab and test it on your computer
```

| Lab | How to open |
|---|---|
| LAB-01 | Run the `.bat` file from CMD |
| LAB-02 | Open the `.circ` file in Logisim |
| LAB-03 | Open `program.asm` in SimpSim, then assemble and run it |

⚠️ **Read the script before running it.** Batch scripts can create, move and delete files, so try them in a test folder first.

## 🤝 Contributing

Contributions are welcome. Anyone who wants to help can:

- 🐛 **report a mistake** in a solution or in a task text ([Issues](../../issues/new/choose)),
- ✏️ **propose a change** via Pull Request,
- 💡 **suggest a better or shorter solution**,
- 🌍 **improve translations** or add comments.

In short:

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
