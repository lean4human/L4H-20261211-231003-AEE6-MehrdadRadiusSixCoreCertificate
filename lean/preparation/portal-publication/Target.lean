import Mathlib

def wishpool_target_prop : Prop :=
  let coordinateRange : Finset ℤ := Finset.Icc (-6 : ℤ) 6
  let directions : Finset (ℤ × ℤ) :=
    (coordinateRange.product coordinateRange).filter fun d =>
      (0 < d.1 ∨ (d.1 = 0 ∧ 0 < d.2)) ∧ Nat.gcd d.1.natAbs d.2.natAbs = 1
  let multiplicity (d : ℤ × ℤ) : ℕ :=
    6 / max d.1.natAbs d.2.natAbs
  let inHull (p : ℤ × ℤ) : Prop :=
    ∃ weights : (ℤ × ℤ) → ℝ,
      (∀ d ∈ directions, 0 ≤ weights d ∧ weights d ≤ (multiplicity d : ℝ)) ∧
      (p.1 : ℝ) = directions.sum (fun d => weights d * (d.1 : ℝ)) ∧
      (p.2 : ℝ) = directions.sum (fun d => weights d * (d.2 : ℝ))
  ∀ (translation : ℤ × ℤ) (S : Finset (ℤ × ℤ)),
    S.Nonempty →
    (∀ p ∈ S, inHull (p.1 - translation.1, p.2 - translation.2)) →
    (∀ p ∈ S,
      85 ≤ (S.filter fun q => (q.1 - p.1).natAbs ≤ 6 ∧ (q.2 - p.2).natAbs ≤ 6).card) →
    4560 ≤ S.card
