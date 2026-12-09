import Mathlib

open scoped BigOperators

/-- Edge `i` joins player `i` to `finRotate P i`. -/
def OddPolygonGame.IsMatching (P : ℕ) (M : Finset (Fin P)) : Prop :=
  ∀ i ∈ M, finRotate P i ∉ M

/-- The input is true exactly at endpoints of matching edges. -/
def OddPolygonGame.matchingInput (P : ℕ) (M : Finset (Fin P)) : Fin P → Bool :=
  fun i => decide (i ∈ M ∨ (finRotate P).symm i ∈ M)

/-- Even local triples, even middle parity, and the source matching rule. -/
def OddPolygonGame.wins (P : ℕ) (s : Fin P → Bool → Bool × Bool × Bool) (x : Fin P → Bool) : Prop :=
  (∀ i, ((s i (x i)).1.toNat + (s i (x i)).2.1.toNat +
    (s i (x i)).2.2.toNat : ZMod 2) = 0) ∧
  (∑ i, ((s i (x i)).2.1.toNat : ZMod 2)) = 0 ∧
  ∀ M : Finset (Fin P), OddPolygonGame.IsMatching P M → OddPolygonGame.matchingInput P M = x →
    (∑ i ∈ M, ((s i true).1.toNat + (s (finRotate P i) true).2.2.toNat : ZMod 2)) +
      (∑ i ∈ Finset.univ.filter (fun i => OddPolygonGame.matchingInput P M i = false),
        ((s i false).1.toNat : ZMod 2)) = (M.card : ZMod 2)

/-- Shared randomness is a probability weight on all local deterministic response tables. -/
noncomputable def OddPolygonGame.winProbability (P : ℕ) (μ : (Fin P → Bool → Bool × Bool × Bool) → ℝ) : ℝ := by
  classical
  exact ∑ s, μ s * ((Finset.univ.filter (OddPolygonGame.wins P s)).card : ℝ) / 2 ^ P

/-- The classical upper bound and deterministic attainment, for every odd polygon. -/
def wishpool_target_prop : Prop := by
  classical
  exact ∀ P : ℕ, Odd P → 3 ≤ P →
    (∀ μ : (Fin P → Bool → Bool × Bool × Bool) → ℝ,
      (∀ s, 0 ≤ μ s) → ∑ s, μ s = 1 →
      OddPolygonGame.winProbability P μ ≤ 1 - (Nat.fib (P - 1) : ℝ) / 2 ^ P) ∧
    ∃ s : Fin P → Bool → Bool × Bool × Bool,
      ((Finset.univ.filter (OddPolygonGame.wins P s)).card : ℝ) / 2 ^ P =
        1 - (Nat.fib (P - 1) : ℝ) / 2 ^ P
