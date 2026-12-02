# The Graham–Pollak theorem, in Lean 4

A machine-checked proof that **the edges of the complete graph Kₙ cannot be split into fewer
than n − 1 complete bipartite graphs, and n − 1 suffice**: bp(Kₙ) = n − 1
(Graham and Pollak, 1971).

## The statement

A biclique (complete bipartite graph) has two disjoint vertex sets A and B, with an edge between
every vertex of A and every vertex of B. Graham and Pollak met the question in telephone network
addressing: into how few bicliques can the edges of Kₙ be partitioned, with every edge in exactly
one of them? The answer is n − 1.

## The proof

- **Upper bound.** For each i < n − 1, take the star joining vertex i to every later vertex.
- **Lower bound** (Tverberg, 1982). Put a real number xᵤ on each vertex u. Since every edge lies
  in exactly one biclique (Aᵢ, Bᵢ),

  2 · Σᵢ (Σ_{u∈Aᵢ} xᵤ)(Σ_{v∈Bᵢ} xᵥ) = (Σᵤ xᵤ)² − Σᵤ xᵤ².

  With k < n − 1 bicliques, the k + 1 < n linear equations Σᵤ xᵤ = 0 and Σ_{u∈Aᵢ} xᵤ = 0 have a
  nonzero solution x. For that x the identity gives Σᵤ xᵤ² = 0, so x = 0, a contradiction.

No purely combinatorial proof of the lower bound is known; every known proof uses linear algebra.

## Lean

- `GrahamPollakLean/Basic.lean`: the whole proof, about 120 lines. It uses only the standard
  axioms `propext`, `Classical.choice` and `Quot.sound`.
- `GrahamPollak.bicliquePartitionNumber_completeGraph`: the main theorem. It has exactly the type
  of `alon_saks_seymour_conjecture.variants.graham_pollak` in Google DeepMind's
  [formal-conjectures](https://github.com/google-deepmind/formal-conjectures)
  (`FormalConjectures/Wikipedia/AlonSaksSeymourConjecture.lean`).

- `Challenge.lean`: the statement alone, with the definitions copied verbatim from
  formal-conjectures, so it can be audited without reading the proof. It imports only Mathlib.
- `Solution.lean`: the same statement, proved by the theorem above.
- `comparator.json` and `formalization.yaml`: metadata for the
  [Palomar](https://palomar-registry.org/) registry. `lake comparator` checks that
  `Solution.lean` proves exactly the statement in `Challenge.lean` using only the standard axioms.

Toolchain: Lean `v4.35.0-rc2` with Mathlib `v4.35.0-rc2`.

```bash
lake exe cache get
lake build
```

## References

- R. L. Graham and H. O. Pollak, *On the addressing problem for loop switching*, Bell System
  Tech. J. 50 (1971), 2495–2519.
- H. Tverberg, *On the decomposition of Kₙ into complete bipartite graphs*, J. Graph Theory 6
  (1982), 493–494.
- M. Aigner and G. M. Ziegler, *Proofs from THE BOOK*.
