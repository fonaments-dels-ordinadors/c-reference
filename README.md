<!--
SPDX-FileCopyrightText: 2027 Pedro J. Martinez-Ferrer
SPDX-License-Identifier: CC-BY-NC-SA-4.0
-->

# 📖 C reference guide

A two-page reference guide to the C language for the course *Fonaments dels Ordinadors* (FO), taught at the Escola Tècnica Superior d'Enginyeria de Telecomunicació de Barcelona (ETSETB), Universitat Politècnica de Catalunya (UPC). It is available in Catalan, Spanish, and English, either as a web page or as a PDF (one A4 sheet, two sides).

## 📚 Documents

- Web page, in the three languages: [index.html](docs/index.html)
- PDF in Catalan: [reference-ca.pdf](docs/reference-ca.pdf)
- PDF in Spanish: [reference-es.pdf](docs/reference-es.pdf)
- PDF in English: [reference-en.pdf](docs/reference-en.pdf)

## 📝 Contents

This guide is not a complete description of C. It only describes the parts of the language used in the FO course, including:

- Data types, character codes and conversions.
- Program structure, operators and their precedence, input and output, and control flow.
- Structs, vectors, matrices and strings.
- Functions, pointers, and passing parameters by value and by reference.
- Text files.
- Libraries, including the course libraries `azar.h` and `colores.h`, compiling with `gcc`, and basic terminal commands.
- Common mistakes.

## 📁 Repository structure

- `reference.md`: the C reference guide, in the three languages.
- `css/style.css`: design styles of the web page and the PDF.
- `fonts/`: DejaVu fonts to embed in the HTML and PDF files.
- `Makefile`: builds the documents.
- `docs/`: contains the generated web page and PDFs.

## 🛠️ Build

The build needs GNU Make, pandoc, WeasyPrint, and poppler-utils. On Ubuntu, install them with:

```sh
sudo apt update && sudo apt install make pandoc weasyprint poppler-utils
```

Then run `make` in the root folder of the repository to build the web page and the three PDFs in `docs/`. It has been tested with pandoc 3.7 and WeasyPrint 67. **Note that the build will fail if a PDF takes more than two pages.**

## 🤝 Contributing

Ideas and errors can be reported by email (see [Contact details](#-contact-details)). To change the guide yourself, follow these steps:

1. Keep it small and simple. Something only belongs in the guide if the course theory, problems, laboratory sessions or exams use it. Give its general form and its meaning, not code examples.
2. Edit `reference.md`, never the files in `docs/`, which are generated. Text that depends on the language is written three times, side by side, and the style sheet shows only one:

   ```markdown
   [Fitxers]{.ca}[Ficheros]{.es}[Files]{.en}
   ```

   Should two languages share the text, write it once: `[Valor]{.ca .es}[Value]{.en}`. Names in code are also translated, and types are called `t_nom`, `t_nombre` and `name_t`. Only the names in the course libraries stay the same.

3. Run `make` and look at the result in the three languages. Open the PDFs and the web page in both a wide and a narrow window. The build only checks the number of pages (two maximum) but not the content or the layout.

Contributions are distributed under the same license as the reference guide.

## 👏 Acknowledgements

This work was supported in part by Universitat Politècnica de Catalunya - BarcelonaTech (UPC) [grant number ALECTORS-2025 (R-02883)].

The contents are based on the topics taught in the FO course. Thanks to the FO teaching staff.

## ⚖️ License

This project is licensed under the Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International license (CC BY-NC-SA 4.0). You may copy, share and adapt it if you credit the authors, do not use it commercially, and distribute your adaptations under the same license. See [LICENSE](LICENSE) for the full license text.

The DejaVu fonts have their own license (see [fonts/LICENSE.txt](fonts/LICENSE.txt)).

## 📇 Contact details

Dr. Pedro J. Martinez-Ferrer \
Departament d'Arquitectura de Computadors (DAC) \
Facultat d'Informàtica de Barcelona (FIB) \
Universitat Politècnica de Catalunya - BarcelonaTech (UPC) \
Campus Nord, Edif. D6, C. Jordi Girona 1-3, 08034 Barcelona, Spain \
pedro.martinez.ferrer [at] upc [dot] edu
