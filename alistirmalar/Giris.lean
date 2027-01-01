-- # Lean'e giriş

-- `#check` ifadenin tipini gösterir.
-- `#eval` ifadenin değerini hesaplar.
-- `#print` ifadenin tanımını gösterir.

#check 3            -- 3 : Nat
#check true         -- Bool.true : Bool
#check "Merhaba"    -- "Merhaba" : String
#check (2 + 3)      -- 2 + 3 : Nat
#check ['h', 'e', 'l', 'l', 'o']
#eval 2 + 3         -- 5
#eval true && false -- false
#print Nat

-- ## Tanımlar

-- `def` ile bir fonksiyon tanımlayabilirsiniz.
-- `ikiKati` fonksiyonu bir doğal sayı alır ve iki katını verir.
def ikiKati (n : Nat) : Nat := n + n

#check (ikiKati)

-- Aynı fonksiyonu tipini açıkça belirterek de yazabilirsiniz:
def ikiKati' : Nat → Nat := fun n => n + n

-- `def` ile sabit bir değere de ad verebilirsiniz.
def ornekSayi : Nat := 5
#eval ikiKati ornekSayi
#eval ikiKati (ikiKati 3)

-- ## Önermeler ve ispatlar

#check (ikiKati 3 == 7)  -- ikiKati 3 == 7 : Bool
#eval ikiKati 3 == 7     -- false
#check (ikiKati 3 = 6)   -- ikiKati 3 = 6 : Prop
-- `Prop`, yalnızca doğru ifadelerin değil, tüm matematiksel önermelerin tipidir.
-- Yanlış bir önerme de `Prop` tipindedir, yalnızca ispatı yoktur.
#check (ikiKati 3 = 7)   -- ikiKati 3 = 7 : Prop

-- `example` ile bir önermeyi ad vermeden ifade edebilir ve ispatlayabilirsiniz.
-- `by` ile taktik moduna geçersiniz.
-- İmleci `by` sözcüğünün hemen sonuna getirin. Her adımdan sonra
-- Infoview panelinde `⊢` işaretinin sağındaki hedefi okuyun.
-- Eşitliğin iki tarafı tanımsal olarak eşitse `rfl` hedefi kapatır.
example (n : Nat) : ikiKati n = n + n := by
  unfold ikiKati
  rfl

example : ikiKati 3 = 6 := by rfl

-- example : ikiKati 3 = 7 := by rfl

-- ## Varsayımlar

-- `h : x = y` ifadesinde `h`, `x = y` önermesinin bir ispatıdır.
-- `rw [h]` taktiği hedefteki `x` yerine `y` yazar.

example (x y : Nat) (h : x = y) : ikiKati x = ikiKati y := by
  rw [h]

-- `theorem` ile ispatladığınız önermeye daha sonra kullanmak için bir ad verebilirsiniz.
-- `sorry`, tamamlanması gereken bir ispat için geçici bir yer tutucudur ve uyarı verir.

theorem ikiKatlariEsit (x y z : Nat) (h1 : x = y) (h2 : y = z) :
    ikiKati x = ikiKati z := by
  sorry

-- Bir eşitliği sağdan sola kullanmak için `rw [← h1]` yazabilirsiniz.
-- `←` için `\l` yazıp boşluk bırakın.
theorem ikiKatlariEsitTers (x y z : Nat) (h1 : y = x) (h2 : y = z) :
    ikiKati x = ikiKati z := by
  sorry

-- ## Tanımsal eşitlik ile ispatlanabilir eşitlik farkı

-- Matematikte bariz görünen her eşitlik `rfl` ile kapanmaz.

example (n : Nat) : n + 0 = n := by rfl

-- example (n : Nat) : 0 + n = n := by rfl

-- Doğal sayılarda toplamanın (`Nat.add`) tanımı...
-- Natural Number Game!
