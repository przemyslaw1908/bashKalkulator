#!/bin/bash

# Prosty kalkulator interaktywny w bashu

echo "=== KALKULATOR BASH ==="
echo "Obsługiwane operacje: +, -, *, /"
echo ""

# Pobieranie pierwszej liczby
read -p "Podaj pierwszą liczbę: " num1

# Sprawdzenie, czy to liczba
if ! [[ "$num1" =~ ^-?[0-9]+\.?[0-9]*$ ]]; then
    echo "Błąd: '$num1' nie jest liczbą!"
    exit 1
fi

# Pobieranie operatora
read -p "Podaj operator (+, -, *, /): " operator

# Pobieranie drugiej liczby
read -p "Podaj drugą liczbę: " num2

# Sprawdzenie, czy to liczba
if ! [[ "$num2" =~ ^-?[0-9]+\.?[0-9]*$ ]]; then
    echo "Błąd: '$num2' nie jest liczbą!"
    exit 1
fi

# Wykonywanie operacji
case $operator in
    +)
        result=$(echo "$num1 + $num2" | bc)
        echo "$num1 + $num2 = $result"
        ;;
    -)
        result=$(echo "$num1 - $num2" | bc)
        echo "$num1 - $num2 = $result"
        ;;
    \*)
        result=$(echo "$num1 * $num2" | bc)
        echo "$num1 * $num2 = $result"
        ;;
    /)
        if (( $(echo "$num2 == 0" | bc -l) )); then
            echo "Błąd: Dzielenie przez zero!"
            exit 1
        fi
        result=$(echo "scale=2; $num1 / $num2" | bc)
        echo "$num1 / $num2 = $result"
        ;;
    *)
        echo "Błąd: Nieznany operator '$operator'"
        exit 1
        ;;
esac

echo "Obliczenia zakończone."
