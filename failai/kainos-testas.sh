#!/usr/bin/env bash
S=./kaina.sh

echo "Testas: $S"

OUT=$("$S" 0 2>/dev/null)

if [[ "$OUT" == $'0' ]]; then
        echo "✅ 0 Isvestis sutapo"

else
        echo "❌ 0 isvestis nesutapo"
	FAIL=$((FAIL + 1))
fi


OUT=$("$S" 30 2>/dev/null)

if [[ "$OUT" == $'0' ]]; then
        echo "✅ 30 Isvestis sutapo"

else
        echo "❌ 30 isvestis nesutapo"
	FAIL=$((FAIL + 1))
fi


OUT=$("$S" 31 2>/dev/null)

if [[ "$OUT" == $'2' ]]; then
        echo "✅ 31 Isvestis sutapo"

else
        echo "❌ 31 isvestis nesutapo"
	FAIL=$((FAIL + 1))
fi


OUT=$("$S" 120 2>/dev/null)

if [[ "$OUT" == $'2' ]]; then
        echo "✅ 120 Isvestis sutapo"

else
        echo "❌ 120 isvestis nesutapo"
	FAIL=$((FAIL + 1))
fi


OUT=$("$S" 121 2>/dev/null)

if [[ "$OUT" == $'5' ]]; then
        echo "✅ 121 Isvestis sutapo"

else
        echo "❌ 121 isvestis nesutapo"
	FAIL=$((FAIL + 1))
fi


if [[ "$FAIL" > 0 ]]; then
        exit 1
else
	echo "Kainos patikros pavyko"
	exit 0
fi


