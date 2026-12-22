# Matematiksel İspatlar için Lean Atölyesi

Atölyeyi [Matematiğin Peşinde](https://etkinlikler.matematiginpesinde.com/etkinlikler/matematiksel-ispatlar-icin-lean-atolyesi) ve [inzva](https://inzva.com/mathematics/lean-workshop) birlikte düzenledi.

Matematiksel bir ispatı bilgisayar yardımıyla nasıl doğrulayabiliriz? Bu atölyede Lean’i tanıyacak ve doğal sayıların bazı özelliklerini adım adım ispatlayacağız.

Atölye sonrasında gelen geri bildirimler doğrultusunda materyallerde küçük değişiklikler yapıldı. 20 Aralık 2026’da inzva Taksim Binası’nda kullanılan materyallere [buradan](https://github.com/dodoturkoz/lean-atolyesi/tree/2026-12-20-inzva) erişebilirsiniz.

## Atölye akışı

Önceden Lean bilmeniz gerekmez. [Lean Web](https://live.lean-lang.org/) ve [Natural Number Game (NNG)][oyun] ile tüm alıştırmaları tarayıcınızda yapabilirsiniz. Program kurmanız veya GitHub hesabı açmanız gerekmez.

### Sabah

| Süre | Konu | Materyaller |
| --- | --- | --- |
| 30 dk | İspat asistanlarına ve Lean’e giriş | [Sunum](sunumlar/Giris.pdf) |
| 30 dk | Lean arayüzüne giriş | [Alıştırmalar (Lean Web)][giris-web] |
| 10 dk | Tip teorisi ve küme teorisi | Sunum |
| 10 dk | Ara | |
| 40 dk | Eşitlikleri yeniden yazma | [NNG: Tutorial World][tutorial] |

### Öğleden sonra

| Süre | Konu | Materyaller |
| --- | --- | --- |
| 40 dk | Toplama ve tümevarım | [NNG: Addition World][toplama] |
| 10 dk | Varsayımlar ve mantıksal çıkarım | Mantık alıştırmaları (Lean Web) |
| 10 dk | Ara | |
| 20 dk | [Mathlib](https://leanprover-community.github.io/mathlib4_docs/) ve otomatik ispat taktikleri | [Alıştırmalar (Lean Web)][taktikler-web] |
| 30 dk | Tek sayıların toplamı | [Alıştırmalar (Lean Web)][toplamlar-web] · [Sunum](sunumlar/Toplamlar.pdf) |
| 10 dk | Kapanış ve soru-cevap | [Sunum](sunumlar/Kapanis.pdf) |

Alıştırmalardaki `sorry` ifadeleri, ispatı sizin tamamlayacağınız yerleri gösterir. Her ispatı tamamladığınızda ilgili uyarı kaybolur.

## İsteğe bağlı ön okuma

Richard Hammack’ın [Book of Proof](https://richardhammack.github.io/BookOfProof/) adlı kitabına ve kitabın [İspat Yöntemleri](https://richardhammack.github.io/BookOfProof/Translations/Turkish/Turkish.html) başlıklı Türkçe çevirisine ücretsiz erişebilirsiniz.

Atölye öncesinde bilginizi tazelemek isterseniz kitaptaki tümevarım bölümüne göz atabilirsiniz. Vaktiniz olursa mantık bölümündeki önermeler ve koşullu önermeler kısımlarına da bakabilirsiniz. Sayfa numaraları Türkçe baskıya aittir.

- **[Tümevarım ile İspat (10.1, s. 182–186)](https://richardhammack.github.io/BookOfProof/Translations/Turkish/Turkish.pdf#page=194)**
- **[Mantık (2. bölüm, s. 34–64)](https://richardhammack.github.io/BookOfProof/Translations/Turkish/Turkish.pdf#page=46)**

## Kurulum seçenekleri

Alıştırmaları kendi bilgisayarınızda çalıştırmak isterseniz aşağıdaki adımları izleyebilirsiniz.

Öncelikle [Git](https://git-scm.com/downloads) ve [VS Code için Lean 4 eklentisinin](https://lean-lang.org/install/) bilgisayarınızda kurulu olduğundan emin olun. Eklentideki kurulum adımlarını tamamladıktan sonra terminalde aşağıdaki komutları sırayla çalıştırın.

```sh
git clone https://github.com/dodoturkoz/lean-atolyesi.git
cd lean-atolyesi
lake exe cache get
lake build
```

Ardından VS Code ile `lean-atolyesi` klasörünü açın. Alıştırma dosyaları [`alistirmalar/`](alistirmalar/) klasöründedir.

Kurulum yapmadan [Mathematics in Lean projesini GitHub Codespaces üzerinden](https://github.com/leanprover-community/mathematics_in_lean#to-use-this-repository-with-github-codespaces) de açabilirsiniz. Bu seçenek için bir GitHub hesabı gerekir.

[oyun]: https://adam.math.hhu.de/g/leanprover-community/nng4
[tutorial]: https://adam.math.hhu.de/g/leanprover-community/nng4/tutorial
[toplama]: https://adam.math.hhu.de/g/leanprover-community/nng4/addition
[gerektirme]: https://adam.math.hhu.de/g/leanprover-community/nng4/implication

## Atölyeden sonra

Lean öğrenmeye devam etmek isterseniz aşağıdaki kaynaklardan yararlanabilirsiniz.

- Mantıksal çıkarım üzerine ek alıştırmalar için [Natural Number Game · Implication World][gerektirme] bölümünü deneyebilirsiniz.
- Diğer etkileşimli oyunlar için [Lean Game Server](https://adam.math.hhu.de/)
- Matematiksel ispat alıştırmaları için [Mathematics in Lean](https://leanprover-community.github.io/mathematics_in_lean/)
- Lean ile program yazmayı öğrenmek için [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)
- Lean’in teorik temellerini ve ispat yöntemlerini incelemek için [Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/)
- Sorularınız ve topluluk tartışmaları için [Lean Zulip](https://leanprover.zulipchat.com/)
- Homotopi tip teorisine giriş için Egbert Rijke’nin [Introduction to Homotopy Type Theory](https://arxiv.org/pdf/2212.11082) adlı kitabı

[giris-web]: https://live.lean-lang.org/#code=--%20%23%20Lean%27e%20giri%C5%9F%0A%0A--%20%60%23check%60%20ifadenin%20tipini%20g%C3%B6sterir.%0A--%20%60%23eval%60%20ifadenin%20de%C4%9Ferini%20hesaplar.%0A%23check%203%20%20%20%20%20%20%20%20%20%20%20%20--%203%20%3A%20Nat%0A%23check%20true%20%20%20%20%20%20%20%20%20--%20Bool.true%20%3A%20Bool%0A%23check%20%22Merhaba%22%20%20%20%20--%20%22Merhaba%22%20%3A%20String%0A%23check%20%282%20%2B%203%29%20%20%20%20%20%20--%202%20%2B%203%20%3A%20Nat%0A%23eval%202%20%2B%203%20%20%20%20%20%20%20%20%20--%205%0A%23eval%20true%20%26%26%20false%20--%20false%0A%0A--%20%23%23%20Tan%C4%B1mlar%0A%0A--%20%60def%60%20ile%20bir%20fonksiyon%20tan%C4%B1mlayabilirsiniz.%0A--%20%60ikiKati%60%20fonksiyonu%20bir%20do%C4%9Fal%20say%C4%B1%20al%C4%B1r%20ve%20iki%20kat%C4%B1n%C4%B1%20verir.%0Adef%20ikiKati%20%28n%20%3A%20Nat%29%20%3A%20Nat%20%3A%3D%20n%20%2B%20n%0A%0A%23check%20%28ikiKati%29%0A%0A--%20%60def%60%20ile%20sabit%20bir%20de%C4%9Fere%20de%20ad%20verebilirsiniz.%0Adef%20ornekSayi%20%3A%20Nat%20%3A%3D%205%0A%23eval%20ikiKati%20ornekSayi%0A%23eval%20ikiKati%20%28ikiKati%203%29%0A%0A--%20%23%23%20%C3%96nermeler%20ve%20ispatlar%0A%0A%23check%20%28ikiKati%203%20%3D%3D%207%29%20%20--%20ikiKati%203%20%3D%3D%207%20%3A%20Bool%0A%23eval%20ikiKati%203%20%3D%3D%207%20%20%20%20%20--%20false%0A%23check%20%28ikiKati%203%20%3D%206%29%20%20%20--%20ikiKati%203%20%3D%206%20%3A%20Prop%0A--%20%60Prop%60%2C%20yaln%C4%B1zca%20do%C4%9Fru%20ifadelerin%20de%C4%9Fil%2C%20t%C3%BCm%20matematiksel%20%C3%B6nermelerin%20tipidir.%0A--%20Yanl%C4%B1%C5%9F%20bir%20%C3%B6nerme%20de%20%60Prop%60%20tipindedir%2C%20yaln%C4%B1zca%20ispat%C4%B1%20yoktur.%0A%23check%20%28ikiKati%203%20%3D%207%29%20%20%20--%20ikiKati%203%20%3D%207%20%3A%20Prop%0A%0A--%20%60example%60%20ile%20bir%20%C3%B6nermeyi%20ad%20vermeden%20ifade%20edebilir%20ve%20ispatlayabilirsiniz.%0A--%20%60by%60%20ile%20taktik%20moduna%20ge%C3%A7ersiniz.%0A--%20%C4%B0mleci%20%60by%60%20s%C3%B6zc%C3%BC%C4%9F%C3%BCn%C3%BCn%20hemen%20sonuna%20getirin.%20Her%20ad%C4%B1mdan%20sonra%0A--%20Infoview%20panelinde%20%60%E2%8A%A2%60%20i%C5%9Faretinin%20sa%C4%9F%C4%B1ndaki%20hedefi%20okuyun.%0A--%20E%C5%9Fitli%C4%9Fin%20iki%20taraf%C4%B1%20tan%C4%B1msal%20olarak%20e%C5%9Fitse%20%60rfl%60%20hedefi%20kapat%C4%B1r.%0Aexample%20%28n%20%3A%20Nat%29%20%3A%20ikiKati%20n%20%3D%20n%20%2B%20n%20%3A%3D%20by%0A%20%20unfold%20ikiKati%0A%20%20rfl%0A%0Aexample%20%3A%20ikiKati%203%20%3D%206%20%3A%3D%20by%20rfl%0A%0A--%20example%20%3A%20ikiKati%203%20%3D%207%20%3A%3D%20by%20rfl%0A%0A--%20%23%23%20Varsay%C4%B1mlar%0A%0A--%20%60h%20%3A%20x%20%3D%20y%60%20ifadesinde%20%60h%60%2C%20%60x%20%3D%20y%60%20%C3%B6nermesinin%20bir%20ispat%C4%B1d%C4%B1r.%0A--%20%60rw%20%5Bh%5D%60%20takti%C4%9Fi%20hedefteki%20%60x%60%20yerine%20%60y%60%20yazar.%0A%0Aexample%20%28x%20y%20%3A%20Nat%29%20%28h%20%3A%20x%20%3D%20y%29%20%3A%20ikiKati%20x%20%3D%20ikiKati%20y%20%3A%3D%20by%0A%20%20rw%20%5Bh%5D%0A%0A--%20%60theorem%60%20ile%20ispatlad%C4%B1%C4%9F%C4%B1n%C4%B1z%20%C3%B6nermeye%20daha%20sonra%20kullanmak%20i%C3%A7in%20bir%20ad%20verebilirsiniz.%0A--%20%60sorry%60%2C%20tamamlanmas%C4%B1%20gereken%20bir%20ispat%20i%C3%A7in%20ge%C3%A7ici%20bir%20yer%20tutucudur%20ve%20uyar%C4%B1%20verir.%0A%0Atheorem%20ikiKatlariEsit%20%28x%20y%20z%20%3A%20Nat%29%20%28h1%20%3A%20x%20%3D%20y%29%20%28h2%20%3A%20y%20%3D%20z%29%20%3A%0A%20%20%20%20ikiKati%20x%20%3D%20ikiKati%20z%20%3A%3D%20by%0A%20%20sorry%0A%0A--%20Bir%20e%C5%9Fitli%C4%9Fi%20sa%C4%9Fdan%20sola%20kullanmak%20i%C3%A7in%20%60rw%20%5B%E2%86%90%20h1%5D%60%20yazabilirsiniz.%0A--%20%60%E2%86%90%60%20i%C3%A7in%20%60%5Cl%60%20yaz%C4%B1p%20bo%C5%9Fluk%20b%C4%B1rak%C4%B1n.%0Atheorem%20ikiKatlariEsitTers%20%28x%20y%20z%20%3A%20Nat%29%20%28h1%20%3A%20y%20%3D%20x%29%20%28h2%20%3A%20y%20%3D%20z%29%20%3A%0A%20%20%20%20ikiKati%20x%20%3D%20ikiKati%20z%20%3A%3D%20by%0A%20%20sorry%0A%0A--%20%23%23%20Tan%C4%B1msal%20e%C5%9Fitlik%20ile%20ispatlanabilir%20e%C5%9Fitlik%20fark%C4%B1%0A%0A--%20Matematikte%20bariz%20g%C3%B6r%C3%BCnen%20her%20e%C5%9Fitlik%20%60rfl%60%20ile%20kapanmaz.%0A%0Aexample%20%28n%20%3A%20Nat%29%20%3A%20n%20%2B%200%20%3D%20n%20%3A%3D%20by%20rfl%0A%0A--%20example%20%28n%20%3A%20Nat%29%20%3A%200%20%2B%20n%20%3D%20n%20%3A%3D%20by%20rfl%0A%0A--%20Do%C4%9Fal%20say%C4%B1larda%20toplaman%C4%B1n%20%28%60Nat.add%60%29%20tan%C4%B1m%C4%B1...%0A--%20Natural%20Number%20Game%21%0A
[taktikler-web]: https://live.lean-lang.org/#code=import%20Mathlib.Tactic.Ring%0A%0A--%20%23%20Mathlib%20ve%20otomatik%20ispat%20taktikleri%0A%0A--%20Sabahki%20giri%C5%9F%20oturumunda%20hi%C3%A7bir%20mod%C3%BCl%20y%C3%BCklememi%C5%9Ftik.%0A--%20%C5%9Eimdi%20Mathlib%27den%20%60ring%60%20takti%C4%9Fini%20i%C3%A7e%20aktar%C4%B1yoruz.%0A--%20Otomatik%20taktikler%20ispat%C4%B1%20sizin%20yerinize%20%C3%BCretir%0A--%20ama%20Lean%27in%20%C3%A7ekirde%C4%9Fi%20%C3%BCretilen%20ispat%C4%B1%20yine%20ad%C4%B1m%20ad%C4%B1m%20denetler.%0A%0A--%20%23%23%20%60ring%60%3A%20cebirsel%20e%C5%9Fitlikler%0A%0A--%20Natural%20Number%20Game%27deki%20%C3%A7o%C4%9Fu%20e%C5%9Fitli%C4%9Fi%20%60ring%60%20tek%20sat%C4%B1rda%20kapat%C4%B1r.%0A%0Aexample%20%28a%20b%20%3A%20%E2%84%95%29%20%3A%20a%20%2B%20b%20%3D%20b%20%2B%20a%20%3A%3D%20by%0A%20%20ring%0A%0Aexample%20%28a%20b%20%3A%20%E2%84%95%29%20%3A%20%28a%20%2B%20b%29%20%5E%202%20%3D%20a%20%5E%202%20%2B%202%20%2A%20a%20%2A%20b%20%2B%20b%20%5E%202%20%3A%3D%20by%0A%20%20ring%0A%0A--%20%60ring%60%20yerel%20varsay%C4%B1mlar%20i%C3%A7eren%20%C3%B6nermelerde%20ve%20e%C5%9Fitsizliklerde%20%C3%A7al%C4%B1%C5%9Fmayabilir.%0Aexample%20%28a%20b%20%3A%20%E2%84%95%29%20%28h%20%3A%20a%20%3D%20b%29%20%3A%20a%20%2B%201%20%3D%20b%20%2B%201%20%3A%3D%20by%0A%20%20sorry%0A%0A--%20%23%23%20%60omega%60%3A%20do%C4%9Frusal%20aritmetik%20ve%20e%C5%9Fitsizlikler%0A%0A--%20%60omega%60%20do%C4%9Fal%20say%C4%B1lardaki%20do%C4%9Frusal%20e%C5%9Fitlikleri%2C%20e%C5%9Fitsizlikleri%20ve%0A--%20varsay%C4%B1mlar%C4%B1%20birlikte%20kullanabilir.%0A%0Aexample%20%28a%20b%20%3A%20%E2%84%95%29%20%28h%20%3A%20a%20%3D%20b%29%20%3A%20a%20%2B%201%20%3D%20b%20%2B%201%20%3A%3D%20by%0A%20%20omega%0A%0Aexample%20%28n%20%3A%20%E2%84%95%29%20%28h%20%3A%202%20%2A%20n%20%2B%201%20%3D%209%29%20%3A%20n%20%3D%204%20%3A%3D%20by%0A%20%20omega%0A%0Aexample%20%28a%20b%20%3A%20%E2%84%95%29%20%28h1%20%3A%20a%20%E2%89%A4%20b%29%20%28h2%20%3A%20b%20%3C%2010%29%20%3A%20a%20%3C%2010%20%3A%3D%20by%0A%20%20sorry%0A%0A--%20%60omega%60%20do%C4%9Frusal%20olmayan%20%28%C3%B6rne%C4%9Fin%20kareli%29%20ifadelerde%20%C3%A7al%C4%B1%C5%9Fmaz.%0Aexample%20%28a%20b%20%3A%20%E2%84%95%29%20%3A%20%28a%20%2B%20b%29%20%5E%202%20%3D%20a%20%5E%202%20%2B%202%20%2A%20a%20%2A%20b%20%2B%20b%20%5E%202%20%3A%3D%20by%0A%20%20sorry%0A%0A--%20%23%23%20%60simp%60%3A%20sadele%C5%9Ftirme%0A%0A--%20Sabah%20%600%20%2B%20n%20%3D%20n%60%20ifadesi%20%60rfl%60%20ile%20kapanmam%C4%B1%C5%9Ft%C4%B1.%0A--%20%60simp%60%2C%20k%C3%BCt%C3%BCphanedeki%20haz%C4%B1r%20sadele%C5%9Ftirme%20kurallar%C4%B1n%C4%B1%20uygular.%0A%0Aexample%20%28n%20%3A%20%E2%84%95%29%20%3A%200%20%2B%20n%20%2A%201%20%3D%20n%20%3A%3D%20by%0A%20%20simp%0A%0A--%20Hangi%20kurallar%C4%B1n%20kullan%C4%B1ld%C4%B1%C4%9F%C4%B1n%C4%B1%20g%C3%B6rmek%20i%C3%A7in%20%60simp%3F%60%20deneyebilirsiniz.%0Aexample%20%28k%20%3A%20%E2%84%95%29%20%3A%200%20%2B%20%28%28k%20%2B%201%29%20-%201%29%20%2A%201%20%3D%20k%20%3A%3D%20by%0A%20%20sorry%0A%0A--%20%23%23%20Mathlib%27den%20haz%C4%B1r%20teorem%20kullanmak%0A%0A--%20%60%23check%60%20ile%20bir%20k%C3%BCt%C3%BCphane%20teoreminin%20girdilerini%20ve%20sonucunu%20okuyabilirsiniz.%0A%23check%20Nat.mul_add%0A%23check%20Nat.mul_one%0A%0A--%20Bu%20%C3%B6rne%C4%9Fi%20%C3%B6nce%20%60rw%60%20ile%20haz%C4%B1r%20teoremleri%20kullanarak%2C%20sonra%20%60ring%60%20ile%20deneyin.%0A--%20K%C3%BCt%C3%BCphanede%20tek%20ad%C4%B1ml%C4%B1k%20haz%C4%B1r%20bir%20teorem%20aramak%20i%C3%A7in%20%60exact%3F%60%20da%20deneyebilirsiniz.%0Aexample%20%28a%20b%20%3A%20%E2%84%95%29%20%3A%20a%20%2A%20%28b%20%2B%201%29%20%3D%20a%20%2A%20b%20%2B%20a%20%3A%3D%20by%0A%20%20sorry%0A%0A--%20%23%23%20Taktikleri%20birle%C5%9Ftirin%0A%0Aexample%20%28n%20k%20%3A%20%E2%84%95%29%20%3A%20n%20%3D%202%20%2A%20k%20%E2%86%92%20n%20%5E%202%20%3D%204%20%2A%20k%20%5E%202%20%3A%3D%20by%0A%20%20sorry%0A
[toplamlar-web]: https://live.lean-lang.org/#code=import%20Mathlib.Algebra.BigOperators.Group.Finset.Basic%0Aimport%20Mathlib.Data.Finset.Sort%0Aimport%20Mathlib.Tactic.Cases%0Aimport%20Mathlib.Tactic.Ring%0A%0A%2F-%21%20%23%20Sonlu%20k%C3%BCmeler%20ve%20toplamlar%0A%0A%60Finset.range%20n%60%2C%20n%27den%20k%C3%BC%C3%A7%C3%BCk%20do%C4%9Fal%20say%C4%B1lar%C4%B1n%20k%C3%BCmesidir.%0AHer%20%C3%B6rnekte%20%C3%B6nce%20sonucu%20tahmin%20edin%2C%20sonra%20Lean%27in%20%C3%A7%C4%B1kt%C4%B1s%C4%B1yla%20kar%C5%9F%C4%B1la%C5%9Ft%C4%B1r%C4%B1n.%0A-%2F%0A%0A%23eval%20Finset.range%204%0A--%20%7B0%2C%201%2C%202%2C%203%7D%0A%23eval%20%E2%88%91%20i%20%E2%88%88%20Finset.range%204%2C%20i%0A--%200%20%2B%201%20%2B%202%20%2B%203%20%3D%206%0A%23eval%20%E2%88%91%20i%20%E2%88%88%20Finset.range%204%2C%20%282%20%2A%20i%20%2B%201%29%0A--%201%20%2B%203%20%2B%205%20%2B%207%20%3D%2016%20%3D%204%20%5E%202%0A%0Adef%20tekToplam%20%28n%20%3A%20%E2%84%95%29%20%3A%20%E2%84%95%20%3A%3D%0A%20%20%E2%88%91%20i%20%E2%88%88%20Finset.range%20n%2C%20%282%20%2A%20i%20%2B%201%29%0A%0A%23eval%20tekToplam%204%0A%23eval%20tekToplam%205%0A%23eval%20tekToplam%200%0A%0A--%20%23%23%20Son%20terimi%20ay%C4%B1r%C4%B1n%0A--%20D%C3%B6rt%20terimden%20be%C5%9F%20terime%20ge%C3%A7erken%20hangi%20tek%20say%C4%B1y%C4%B1%20eklediniz%3F%0A%0A%23check%20Finset.sum_range_succ%0A%0Alemma%20siradakiTek%20%28n%20%3A%20%E2%84%95%29%20%3A%0A%20%20%20%20tekToplam%20%28n%20%2B%201%29%20%3D%20tekToplam%20n%20%2B%20%282%20%2A%20n%20%2B%201%29%20%3A%3D%20by%0A%20%20sorry%0A%0A--%20%23%23%20%C4%B0lk%20n%20pozitif%20tek%20say%C4%B1n%C4%B1n%20toplam%C4%B1n%C4%B1n%20n%C2%B2%20oldu%C4%9Funu%20t%C3%BCmevar%C4%B1mla%20ispatlay%C4%B1n%0A--%20Ard%C4%B1l%20ad%C4%B1m%C4%B1nda%20%60hd%60%20varsay%C4%B1m%C4%B1n%C4%B1%20kullanmak%20i%C3%A7in%20hedefte%20hangi%20toplam%C4%B1%20g%C3%B6rmeniz%20gerekir%3F%0Atheorem%20tekToplamKare%20%28n%20%3A%20%E2%84%95%29%20%3A%20tekToplam%20n%20%3D%20n%20%5E%202%20%3A%3D%20by%0A%20%20induction%27%20n%20with%20d%20hd%0A%20%20%C2%B7%20sorry%0A%20%20%C2%B7%20sorry%0A
