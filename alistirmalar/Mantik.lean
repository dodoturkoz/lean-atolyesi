-- # Varsayımlar ve mantıksal çıkarım

-- ## `exact` taktiği

-- `P` bir önermedir, `hp` ise bu önermenin bir ispatıdır.
-- `exact`, tipi hedefle aynı olan bir terimle hedefi kapatır.
example (P : Prop) (hp : P) : P := by
  exact hp

-- `f`, `P`'nin bir ispatını (`P` tipinde bir terimi) alıp `Q`'nun bir ispatını verir.
example (P Q : Prop) (f : P → Q) (hp : P) : Q := by
  sorry

-- ## `apply` taktiği

-- Aynı önermeyi bu kez hedeften geriye doğru giderek ispatlayın.
-- `apply f` yazın. Yeni hedefiniz nedir? Hangi varsayımla hedefi kapatabilirsiniz?
example (P Q : Prop) (f : P → Q) (hp : P) : Q := by
  sorry

-- ## `intro` taktiği

-- `P → P` önermesini ispatlamak için önce `P`'yi varsayın.
-- `intro hp` yazın. Varsayımlarınıza ne eklendi? Yeni hedefiniz nedir?
example (P : Prop) : P → P := by
  sorry

-- Öğrendiğiniz taktikleri birleştirerek `P → R` önermesini ispatlayın.
example (P Q R : Prop) (f : P → Q) (g : Q → R) : P → R := by
  sorry
