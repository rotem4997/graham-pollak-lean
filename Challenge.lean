module

public import Mathlib

/-!
# The Graham–Pollak theorem — statement

The edge set of the complete graph $K_n$ cannot be partitioned into fewer than $n - 1$ complete
bipartite subgraphs, and $n - 1$ suffice: the biclique partition number of $K_n$ is $n - 1$.

The definitions below are copied verbatim from Google DeepMind's formal-conjectures repository
(`FormalConjectures/Wikipedia/AlonSaksSeymourConjecture.lean`), and the theorem has the same
name and statement as `AlonSaksSeymourConjecture.alon_saks_seymour_conjecture.variants.graham_pollak`
there. `completeGraph` is Mathlib's.

*Reference:* R. L. Graham and H. O. Pollak, *On the addressing problem for loop switching*, Bell
System Tech. J. **50** (1971), 2495–2519.
-/

@[expose] public section

open SimpleGraph Finset

namespace AlonSaksSeymourConjecture

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Membership of the (unordered) pair `u, v` in the biclique with sides `A` and `B`. -/
def InBiclique (A B : Finset V) (u v : V) : Prop :=
  (u ∈ A ∧ v ∈ B) ∨ (u ∈ B ∧ v ∈ A)

/-- A family of `k` bicliques with sides `A i`, `B i` is a **biclique partition** of `G` if the
sides are disjoint and every edge of `G` lies in exactly one of the bicliques (and every
biclique pair is an edge of `G`). -/
structure IsBicliquePartition (G : SimpleGraph V) (k : ℕ) (A B : Fin k → Finset V) : Prop where
  disjoint : ∀ i, Disjoint (A i) (B i)
  adj_iff : ∀ u v, G.Adj u v ↔ ∃ i, InBiclique (A i) (B i) u v
  unique : ∀ u v i j, InBiclique (A i) (B i) u v → InBiclique (A j) (B j) u v → i = j

/-- The **biclique partition number** `bp(G)`: the least number of edge-disjoint complete
bipartite subgraphs whose edge sets partition `E(G)`. -/
noncomputable def bicliquePartitionNumber (G : SimpleGraph V) : ℕ :=
  sInf {k | ∃ A B : Fin k → Finset V, IsBicliquePartition G k A B}

end AlonSaksSeymourConjecture

/-- **The Graham–Pollak theorem** (1971): $\operatorname{bp}(K_n) = n - 1$. -/
theorem AlonSaksSeymourConjecture.alon_saks_seymour_conjecture.variants.graham_pollak (n : ℕ) :
    AlonSaksSeymourConjecture.bicliquePartitionNumber (completeGraph (Fin n)) = n - 1 := by
  sorry
