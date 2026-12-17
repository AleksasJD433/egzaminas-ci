 #!/usr/bin/env bash

    s=./kaina.sh

    PASS=0
    FAIL=0
    KODAS=0

    # 1) 0
    GAUTA=$("$s" 0)
    if [[ "$GAUTA" == "0" ]]; then
            echo "✅ $GAUTA"
            PASS=$((PASS + 1))
    else
            echo "❌ laukta 0, gauta $GAUTA"
            FAIL=$((FAIL + 1))
    fi

    # 2) 30
    GAUTA=$("$s" 30)
    if [[ "$GAUTA" == "0" ]]; then
            echo "✅ $GAUTA"
            PASS=$((PASS + 1))
    else
            echo "❌ laukta 0, gauta $GAUTA"
            FAIL=$((FAIL + 1))
    fi

    # 3) 31
    GAUTA=$("$s" 31)
    if [[ "$GAUTA" == "2" ]]; then
            echo "✅ $GAUTA"
            PASS=$((PASS + 1))
    else
            echo "❌ laukta 2, gauta $GAUTA"
            FAIL=$((FAIL + 1))
    fi
    # 4) 120
    GAUTA=$("$s" 120)
    if [[ "$GAUTA" == "2" ]]; then
            echo "✅ $GAUTA"
            PASS=$((PASS + 1))
    else
            echo "❌ laukta 2, gauta $GAUTA"
            FAIL=$((FAIL + 1))
    fi
    # 5) 121
    GAUTA=$("$s" 121)
    if [[ "$GAUTA" == "5" ]]; then
            echo "✅ $GAUTA"
            PASS=$((PASS + 1))
    else
            echo "❌ laukta 5, gauta $GAUTA"
            FAIL=$((FAIL + 1))
    fi
    # 6) NAUDOJIMAS – instrukcija rodoma (2>&1 pagauna ir stderr)
    OUT=$("$s" 2>&1)
    KODAS=$?
    if [[ "$OUT" == Naudojimas* ]] && [[ $KODAS -eq 2 ]]; then
            echo "✅ naudojimas veikia"
            PASS=$((PASS + 1))
    else
            echo "❌ naudojimas neveikia: [$OUT]"
            FAIL=$((FAIL + 1))
    fi

    # --- PABAIGA ---
    echo "islaikyta $PASS/$((PASS + FAIL))"

    if [[ $FAIL -eq 0 ]]; then
            echo "Kainų patikros pavyko"
            exit 0
    else
            exit 1
    fi
