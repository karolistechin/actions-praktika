#!/usr/bin/env bash

PASS=0
FAIL=0
KODAS=0

REZULTATAS=$(./oras.sh -10) || KODAS=$?

if [[ "$REZULTATAS" == "Šalta" && "$KODAS" -eq 0 ]]; then
	echo "✅ Testas pavyko -10: Šalta, kodas: $KODAS"
	PASS=$((PASS + 1))
else
	echo "❌  Testas nepavyko -10: kodas: $KODAS"
	FAIL=$((FAIL + 1))
fi

#Tikrinam kai temperatura nuo 0 iki 15

KODAS=0

REZULTATAS=$(./oras.sh 10) || KODAS=$?

if [[ "$REZULTATAS" == "Vėsu" && "$KODAS" -eq 0 ]]; then
        echo "✅ Testas pavyko 10: Vėsu, kodas: $KODAS"
        PASS=$((PASS + 1))
else
        echo "❌ Testas nepavyko 10: kodas: $KODAS"
        FAIL=$((FAIL + 1))
fi

#Tirkiname kai temperatyra auksciau negu 20
KODAS=0

REZULTATAS=$(./oras.sh 20) || KODAS=$?

if [[ "$REZULTATAS" == "Šilta" && "$KODAS" -eq 0 ]]; then
        echo "✅ Testas pavyko 20: Šilta, kodas: $KODAS"
        PASS=$((PASS + 1))
else
        echo "❌ Testas nepavyko 20: kodas: $KODAS"
        FAIL=$((FAIL + 1))
fi

#Tirkiname kai  be argumentu arba argumentu daugiau nei 1
KODAS=0

REZULTATAS=$(./oras.sh 2>&1) || KODAS=$?

if [[ "$REZULTATAS" == "Naudojimas: ./oras.sh <temperatura>" && "$KODAS" -eq 1 ]]; then
        echo "✅ Testas be argumentu pavyko kodas: $KODAS"
        PASS=$((PASS + 1))
else
        echo "❌ Testas nepavyko, kodas: $KODAS"
        FAIL=$((FAIL + 1))
fi


echo "Pavyko testu $PASS / $((PASS + FAIL))"
if [[ "$FAILL" -gt 0 ]]; then
	exit 1
fi
exit 0
