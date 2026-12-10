import Mathlib

abbrev BeluhovOrderEightRing := MvPolynomial (Fin 4 ⊕ Fin 8) ℤ

abbrev BeluhovOrderEightField := FractionRing BeluhovOrderEightRing

noncomputable def beluhovOrderEightAlpha (j : Fin 4) : BeluhovOrderEightField :=
  algebraMap BeluhovOrderEightRing BeluhovOrderEightField (MvPolynomial.X (Sum.inl j))

noncomputable def beluhovOrderEightSeed (j : Fin 8) : BeluhovOrderEightField :=
  algebraMap BeluhovOrderEightRing BeluhovOrderEightField (MvPolynomial.X (Sum.inr j))

def beluhovOrderEightIsMaster (s : ℤ → BeluhovOrderEightField) : Prop :=
  (∀ j : Fin 8, s (Int.ofNat j.val) = beluhovOrderEightSeed j) ∧
  (∀ i : ℤ, s i ≠ 0) ∧
  (∀ i : ℤ, s i * s (i + 8) =
    beluhovOrderEightAlpha 0 * s (i + 1) * s (i + 7) +
    beluhovOrderEightAlpha 1 * s (i + 2) * s (i + 6) +
    beluhovOrderEightAlpha 2 * s (i + 3) * s (i + 5) +
    beluhovOrderEightAlpha 3 * s (i + 4) ^ 2)

def beluhovOrderEightInfiniteDiamondRank (s : ℤ → BeluhovOrderEightField) : Prop :=
  ∀ r : ℕ,
    ∃ (parity : Fin 2) (u v : Fin (r + 1) → ℤ),
      Function.Injective u ∧ Function.Injective v ∧
        Matrix.det (show Matrix (Fin (r + 1)) (Fin (r + 1)) BeluhovOrderEightField from
          fun a b => s (u a + v b + Int.ofNat parity.val) * s (v b - u a)) ≠ 0

def wishpool_target_prop : Prop :=
  ∃ s : ℤ → BeluhovOrderEightField,
    beluhovOrderEightIsMaster s ∧ beluhovOrderEightInfiniteDiamondRank s
