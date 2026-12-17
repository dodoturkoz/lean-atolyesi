# Matematiksel İspatlar için Lean Atölyesi

**20 Aralık 2026 Pazar · 10.00–16.00 · inzva Taksim Binası, İstanbul**

Atölyeyi [Matematiğin Peşinde](https://etkinlikler.matematiginpesinde.com/etkinlikler/matematiksel-ispatlar-icin-lean-atolyesi) ve [inzva](https://inzva.com/mathematics/lean-workshop) birlikte düzenliyor.

**Atölye eğitimcileri:** Abdullah Uyu ve Doğukan E. Türköz

Matematiksel bir ispatı bilgisayar yardımıyla nasıl doğrulayabiliriz? Bu atölyede Lean’i tanıyacak ve doğal sayıların bazı özelliklerini adım adım ispatlayacağız.

## Atölye öncesi okuma önerileri

Richard Hammack’ın [Book of Proof](https://richardhammack.github.io/BookOfProof/) adlı kitabına ve kitabın [İspat Yöntemleri](https://richardhammack.github.io/BookOfProof/Translations/Turkish/Turkish.html) başlıklı Türkçe çevirisine ücretsiz erişebilirsiniz.

Atölyeden önce tümevarım bölümünü okumanızı öneririz. Kitabın mantık bölümüne göz atmak da faydalı olabilir. Sayfa numaraları Türkçe baskıya aittir.

- **[Tümevarım ile İspat (10.1, s. 182–186)](https://richardhammack.github.io/BookOfProof/Translations/Turkish/Turkish.pdf#page=194)**
- **[Mantık (2. bölüm, s. 34–64)](https://richardhammack.github.io/BookOfProof/Translations/Turkish/Turkish.pdf#page=46)**

## Atölye programı

Atölyede [Lean Web](https://live.lean-lang.org/) ve [Natural Number Game][oyun] (NNG) kullanacağız. Bilgisayarınıza herhangi bir program kurmanız gerekmemektedir. Ancak isterseniz Lean’in lokal [kurulum seçeneklerine](#kurulum-seçenekleri) de bakabilirsiniz.

Lütfen atölyeye gelirken kendi bilgisayarınızı getirmeyi unutmayın.

| Saat | Konu | Sunan |
| --- | --- | --- |
| 10.00–10.15 | Biçimsel matematiğe giriş | Abdullah |
| 10.15–10.30 | [Lean arayüzüne giriş (Lean Web)][giris-web] | Doğukan |
| 10.30–11.10 | [NNG: Tutorial World][tutorial] | Ortak |
| 11.10–11.20 | Ara | |
| 11.20–12.00 | [NNG: Addition World][toplama] | Ortak |
| 12.00–13.00 | Öğle yemeği | |
| 13.00–13.15 | [NNG: Implication World][gerektirme] | Ortak |
| 13.15–13.40 | [Mathlib](https://leanprover-community.github.io/mathlib4_docs/) kütüphanesi ve bazı ispat taktikleri | Abdullah |
| 13.40–13.50 | Ara | |
| 13.50–14.25 | [Alıştırma: Tek sayıların toplamı (Lean Web)][toplamlar-web] · [Sunum](sunumlar/Toplamlar.pdf) | Doğukan |
| 14.25–15.00 | Öklid’in asal sayıların sonsuzluğu ispatı | Abdullah |
| 15.00–16.00 | Sosyal etkinlik | |

### Kurulum seçenekleri

Atölyede Lean Web kullanacağımız için bilgisayarınıza Lean kurmanız veya GitHub hesabı açmanız gerekmemektedir. Alıştırmaları kendi bilgisayarınızda çalıştırmak isterseniz aşağıdaki adımları uygulayabilirsiniz.

Öncelikle [Git](https://git-scm.com/downloads) ve [VS Code için Lean 4 eklentisinin](https://lean-lang.org/install/) bilgisayarınızda kurulu olduğundan emin olun. Eklentideki kurulum adımlarını tamamladıktan sonra terminalde aşağıdaki komutları sırayla çalıştırın.

```sh
git clone https://github.com/dodoturkoz/lean-atolyesi.git
cd lean-atolyesi
lake exe cache get
lake build
```

Ardından VS Code ile `lean-atolyesi` klasörünü açın. Alıştırma dosyaları [`alistirmalar/`](alistirmalar/) klasöründedir.

Alıştırmalardaki `sorry` uyarıları normaldir. Her ispatı tamamladığınızda ilgili uyarı kaybolacaktır.

Kurulum yapmadan [Mathematics in Lean projesini GitHub Codespaces üzerinden](https://github.com/leanprover-community/mathematics_in_lean#to-use-this-repository-with-github-codespaces) de açabilirsiniz. Bu seçenek için bir GitHub hesabı gerekir.

[oyun]: https://adam.math.hhu.de/g/leanprover-community/nng4
[tutorial]: https://adam.math.hhu.de/g/leanprover-community/nng4/tutorial
[toplama]: https://adam.math.hhu.de/g/leanprover-community/nng4/addition
[gerektirme]: https://adam.math.hhu.de/g/leanprover-community/nng4/implication

## Atölyeden sonra

Lean öğrenmeye devam etmek isterseniz aşağıdaki kaynaklardan yararlanabilirsiniz.

- [Natural Number Game][oyun]’e kaldığınız yerden devam edebilirsiniz.
- Diğer etkileşimli oyunlar için [Lean Game Server](https://adam.math.hhu.de/)
- Matematiksel ispat alıştırmaları için [Mathematics in Lean](https://leanprover-community.github.io/mathematics_in_lean/)
- Lean ile program yazmayı öğrenmek için [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)
- Lean’in teorik temellerini ve ispat yöntemlerini incelemek için [Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/)

[giris-web]: https://live.lean-lang.org/#code=--%20%23%20Lean%27e%20giri%C5%9F%0A%0A--%20%60%23check%60%20ifadenin%20tipini%20g%C3%B6sterir.%0A--%20%60%23eval%60%20ifadenin%20de%C4%9Ferini%20hesaplar.%0A%23check%203%20%20%20%20%20%20%20%20%20%20%20%20--%203%20%3A%20Nat%0A%23check%20true%20%20%20%20%20%20%20%20%20--%20Bool.true%20%3A%20Bool%0A%23check%20%22Merhaba%22%20%20%20%20--%20%22Merhaba%22%20%3A%20String%0A%23check%20%282%20%2B%203%29%20%20%20%20%20%20--%202%20%2B%203%20%3A%20Nat%0A%23eval%202%20%2B%203%20%20%20%20%20%20%20%20%20--%205%0A%23eval%20true%20%26%26%20false%20--%20false%0A%0A--%20%23%23%20Tan%C4%B1mlar%0A%0A--%20%60def%60%20ile%20bir%20fonksiyon%20tan%C4%B1mlayabilirsiniz.%0A--%20%60ikiKati%60%20fonksiyonu%20bir%20do%C4%9Fal%20say%C4%B1%20al%C4%B1r%20ve%20iki%20kat%C4%B1n%C4%B1%20verir.%0Adef%20ikiKati%20%28n%20%3A%20Nat%29%20%3A%20Nat%20%3A%3D%20n%20%2B%20n%0A%0A%23check%20ikiKati%20%20--%20ikiKati%20%28n%20%3A%20Nat%29%20%3A%20Nat%0A%0A--%20%60def%60%20ile%20sabit%20bir%20de%C4%9Fere%20de%20ad%20verebilirsiniz.%0Adef%20ornekSayi%20%3A%20Nat%20%3A%3D%205%0A%23eval%20ikiKati%20ornekSayi%20%20%20%20--%2010%0A%23eval%20ikiKati%20%28ikiKati%203%29%20%20--%2012%0A%0A--%20%23%23%20%C3%96nermeler%20ve%20ispatlar%0A%0A%23check%20%28ikiKati%203%20%3D%3D%207%29%20%20--%20ikiKati%203%20%3D%3D%207%20%3A%20Bool%0A%23eval%20ikiKati%203%20%3D%3D%207%20%20%20%20%20--%20false%0A%23check%20%28ikiKati%203%20%3D%206%29%20%20%20--%20ikiKati%203%20%3D%206%20%3A%20Prop%0A--%20%60Prop%60%2C%20yaln%C4%B1zca%20do%C4%9Fru%20ifadelerin%20de%C4%9Fil%2C%20t%C3%BCm%20matematiksel%20%C3%B6nermelerin%20tipidir.%0A--%20Yanl%C4%B1%C5%9F%20bir%20%C3%B6nerme%20de%20%60Prop%60%20tipindedir%2C%20yaln%C4%B1zca%20ispat%C4%B1%20yoktur.%0A%23check%20%28ikiKati%203%20%3D%207%29%20%20%20--%20ikiKati%203%20%3D%207%20%3A%20Prop%0A%0A--%20%60example%60%20ile%20bir%20%C3%B6nermeyi%20ad%20vermeden%20ifade%20edebilir%20ve%20ispatlayabilirsiniz.%0A--%20%60by%60%20ile%20taktik%20moduna%20ge%C3%A7ersiniz.%0A--%20%C4%B0mleci%20%60by%60%20s%C3%B6zc%C3%BC%C4%9F%C3%BCn%C3%BCn%20hemen%20sonuna%20getirin.%20Her%20ad%C4%B1mdan%20sonra%0A--%20Infoview%20panelinde%20%60%E2%8A%A2%60%20i%C5%9Faretinin%20sa%C4%9F%C4%B1ndaki%20hedefi%20okuyun.%0A--%20E%C5%9Fitli%C4%9Fin%20iki%20taraf%C4%B1%20tan%C4%B1msal%20olarak%20e%C5%9Fitse%20%60rfl%60%20hedefi%20kapat%C4%B1r.%0Aexample%20%28n%20%3A%20Nat%29%20%3A%20ikiKati%20n%20%3D%20n%20%2B%20n%20%3A%3D%20by%0A%20%20unfold%20ikiKati%0A%20%20rfl%0A%0Aexample%20%3A%20ikiKati%203%20%3D%206%20%3A%3D%20by%20rfl%0A%0A--%20example%20%3A%20ikiKati%203%20%3D%207%20%3A%3D%20by%20rfl%0A%0A--%20%23%23%20Varsay%C4%B1mlar%0A%0A--%20%60h%20%3A%20x%20%3D%20y%60%20ifadesinde%20%60h%60%2C%20%60x%20%3D%20y%60%20%C3%B6nermesinin%20bir%20ispat%C4%B1d%C4%B1r.%0A--%20%60rw%20%5Bh%5D%60%20takti%C4%9Fi%20hedefteki%20%60x%60%20yerine%20%60y%60%20yazar.%0A%0Aexample%20%28x%20y%20%3A%20Nat%29%20%28h%20%3A%20x%20%3D%20y%29%20%3A%20ikiKati%20x%20%3D%20ikiKati%20y%20%3A%3D%20by%0A%20%20rw%20%5Bh%5D%0A%0A--%20%60theorem%60%20ile%20ispatlad%C4%B1%C4%9F%C4%B1n%C4%B1z%20%C3%B6nermeye%20daha%20sonra%20kullanmak%20i%C3%A7in%20bir%20ad%20verebilirsiniz.%0A--%20%60sorry%60%2C%20tamamlanmas%C4%B1%20gereken%20bir%20ispat%20i%C3%A7in%20ge%C3%A7ici%20bir%20yer%20tutucudur%20ve%20uyar%C4%B1%20verir.%0A%0Atheorem%20ikiKatlariEsit%20%28x%20y%20z%20%3A%20Nat%29%20%28h1%20%3A%20x%20%3D%20y%29%20%28h2%20%3A%20y%20%3D%20z%29%20%3A%0A%20%20%20%20ikiKati%20x%20%3D%20ikiKati%20z%20%3A%3D%20by%0A%20%20sorry%0A%0A--%20Bir%20e%C5%9Fitli%C4%9Fi%20sa%C4%9Fdan%20sola%20kullanmak%20i%C3%A7in%20%60rw%20%5B%E2%86%90%20h1%5D%60%20yazabilirsiniz.%0A--%20%60%E2%86%90%60%20i%C3%A7in%20%60%5Cl%60%20yaz%C4%B1p%20bo%C5%9Fluk%20b%C4%B1rak%C4%B1n.%0Atheorem%20ikiKatlariEsitTers%20%28x%20y%20z%20%3A%20Nat%29%20%28h1%20%3A%20y%20%3D%20x%29%20%28h2%20%3A%20y%20%3D%20z%29%20%3A%0A%20%20%20%20ikiKati%20x%20%3D%20ikiKati%20z%20%3A%3D%20by%0A%20%20sorry%0A%0A--%20%23%23%20Tan%C4%B1msal%20e%C5%9Fitlik%20ile%20ispatlanabilir%20e%C5%9Fitlik%20fark%C4%B1%0A%0A--%20Matematikte%20bariz%20g%C3%B6r%C3%BCnen%20her%20e%C5%9Fitlik%20%60rfl%60%20ile%20kapanmaz.%0A%0Aexample%20%28n%20%3A%20Nat%29%20%3A%20n%20%2B%200%20%3D%20n%20%3A%3D%20by%20rfl%0A%0A--%20example%20%28n%20%3A%20Nat%29%20%3A%200%20%2B%20n%20%3D%20n%20%3A%3D%20by%20rfl%0A%0A--%20Do%C4%9Fal%20say%C4%B1larda%20toplaman%C4%B1n%20%28%60Nat.add%60%29%20tan%C4%B1m%C4%B1...%0A--%20Natural%20Number%20Game%21%0A
[toplamlar-web]: https://live.lean-lang.org/#code=import%20Mathlib.Algebra.BigOperators.Ring.Finset%0Aimport%20Mathlib.Data.Finset.Sort%0Aimport%20Mathlib.Tactic.Cases%0Aimport%20Mathlib.Tactic.Ring%0Aimport%20Mathlib.Algebra.BigOperators.Intervals%0A%0A%2F-%21%20%23%20Sonlu%20k%C3%BCmeler%20ve%20toplamlar%0A%0A%60Finset.range%20n%60%2C%20n%27den%20k%C3%BC%C3%A7%C3%BCk%20do%C4%9Fal%20say%C4%B1lar%C4%B1n%20k%C3%BCmesidir.%0A-%2F%0A%0A%23eval%20Finset.range%204%0A--%20%7B0%2C%201%2C%202%2C%203%7D%0A%23eval%20%E2%88%91%20i%20%E2%88%88%20Finset.range%204%2C%20i%0A--%200%20%2B%201%20%2B%202%20%2B%203%20%3D%206%0A%23eval%20%E2%88%91%20i%20%E2%88%88%20Finset.range%204%2C%20%282%20%2A%20i%20%2B%201%29%0A--%201%20%2B%203%20%2B%205%20%2B%207%20%3D%2016%20%3D%204%20%5E%202%0A%0Adef%20tekToplam%20%28n%20%3A%20%E2%84%95%29%20%3A%20%E2%84%95%20%3A%3D%0A%20%20%E2%88%91%20i%20%E2%88%88%20Finset.range%20n%2C%20%282%20%2A%20i%20%2B%201%29%0A%0A%23eval%20tekToplam%204%0A%23eval%20tekToplam%205%0A%23eval%20tekToplam%200%0A%0A--%20%23%20%C4%B0lk%20n%20tek%20say%C4%B1n%C4%B1n%20toplam%C4%B1%0A--%20%23%23%20%C4%B0spat%201%3A%20T%C3%BCmevar%C4%B1m%20ile%20ispat%0A%0A%23check%20Finset.sum_range_succ%0A%0Alemma%20siradakiTek%20%28n%20%3A%20%E2%84%95%29%20%3A%0A%20%20%20%20tekToplam%20%28n%20%2B%201%29%20%3D%20tekToplam%20n%20%2B%20%282%20%2A%20n%20%2B%201%29%20%3A%3D%20by%0A%20%20sorry%0A%0Atheorem%20tekToplamKare%20%28n%20%3A%20%E2%84%95%29%20%3A%20tekToplam%20n%20%3D%20n%20%5E%202%20%3A%3D%20by%0A%20%20induction%27%20n%20with%20d%20hd%0A%20%20%C2%B7%20sorry%0A%20%20%C2%B7%20sorry%0A%0A--%20%23%23%20%C4%B0spat%202%3A%20Gauss%20toplam%20form%C3%BCl%C3%BC%20ile%20ispat%0A%0A--%20Gauss%20toplam%20form%C3%BCl%C3%BC%3A%0A%23check%20Finset.sum_range_id_mul_two%0A--%20%280%20%2B%201%20%2B%20...%20%2B%20%28n%20-%201%29%29%20%2A%202%20%3D%20n%20%2A%20%28n%20-%201%29%0A%0A%23eval%20%280%20%3A%20%E2%84%95%29%20-%201%0A--%20Lean%20dok%C3%BCmantasyonu%3A%20%22For%20natural%20numbers%2C%20this%20operator%20saturates%20at%200%3A%20a%20-%20b%20%3D%200%20when%20a%20%E2%89%A4%20b.%22%0A--%20Bu%20gibi%20durumlarda%20%60ring%60%20%C3%A7al%C4%B1%C5%9Fmayabilir.%20Do%C4%9Fal%20say%C4%B1lardaki%20%60-%60%20i%C5%9Fleminden%0A--%20kurtulmak%20i%C3%A7in%20%60cases%27%60%20ile%200%20ve%20k%20%2B%201%20durumlar%C4%B1na%20ay%C4%B1rabilirsiniz.%0A%0Alemma%20kareOzdesligi%20%28n%20%3A%20%E2%84%95%29%20%3A%20n%20%2A%20%28n%20-%201%29%20%2B%20n%20%3D%20n%20%5E%202%20%3A%3D%20by%0A%20%20cases%27%20n%20with%20k%0A%20%20%C2%B7%20sorry%0A%20%20%C2%B7%20sorry%0A%0A%23check%20Finset.sum_add_distrib%0A%23check%20Finset.mul_sum%0A%0Atheorem%20tekToplamKareAlternatif%20%28n%20%3A%20%E2%84%95%29%20%3A%20tekToplam%20n%20%3D%20n%20%5E%202%20%3A%3D%20by%0A%20%20sorry%0A
