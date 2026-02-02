#set document(title: "Sprawozdanie: Kalkulator w Bashu", author: "Student")
#set page(numbering: "1")
#set text(lang: "pl")

= Sprawozdanie: Kalkulator w Bashu

#align(center, text(size: 15pt,("Przemysław Mazowiecki
Nr indeksu: 123801
Sem.3 
Gr. 1
2026
repozytorium:https://github.com/przemyslaw1908/bashKalkulator")))

== Wstęp

Sprawozdanie opisuje implementację prostego kalkulatora napisanego w języku Bash. Program umożliwia wykonywanie czterech podstawowych operacji arytmetycznych na liczbach wprowadzonych przez użytkownika.

== 1. Opis programu

=== 1.1 Funkcjonalność

Kalkulator obsługuje operacje:
- Dodawanie (`+`)
- Odejmowanie (`-`)
- Mnożenie (`*`)
- Dzielenie (`/`)

Program komunikuje się z użytkownikiem poprzez wiadomości tekstowe i pobiera dane z klawiatury.

=== 1.2 Komponenty programu

*Walidacja danych:* Program sprawdza, czy wprowadzone wartości są liczbami (całkowite lub zmiennoprzecinkowe).

*Obsługa operatora:* Wykorzystana struktura `case` do rozgałęzienia w zależności od wybranego operatora.

*Ochrona przed błędami:* Dodatkowa kontrola zapobiega dzieleniu przez zero.

*Obliczenia:* Użyta komenda `bc` (basic calculator) do precyzyjnych obliczeń arytmetycznych.

== 2. Struktura kodu

=== 2.1 Główne etapy

```bash
read -p "Podaj pierwszą liczbę: " num1
read -p "Podaj operator (+, -, *, /): " operator
read -p "Podaj drugą liczbę: " num2
```

Pobieranie danych od użytkownika za pomocą `read`.

```bash
if ! [[ "$num1" =~ ^-?[0-9]+\.?[0-9]*$ ]]; then
    echo "Błąd: '$num1' nie jest liczbą!"
    exit 1
fi
```

Walidacja przy użyciu wyrażenia regularnego (regex).

```bash
case $operator in
    +) result=$(echo "$num1 + $num2" | bc) ;;
    -) result=$(echo "$num1 - $num2" | bc) ;;
    *) echo "Błąd: Nieznany operator"; exit 1 ;;
esac
```

Rozgałęzienie warunkowe dla każdej operacji.

=== 2.2 Użyte polecenia

#table(
  columns: 2,
  [*Komenda*], [*Przeznaczenie*],
  [`read`], [Pobieranie danych z wejścia],
  [`[[ ]]`], [Test warunkowy z regex],
  [`echo`], [Wyświetlanie tekstu],
  [`bc`], [Kalkulator systemu (obsługuje zmiennoprzecinkowe)],
  [`case`], [Instrukcja warunkowa wielokierunkowa],
)

== 3. Przykład użycia

Uruchomienie programu:
```
$ bash kalkulator.sh
=== KALKULATOR BASH ===
Obsługiwane operacje: +, -, *, /

Podaj pierwszą liczbę: 15
Podaj operator (+, -, *, /): +
Podaj drugą liczbę: 8
15 + 8 = 23
Obliczenia zakończone.
```

== 4. Wnioski

Program demonstruje:
- Interakcję z użytkownikiem w Bashu
- Walidację danych wejściowych
- Obsługę błędów
- Wykorzystanie wyrażeń regularnych
- Pracę z wieloma poleceniami systemowymi

Kalkulator stanowi podstawę dla bardziej zaawansowanych operacji skryptowych.
