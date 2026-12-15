#!/usr/bin/env bash


if [[ "$#" -ne 1 ]]; then
	echo "Naudojimas: $0 <temperatura>" >&2
	exit 1
fi

if [[ "$@" -lt 0 ]]; then
	echo "Šalta"
elif [[ "$1" -ge 0 && "$1" -le 15 ]]; then
	echo "Vėsu"
else
	echo "Šilta" 
fi
