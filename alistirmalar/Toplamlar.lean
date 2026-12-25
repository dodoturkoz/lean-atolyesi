import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Sort
import Mathlib.Tactic.Cases
import Mathlib.Tactic.Ring

/-! # Sonlu kümeler ve toplamlar

`Finset ℕ`, doğal sayılardan oluşan sonlu kümelerin tipidir.
`Finset.range n` ise n'den küçük doğal sayıların kümesini verir.
-/

def ornekKume : Finset ℕ := {2, 5, 7}

#eval ornekKume
#eval ∑ x ∈ ornekKume, x
-- 2 + 5 + 7 = 14

#eval Finset.range 4
-- {0, 1, 2, 3}

def tekToplam (n : ℕ) : ℕ :=
  ∑ i ∈ Finset.range n, (2 * i + 1)

#eval tekToplam 4
-- 1 + 3 + 5 + 7 = 16 = 4 ^ 2
#eval tekToplam 5
#eval tekToplam 0

-- ## Son terimi ayırın
-- Dört terimden beş terime geçerken hangi tek sayıyı eklediniz?

#check Finset.sum_range_succ

lemma siradakiTek (n : ℕ) :
    tekToplam (n + 1) = tekToplam n + (2 * n + 1) := by
  unfold tekToplam
  sorry

-- ## İlk n pozitif tek sayının toplamının n² olduğunu tümevarımla ispatlayın
-- Ardıl adımında `hd` varsayımını kullanmak için hedefte hangi toplamı görmeniz gerekir?
theorem tekToplamKare (n : ℕ) : tekToplam n = n ^ 2 := by
  induction' n with d hd
  · sorry
  · sorry
