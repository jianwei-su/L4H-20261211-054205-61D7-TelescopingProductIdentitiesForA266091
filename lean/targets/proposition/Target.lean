import Mathlib

-- A266091 product identities (source, final paragraph of Section 2):
-- ∏_{1≤i≤j≤n} (i+j)/(i+j-1) = 2^n, and
-- ∏_{1≤i≤j≤n} (i+2j)/(i+j-1) = ∏_{j=1}^n (3j)!(j-1)!/((2j)!(2j-1)!) = ∏_{k=0}^n (3k)!/(n+k)!
def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    (∏ j ∈ Finset.Icc 1 n, ∏ i ∈ Finset.Icc 1 j,
        (((i : ℚ) + j) / ((i : ℚ) + j - 1))) = (2 : ℚ) ^ n ∧
    (∏ j ∈ Finset.Icc 1 n, ∏ i ∈ Finset.Icc 1 j,
        (((i : ℚ) + 2 * j) / ((i : ℚ) + j - 1)))
      = ∏ j ∈ Finset.Icc 1 n,
          ((Nat.factorial (3 * j) : ℚ) * (Nat.factorial (j - 1) : ℚ)
            / ((Nat.factorial (2 * j) : ℚ) * (Nat.factorial (2 * j - 1) : ℚ))) ∧
    (∏ j ∈ Finset.Icc 1 n,
          ((Nat.factorial (3 * j) : ℚ) * (Nat.factorial (j - 1) : ℚ)
            / ((Nat.factorial (2 * j) : ℚ) * (Nat.factorial (2 * j - 1) : ℚ))))
      = ∏ k ∈ Finset.range (n + 1),
          ((Nat.factorial (3 * k) : ℚ) / (Nat.factorial (n + k) : ℚ))
