import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Sort
import Mathlib.Tactic.Cases
import Mathlib.Tactic.Ring

/-! # Sonlu kümeler ve toplamlar

`Finset.range n`, n'den küçük doğal sayıların kümesidir.
Her örnekte önce sonucu tahmin edin, sonra Lean'in çıktısıyla karşılaştırın.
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

-- ## Son terimi ayırın
-- Dört terimden beş terime geçerken hangi tek sayıyı eklediniz?

#check Finset.sum_range_succ

lemma siradakiTek (n : ℕ) :
    tekToplam (n + 1) = tekToplam n + (2 * n + 1) := by
  sorry

-- ## İlk n pozitif tek sayının toplamının n² olduğunu tümevarımla ispatlayın
-- Ardıl adımında `hd` varsayımını kullanmak için hedefte hangi toplamı görmeniz gerekir?
theorem tekToplamKare (n : ℕ) : tekToplam n = n ^ 2 := by
  induction' n with d hd
  · sorry
  · sorry
