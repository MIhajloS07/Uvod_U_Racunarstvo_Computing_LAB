# Laboratorijska vežba – Osnovne CMD komande

**Predmet:** Uvod u računarstvo  
**Oblast:** Osnovne komande Windows Command Prompt-a (CMD)

## 1. Objasniti znacenje sledecnih komandi

### Kopiranje fajla
Kopira fajl `my.txt` u novi fajl pod nazivom `ab.txt`.

```cmd
copy my.txt ab.txt
```

### Promena ekstenzije fajlova
Menja ekstenziju svih fajlova `.txt` u `.bak` u trenutnom direktorijumu.

```cmd
ren *.txt *.bak
```

### Brisanje fajla
Briše fajl `my.bak`.

```cmd
del my.bak
```

## 2. Navigacija i pregled direktorijuma

### Prikaz sadržaja trenutnog direktorijuma
Prikazuje sve fajlove i direktorijume u trenutnom direktorijumu.

```cmd
dir
```

### Filtriranje fajlova prema ekstenziji
Prikazuje sve fajlove sa ekstenzijom `.txt` u trenutnom direktorijumu.

```cmd
dir *.txt
```

### Prikaz sadržaja roditeljskog direktorijuma
Prikazuje sve fajlove i direktorijume u roditeljskom direktorijumu.

```cmd
dir ..
```

### Prelazak u roditeljski direktorijum
Menja trenutni direktorijum i prelazi u njegov roditeljski direktorijum.

```cmd
cd ..
```

### Eksplicitni prikaz trenutnog direktorijuma
Prikazuje sadržaj trenutnog direktorijuma.

```cmd
dir .
```

## 3. Atributi i sadržaj fajlova

### Postavljanje atributa Hidden
Postavlja atribut Hidden (skriven) za fajl `ab.bak`.

```cmd
attrib +h ab.bak
```

### Prikaz sadržaja fajla
Prikazuje tekstualni sadržaj fajla `my.bak`.

```cmd
type my.bak
```

### Prikaz skrivenih fajlova i direktorijuma
Prikazuje fajlove i direktorijume koji imaju atribut Hidden u trenutnom direktorijumu.

```cmd
dir /A:h
```

## 4. Pomoćne komande

### Čišćenje ekrana
Briše prethodno prikazan sadržaj prozora komandne linije.

```cmd
cls
```

### Prikaz pomoći za komandu
Prikazuje pomoć i informacije o korišćenju komande `dir`.

```cmd
help dir
```

### Pokretanje programa Notepad
Pokreće Windows aplikaciju Notepad.

```cmd
start notepad.exe
```

## 5. Dodatne napomene

- `.` predstavlja trenutni direktorijum.
- `..` predstavlja roditeljski direktorijum.
- `*` je džoker znak (wildcard) koji omogućava pronalaženje više fajlova prema zadatom obrascu.
- `+h` postavlja atribut Hidden (skriven).
- `dir` i `dir .` imaju isto dejstvo – prikazuju sadržaj trenutnog direktorijuma.

---

# Laboratory Exercise – Basic CMD Commands

**Course:** Introduction to Computing  
**Topic:** Basic Windows Command Prompt (CMD) Commands

## 1. File Management

### Copying a File
Copies `my.txt` into a new file named `ab.txt`.

```cmd
copy my.txt ab.txt
```

### Changing File Extensions
Changes the extension of all `.txt` files to `.bak` in the current directory.

```cmd
ren *.txt *.bak
```

### Deleting a File
Deletes the file `my.bak`.

```cmd
del my.bak
```

## 2. Directory Navigation and Listing

### Displaying the Current Directory Contents
Displays all files and directories in the current directory.

```cmd
dir
```

### Filtering Files by Extension
Displays all files with the `.txt` extension in the current directory.

```cmd
dir *.txt
```

### Displaying the Parent Directory Contents
Displays all files and directories in the parent directory.

```cmd
dir ..
```

### Navigating to the Parent Directory
Changes the current working directory to its parent directory.

```cmd
cd ..
```

### Explicitly Displaying the Current Directory Contents
Displays the contents of the current directory.

```cmd
dir .
```

## 3. File Attributes and Contents

### Setting the Hidden Attribute
Sets the Hidden attribute on the file `ab.bak`.

```cmd
attrib +h ab.bak
```

### Displaying File Contents
Displays the text content of the file `my.bak`.

```cmd
type my.bak
```

### Displaying Hidden Files and Directories
Displays files and directories with the Hidden attribute in the current directory.

```cmd
dir /A:h
```

## 4. Utility Commands

### Clearing the Screen
Clears the previously displayed content from the Command Prompt window.

```cmd
cls
```

### Displaying Command Help
Displays help information and usage instructions for the `dir` command.

```cmd
help dir
```

### Launching Notepad
Starts the Windows Notepad application.

```cmd
start notepad.exe
```

## 5. Additional Notes

- `.` represents the current directory.
- `..` represents the parent directory.
- `*` is a wildcard character used to match multiple files based on a specified pattern.
- `+h` sets the Hidden file attribute.
- `dir` and `dir .` perform the same operation – displaying the contents of the current directory.

---

**Purpose of the Exercise:** To become familiar with basic Windows Command Prompt commands and understand file management, directory navigation, file attributes, and built-in command-line utilities.