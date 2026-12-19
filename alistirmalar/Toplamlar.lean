import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Sort
import Mathlib.Tactic.Cases
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Intervals

/-! # Sonlu kümeler ve toplamlar

`Finset.range n`, n'den küçük doğal sayıların kümesidir.
-/

#eval Finset.range 4
-- {0, 1, 2, 3}
#eval ∑ i ∈ Finset.range 4, i
-- 0 + 1 + 2 + 3 = 6
#eval ∑ i ∈ Finset.range 4, (2 * i + 1)
-- 1 + 3 + 5 + 7 = 16 = 4 ^ 2

def tekToplam (n : ℕ) : ℕ :=
  ∑ i ∈ Finset.range n, (2 * i + 1)

#eval tekToplam 4
#eval tekToplam 5
#eval tekToplam 0

-- # İlk n tek sayının toplamı
-- ## İspat 1: Tümevarım ile ispat
-- kendime not: sunuma gec

#check Finset.sum_range_succ

lemma siradakiTek (n : ℕ) :
    tekToplam (n + 1) = tekToplam n + (2 * n + 1) := by
  sorry

theorem tekToplamKare (n : ℕ) : tekToplam n = n ^ 2 := by
  induction' n with d hd
  · sorry
  · sorry

-- ## İspat 2: Gauss toplam formülü ile ispat
-- kendime not: sunuma don

-- Gauss toplam formülü:
#check Finset.sum_range_id_mul_two
-- (0 + 1 + ... + (n - 1)) * 2 = n * (n - 1)

#eval (0 : ℕ) - 1
-- Lean dokümantasyonu: "For natural numbers, this operator saturates at 0: a - b = 0 when a ≤ b."
-- Bu gibi durumlarda `ring` çalışmayabilir. Doğal sayılardaki `-` işleminden
-- kurtulmak için `cases'` ile 0 ve k + 1 durumlarına ayırabilirsiniz.

lemma kareOzdesligi (n : ℕ) : n * (n - 1) + n = n ^ 2 := by
  cases' n with k
  · sorry
  · sorry

#check Finset.sum_add_distrib
#check Finset.mul_sum

theorem tekToplamKareAlternatif (n : ℕ) : tekToplam n = n ^ 2 := by
  sorry
