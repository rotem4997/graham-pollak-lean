module

public import GrahamPollakLean

/-!
# Proof

Comparator checks that this declaration has exactly the statement of its counterpart in
`Challenge.lean`. The proof is `GrahamPollak.bicliquePartitionNumber_completeGraph` in `GrahamPollakLean/Basic.lean`.
-/

public section

open SimpleGraph

/-- **The Graham–Pollak theorem** (1971): $\operatorname{bp}(K_n) = n - 1$. -/
theorem AlonSaksSeymourConjecture.alon_saks_seymour_conjecture.variants.graham_pollak (n : ℕ) :
    AlonSaksSeymourConjecture.bicliquePartitionNumber (completeGraph (Fin n)) = n - 1 :=
  GrahamPollak.bicliquePartitionNumber_completeGraph n
