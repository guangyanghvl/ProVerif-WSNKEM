#!/bin/sh
# usage: ./run_all.sh   (needs proverif on PATH; tested syntax target: ProVerif 2.05)
for s in base chcomp ndcomp epcomp both fs window; do
  cat wk_common.pv wk_scn_$s.pv > model_$s.pv
  echo "=== $s ==="
  proverif model_$s.pv 2>&1 | grep -E "^(RESULT|Error|Warning|File)" 
done
