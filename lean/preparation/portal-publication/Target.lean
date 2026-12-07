import Mathlib

/-!
Peter Kagey, "Expected value of letters of permutations with a given number of
k-cycles" (2021), Conjecture 5.2. The major index and the one-based mean
follow trureturing (Apache-2.0), revision 2a18e828bc7b15ae071a647b3d99409b5c09c921.
-/

def KageyMaj.descentAt {n : ℕ} (π : Equiv.Perm (Fin n)) (i : Fin n) : ℕ :=
  if h : i.val + 1 < n then if π ⟨i.val + 1, h⟩ < π i then 1 else 0 else 0

def KageyMaj.majorIndex {n : ℕ} (π : Equiv.Perm (Fin n)) : ℕ :=
  ∑ i : Fin n, (i.val + 1) * KageyMaj.descentAt π i

def KageyMaj.count (n k : ℕ) : ℕ :=
  (Finset.univ.filter fun π : Equiv.Perm (Fin n) => KageyMaj.majorIndex π = k).card

def KageyMaj.mean (n k : ℕ) : ℚ :=
  (∑ π ∈ Finset.univ.filter (fun π : Equiv.Perm (Fin n) => KageyMaj.majorIndex π = k),
    ((if h : 0 < n then (π ⟨0, h⟩).val + 1 else 0 : ℕ) : ℚ)) / (KageyMaj.count n k : ℚ)

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 0 < k → ∃ P Q : Polynomial ℚ,
    P.Monic ∧ Q.Monic ∧ P.natDegree = k + 1 ∧ Q.natDegree = k ∧
    ∀ n : ℕ, k ≤ n → KageyMaj.count n k ≠ 0 →
      Q.eval (n : ℚ) ≠ 0 ∧ KageyMaj.mean n k = P.eval (n : ℚ) / ((k + 1 : ℚ) * Q.eval (n : ℚ))
