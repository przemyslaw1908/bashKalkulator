#set document(title: "Sprawozdanie: Komendy whereis i mkdir", author: "Student")
#set page(numbering: "1")
#set text(lang: "pl")

= Sprawozdanie: Komendy `whereis` i `mkdir`


#align(center, text(size: 15pt,("Przemysław Mazowiecki
Nr indeksu: 123801
Sem.3 
Gr. 1
2026")))



== Wstęp

Niniejsze sprawozdanie zawiera szczegółowe wyjaśnienie dwóch fundamentalnych komend systemu operacyjnego Linux/Unix: `whereis` i `mkdir`. Komendy te są niezbędne do efektywnego zarządzania systemem plików i lokalizowania programów.

== 1. Komenda `whereis`

=== 1.1 Opis

Komenda `whereis` jest narzędziem do lokalizowania plików wykonywalnych, plików źródłowych oraz podręczników (man pages) dla danego programu. Przeszukuje standardowe ścieżki katalogów systemowych.

=== 1.2 Składnia

```
whereis [opcje] nazwa_programu
```

=== 1.3 Opcje

- `-b` — szuka tylko pliku wykonywalnego
- `-m` — szuka tylko podręcznika (man page)
- `-s` — szuka tylko pliku źródłowego
- `-B` — określa ścieżkę do przeszukania dla plików binarnych
- `-M` — określa ścieżkę do przeszukania dla podręczników

=== 1.4 Przykłady użycia

#table(
  columns: 2,
  [*Komenda*], [*Wynik*],
  [`whereis ls`], [Wyświetla lokalizację komendy ls, jej pliku źródłowego i podręcznika],
  [`whereis -b python`], [Szuka tylko pliku wykonywalnego Pythona],
  [`whereis -m cat`], [Szuka tylko podręcznika dla komendy cat],
)

=== 1.5 Praktyczne zastosowanie

Komenda `whereis` jest przydatna gdy:
- Chcemy sprawdzić, czy dany program jest zainstalowany w systemie
- Potrzebujemy znać dokładną ścieżkę do pliku wykonywalnego
- Szukamy pliku źródłowego programu do analizy lub modyfikacji

== 2. Komenda `mkdir`

=== 2.1 Opis

Komenda `mkdir` (ang. make directory) służy do tworzenia nowych katalogów w systemie plików. Pozwala na utworzenie pojedynczego katalogi lub całego drzewa katalogów w jednej operacji.

=== 2.2 Składnia

```
mkdir [opcje] nazwa_katalogu [nazwa_katalogu ...]
```

=== 2.3 Opcje

- `-m` — ustawia uprawnienia dostępu do nowego katalogu (mode)
- `-p` — tworzy katalogi macierzyste jeśli nie istnieją (nadrzędne katalogi)
- `-v` — wyświetla informacje o każdym utworzonym katalogu (verbose)

=== 2.4 Przykłady użycia

#table(
  columns: 2,
  [*Komenda*], [*Wynik*],
  [`mkdir projekt`], [Tworzy katalog o nazwie "projekt" w bieżącej lokalizacji],
  [`mkdir -p dir1/dir2/dir3`], [Tworzy całe drzewo katalogów naraz],
  [`mkdir -m 755 folder`], [Tworzy katalog z ustawionymi uprawnieniami 755],
  [`mkdir -v test1 test2 test3`], [Tworzy trzy katalogi z informacją o każdym],
)

=== 2.5 Praktyczne zastosowanie

Komenda `mkdir` jest niezbędna do:
- Organizacji struktury projektu
- Tworzenia katalogów do przechowywania danych
- Automatyzacji procesów (skrypty) wymagające nowych katalogów
- Przygotowania środowiska do pracy

== 3. Porównanie i integracja komend

Obie komendy należą do podstawowego zestawu narzędzi administracyjnych:

#table(
  columns: (1fr, 1fr, 1fr),
  [*Aspekt*], [*whereis*], [*mkdir*],
  [Cel], [Lokalizacja], [Tworzenie],
  [Typ pliku], [Programy/podręczniki], [Katalogi],
  [Modyfikuje system], [Nie], [Tak],
  [Bezpieczeństwo], [Tylko odczyt], [Wymaga uprawnień do zapisu],
)

== 4. Wnioski

Zarówno komenda `whereis` jak i `mkdir` są niezastąpione w codziennej pracy z systemem Linux/Unix:
- `whereis` pozwala szybko zlokalizować zainstalowane programy
- `mkdir` umożliwia elastyczne zarządzanie strukturą katalogów

Opanowanie tych komend jest fundamentem pracy z terminalem systemów uniksowych.

