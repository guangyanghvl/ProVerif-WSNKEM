# WSNKEM ProVerif models (not run in the sandbox; ProVerif could not be installed there)

Run:  ./run_all.sh      (needs `proverif` on PATH, written for ProVerif 2.05)
It builds model_<scenario>.pv = wk_common.pv + wk_scn_<scenario>.pv and prints the RESULT lines.

Queries per model, in this order in the output:
  Q1  inj-event NodeAccept(idA) => CHSent   C -> N authentication, honest node
  Q1x same for any node incl. captured X    KCI at X when sk_C unknown; lost by definition if sk_C also leaked
  Q2  inj-event CHAccept(hon) => NodeAccept N -> C authentication (honest node)
  Q3  attacker(sNode)                       session-key secrecy, node side
  Q4  attacker(sCH)                         session-key secrecy, C side (honest node)
  4 sanity queries "event(...)": must be FALSE (= reachable), otherwise the "holds" are vacuous.

Expected results (derived by hand from Table I; to be confirmed by the run):
  scenario  Q1     Q2     Q3(N secr)  Q4(C secr)   Table I row     (Q1x differs only in chcomp: false, because X holds K_X and sk_C is leaked)
  base      true   true   true        true         Outsider, Captured sensor, Forged ADV
  chcomp    true   true   true        true         CH static-key exposure
  ndcomp    true   FALSE  true        FALSE (*)    Node-key exposure
  epcomp    true   true   true        true         Period-key exposure
  both      FALSE  FALSE  FALSE       FALSE        Combined CH and node keys
  fs        true   true   true        true         Later key exposure
  window    true   true   FALSE       FALSE        Compromise within the period
  (*) with K_N public the attacker can itself play the honest node to C, so C-side secrecy of
      "its" session is lost by definition; only Q1 and Q3 are meaningful in this row.

Not modelled (state this in the paper): resumption (row "Resumption-state exposure"),
cluster-head capture as a separate scenario (= window for past sessions + both for future ones),
several periods, identity hiding (identity is in clear in M1), denial of service.
The captured sensor X (K_X public) and a forged/attacker-supplied ADV are part of every scenario.
Leaks "after the sessions" use `phase 1`, as in the earlier session/epoch models.
