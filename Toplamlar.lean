import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Sort
import Mathlib.Tactic.Cases
import Mathlib.Tactic.Ring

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

#check Finset.sum_range_succ

lemma siradakiTek (n : ℕ) :
    tekToplam (n + 1) = tekToplam n + (2 * n + 1) := by
  sorry

theorem tekToplamKare (n : ℕ) : tekToplam n = n ^ 2 := by
  induction' n with d hd
  · sorry
  · sorry

-- # Ek alıştırmalar

lemma kareninKoku (a : ℕ) : Nat.sqrt (a ^ 2) = a := by
  sorry

lemma karelerEsitse (a b : ℕ) (h : a ^ 2 = b ^ 2) : a = b := by
  sorry

theorem terimSayisiniBul (n : ℕ) : tekToplam n = 49 → n = 7 := by
  sorry
