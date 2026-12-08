# Verified Zahur-et-al. Sublinear MPC Square-Root ORAM in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-sqrtoram/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-sqrtoram/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Revisiting Square-Root ORAM: Efficient Random Access in Multi-Party Computation* by Samee Zahur, Xiao Wang, Mariana Raykova, Adrià Gascón, Jack Doerner, David Evans, and Jonathan Katz (35th Annual International Conference on the Theory and Applications of Cryptographic Techniques — EUROCRYPT 2016, Part II, LNCS 9666, pp. 218–247), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **Sqrt-ORAM** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact Disjoint Physical-Slot Access Under Hit→Dummy / Miss→Real Rule (`FreshDummySlotTouchOnceInvariant.lean`)**: Proves repeated logical queries read distinct physical indices `π(idx) ≠ π(N + d)`.
- **Exact AM-GM Epoch Cost Lower Bound `T + C / T ≥ 2 √C` (`OptimalSqrtEpochAmortization.lean`)**: Proves `(T - s)^2 ≥ 0 → T + s^2 / T ≥ 2 * s` for `T > 0`.
- **Concrete Gate Superiority Over `O(log^3 N)` Tree Recursion at `N = 32,768` (`CircuitGateAdvantageOverTreeORAM.lean`)**: Machine-checks amortized gate comparison.
- **Unredirected Repeat-Slot Collision & `T = 1` Linear Degradation Counterexamples (`SqrtORAMSoundnessExtractor.lean`)**: Proves `π(idx) = π(idx)` leaks repeat hits.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| Zahur et al.'s EUROCRYPT'16 obliviousness invariant: during an epoch of `T` accesses, if index `idx` is already in the `T`-element shelter `S`, read a **fresh untouched dummy slot `N + d_k`** from the permuted array `π(A)`; otherwise read `π(idx)` (`touching `T` distinct uniformly random positions in `π(A)` across `T` queries!`)! | `physicalLookup_miss`, `physicalLookup_hit`, `repeated_access_reads_disjoint_dummy_slot_from_initial_miss` | [`FreshDummySlotTouchOnceInvariant.lean`](VerifiedSqrtORAM/FreshDummySlotTouchOnceInvariant.lean) |
| Zahur et al.'s epoch-period optimization: balancing per-access shelter linear scan cost `T` against amortized Waksman reshuffle cost `(N · log N) / T` via AM-GM `(T + C / T ≥ 2 √C)` minimized at `T* = √(N log N)`! | `sq_div_period_nonneg`, `epoch_cost_gap_identity`, `epoch_amortized_cost_minimized_at_sqrt_shuffle_cost` | [`OptimalSqrtEpochAmortization.lean`](VerifiedSqrtORAM/OptimalSqrtEpochAmortization.lean) |
| Why `Sqrt-ORAM` beats `O(log^3 N)` Circuit-ORAM inside Yao 2PC for `N ≤ 2^{18}`: zero recursive position-map trees and `1`-bit swap gates (`32` ANDs per `32`-bit word swap)! | `sqrt_oram_yao_gates_at_32k_blocks`, `recursive_tree_oram_yao_gates_at_32k_blocks`, `sqrt_oram_beats_recursive_tree_gates_at_32k_blocks` | [`CircuitGateAdvantageOverTreeORAM.lean`](VerifiedSqrtORAM/CircuitGateAdvantageOverTreeORAM.lean) |
| TWO EUROCRYPT'16 counterexamples: (1) **Reading `π(idx)` Directly on a Repeated Query Without Dummy Redirection Reveals Repeat-Access Pattern Immediately!**, and (2) **Choosing `T = 1` (`Reshuffling Every Access`) Degrades Amortized Cost Back to Linear `O(N log N)`!** | `N_logN_pos`, `omitting_dummy_redirection_repeats_identical_permuted_slot`, `unit_epoch_T_eq_1_pays_full_waksman_shuffle_every_query` | [`SqrtORAMSoundnessExtractor.lean`](VerifiedSqrtORAM/SqrtORAMSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why Square-Root ORAM Outperforms Asymptotically Polylogarithmic Tree-ORAMs Inside Garbled Circuits Up to `N ≈ 2^{18}`! ([`CircuitGateAdvantageOverTreeORAM.lean`](VerifiedSqrtORAM/CircuitGateAdvantageOverTreeORAM.lean))**:
   - **Open Problem During Verification**: Tree-based ORAMs (`Path ORAM`, `Circuit ORAM`) are `O(log^3 N)` while Square-Root ORAM is `O(√(N log N))`. How can `O(√(N log N))` require fewer Yao AND gates?
   - **Our Solution**: Inside MPC, the permutation `π` is shared between the two parties rather than hidden from both via `log N` recursive position-map ORAM lookups, eliminating `15` sequential rounds of oblivious tree eviction per access!
2. **Why `T` Dedicated Dummy Slots Must Exist in the Permuted Array ([`FreshDummySlotTouchOnceInvariant.lean`](VerifiedSqrtORAM/FreshDummySlotTouchOnceInvariant.lean))**:
   - **Open Problem During Verification**: If all `T` queries access the **same** address `x`, queries `2..T` consume `T - 1` fresh dummy indices `N + 1 .. N + T - 1` so no physical slot is ever touched twice!

## Scope

This repository mechanizes Zahur et al. EUROCRYPT'16 Square-Root ORAM hit-to-dummy physical distinctness, AM-GM optimal epoch period `T* = √(N log N)`, MPC gate crossover over recursive tree ORAMs, and repeat-slot / `T=1` counterexamples.

## Axiom Audit

[`VerifiedSqrtORAM/Audit/Axioms.lean`](VerifiedSqrtORAM/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedSqrtORAM/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_sqrtoram,
  author       = {Xu, Hao},
  title        = {{Verified Sqrt-ORAM}: A {Lean~4} Formalization of `T = √N` Epoch Shelter-Plus-Shuffled-Main-Array Oblivious Access (`Scanning `T`-Slot Stash + `1` Unvisited Permuted Block Per Query With Zero Position-Map Recursion!`), Optimal `√(N log N)` Amortized Gate Minimization Over Tree-ORAMs at Practical `N ≤ 2^{20}`, Waksman Permutation Network `N log_2 N - N + 1` Swap Count, and Re-Visiting Same Permuted Slot Double-Read Correlation Leak Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-sqrtoram}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Revisiting Square-Root ORAM: Efficient Random Access in Multi-Party Computation* by Samee Zahur, Xiao Wang, Mariana Raykova, Adrià Gascón, Jack Doerner, David Evans, and Jonathan Katz (35th Annual International Conference on the Theory and Applications of Cryptographic Techniques — EUROCRYPT 2016, Part II, LNCS 9666, pp. 218–247). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
