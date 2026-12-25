import Mathlib.Tactic.Ring

-- # Mathlib ve otomatik ispat taktikleri

-- Sabahki giriş oturumunda hiçbir modül yüklememiştik.
-- Şimdi Mathlib'den `ring` taktiğini içe aktarıyoruz.
-- Otomatik taktikler ispatı sizin yerinize üretir
-- ama Lean'in çekirdeği üretilen ispatı yine adım adım denetler.

-- ## `simp`: sadeleştirme

-- Sabah `0 + n = n` ifadesi `rfl` ile kapanmamıştı.
-- `simp`, kütüphanedeki hazır sadeleştirme kurallarını uygular.

example (n : ℕ) : 0 + n * 1 = n := by
  simp

-- Hangi kuralların kullanıldığını görmek için `simp?` deneyebilirsiniz.
example (k : ℕ) : 0 + ((k + 1) - 1) * 1 = k := by
  sorry

-- ## `ring`: cebirsel eşitlikler

-- `a + b = b + a` tek yönlü bir sadeleştirme olmadığı için `simp` ile kapanmaz:
-- example (a b : ℕ) : a + b = b + a := by simp

-- `ring` hazır kuralları sıralamak yerine iki tarafı standart biçime getirir;
-- Natural Number Game'deki çoğu eşitliği tek satırda kapatır.

example (a b : ℕ) : a + b = b + a := by
  ring

example (a b : ℕ) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by
  ring

-- `ring` yerel varsayımları kendiliğinden kullanmaz.
example (a b : ℕ) (h : a = b) : a + 1 = b + 1 := by
  sorry

-- ## Mathlib'den hazır teorem kullanmak

-- `#check` ile bir kütüphane teoreminin girdilerini ve sonucunu okuyabilirsiniz.
#check Nat.mul_add
#check Nat.mul_one

-- Bu örneği önce `rw` ile hazır teoremleri kullanarak, sonra `ring` ile deneyin.
-- Kütüphanede tek adımlık hazır bir teorem aramak için `exact?` da deneyebilirsiniz.
example (a b : ℕ) : a * (b + 1) = a * b + a := by
  sorry

-- ## Taktikleri birleştirin

example (n k : ℕ) : n = 2 * k → n ^ 2 = 4 * k ^ 2 := by
  sorry
