#set document(title: "Sprawozdanie: Midnight Commander", author: "Student")
#set page(numbering: "1")
#set text(lang: "pl")

= Sprawozdanie: Midnight Commander

#align(center, text(size: 15pt,("Przemysław Mazowiecki
Nr indeksu: 123801
Sem.3 
Gr. 1
2026")))

== Wstęp

Sprawozdanie opisuje Midnight Commander — graficzny menedżer plików terminalowy. Program umożliwia intuicyjną nawigację po systemie plików i zarządzanie plikami w interfejsie podobnym do Nortona Commander.

== 1. Opis programu

=== 1.1 Funkcjonalność

Midnight Commander (mc) oferuje:
- Dwuokienkowy menedżer plików
- Przeglądanie i edycję zawartości katalogów
- Operacje na plikach (kopiowanie, przenoszenie, usuwanie)
- Wbudowany edytor tekstu
- Wkład do archiwów ZIP/TAR
- Obsługę połączeń SSH i FTP

=== 1.2 Uruchomienie

```bash
mc              # Uruchomienie w bieżącym katalogu
mc /ścieżka     # Uruchomienie w wybranym katalogu
```

== 2. Nawigacja i sterowanie

=== 2.1 Klawisze nawigacyjne

#table(
  columns: 2,
  [*Klawisz*], [*Działanie*],
  [↑/↓], [Nawigacja w górę/dół],
  [←/→], [Przełączanie między panelami],
  [Enter], [Otworzenie pliku/katalogu],
  [Backspace], [Przejście do katalogu nadrzędnego],
  [Tab], [Przełączanie aktywnego panelu],
  [Ctrl+O], [Przełączanie pełny ekran/terminal],
)

=== 2.2 Operacje na plikach

#table(
  columns: 2,
  [*Klawisz*], [*Działanie*],
  [F5], [Kopiowanie pliku],
  [F6], [Przenoszenie pliku],
  [F8], [Usuwanie pliku],
  [F4], [Edycja pliku],
  [F3], [Podgląd pliku],
  [Ctrl+A], [Zaznaczenie wszystkich plików],
  [Insert], [Zaznaczenie pojedynczego pliku],
)

== 3. Funkcje zaawansowane

=== 3.1 Edytor wbudowany

Naciśnięcie F4 otwiera edytor tekstowy pozwalający na modyfikację zawartości pliku bez opuszczania programu.

=== 3.2 Wyszukiwanie

Kombinacja Ctrl+S pozwala na wyszukiwanie pliku po nazwie w bieżącym katalogu.

=== 3.3 Menu kontekstowe

Lewy Ctrl powoduje otwarcie menu z dodatkowymi opcjami operacji na plikach.

== 4. Praktyczne zastosowanie

Midnight Commander jest niezastąpiony do:
- Szybkiego poruszania się po dużych strukturach katalogów
- Wykonywania operacji na wielu plikach naraz
- Pracy w środowisku bez graficznego interfejsu X11
- Automatyzacji zadań poprzez skrypty bashowe

=== 4.1 Przykładowy scenariusz

Kopiowanie grupy plików z jednego katalogu do drugiego:
```
1. Otwórz mc w katalogu źródłowym (lewy panel)
2. Przejdź do katalogu docelowego (prawy panel)
3. Zaznacz pliki klawiszem Insert
4. Naciśnij F5 - kopiowanie
```

== 5. Wnioski

Midnight Commander to:
- Klasyczne narzędzie administracji systemem
- Alternatywa dla graficznych menedżerów plików
- Sposób na efektywną pracę w terminalu
- Środowisko idealne dla zaawansowanych użytkowników Linuxa

Program pozostaje aktualny i szeroko używany w profesjonalnych środowiskach serwerowych.

#align(center, text(size: 10pt, emph("Koniec sprawozdania")))
