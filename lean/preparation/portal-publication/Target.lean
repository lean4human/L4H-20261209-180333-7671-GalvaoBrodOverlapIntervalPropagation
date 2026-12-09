import Mathlib.Analysis.InnerProductSpace.PiL2

open scoped InnerProductSpace

/-- The three-state upper bound from Eq. (2). -/
noncomputable def galvaoBrodUpper (x y : ℝ) : ℝ :=
  (Real.sqrt (x * y) + Real.sqrt ((1 - x) * (1 - y))) ^ 2

/-- The three-state lower bound from Eq. (3). -/
noncomputable def galvaoBrodLower (x y : ℝ) : ℝ :=
  if 1 < x + y then (Real.sqrt (x * y) - Real.sqrt ((1 - x) * (1 - y))) ^ 2 else 0

/-- The squared overlap of two pure-state vectors. -/
noncomputable def galvaoBrodOverlap {n : ℕ} (u v : EuclideanSpace ℂ (Fin n)) : ℝ :=
  ‖inner ℂ u v‖ ^ 2

/-- A single family of unit vectors realizes all prescribed pairs. -/
def galvaoBrodRealizes {n m : ℕ} (i₀ j₀ : Fin m) (r : Fin m → Fin m → ℝ)
    (ψ : Fin m → EuclideanSpace ℂ (Fin n)) : Prop :=
  (∀ k, ‖ψ k‖ = 1) ∧ ∀ i j, i ≠ j →
    ({i, j} : Finset (Fin m)) ≠ {i₀, j₀} → galvaoBrodOverlap (ψ i) (ψ j) = r i j

/-- Feasible overlaps for the missing pair across all finite complex dimensions. -/
noncomputable def galvaoBrodFeasible (m : ℕ) (i₀ j₀ : Fin m) (r : Fin m → Fin m → ℝ) : Set ℝ :=
  {t | ∃ (n : ℕ) (ψ : Fin m → EuclideanSpace ℂ (Fin n)),
    galvaoBrodRealizes i₀ j₀ r ψ ∧ t = galvaoBrodOverlap (ψ i₀) (ψ j₀)}

/-- Lower endpoint of the common-neighbor interval intersection. -/
noncomputable def galvaoBrodProcLower (m : ℕ) (i₀ j₀ : Fin m) (r : Fin m → Fin m → ℝ) : ℝ :=
  sSup {t | ∃ k : Fin m, k ≠ i₀ ∧ k ≠ j₀ ∧ t = galvaoBrodLower (r k i₀) (r k j₀)}

/-- Upper endpoint of the common-neighbor interval intersection. -/
noncomputable def galvaoBrodProcUpper (m : ℕ) (i₀ j₀ : Fin m) (r : Fin m → Fin m → ℝ) : ℝ :=
  sInf {t | ∃ k : Fin m, k ≠ i₀ ∧ k ≠ j₀ ∧ t = galvaoBrodUpper (r k i₀) (r k j₀)}

/-- Are both endpoints tight for every realizable instance with exactly one unknown pair? -/
def wishpool_target_prop : Prop :=
  ∀ (m : ℕ) (i₀ j₀ : Fin m) (r : Fin m → Fin m → ℝ), 3 ≤ m → i₀ ≠ j₀ →
    (galvaoBrodFeasible m i₀ j₀ r).Nonempty →
    galvaoBrodProcLower m i₀ j₀ r = sInf (galvaoBrodFeasible m i₀ j₀ r) ∧
      galvaoBrodProcUpper m i₀ j₀ r = sSup (galvaoBrodFeasible m i₀ j₀ r)
