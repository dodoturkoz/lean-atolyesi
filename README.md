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

Atölyede [Lean Web](https://live.lean-lang.org/) ve [Natural Number Game][oyun] (NNG) kullanacağız. Bilgisayarınıza herhangi bir program kurmanız gerekmemektedir. Ancak isterseniz Lean’in [kurulum seçeneklerine](#kurulum-seçenekleri) de bakabilirsiniz.

Lütfen atölyeye gelirken kendi bilgisayarınızı getirmeyi unutmayın.

| Saat | Konu | Sunan |
| --- | --- | --- |
| 10.00–10.15 | Biçimsel matematiğe giriş | Abdullah |
| 10.15–10.30 | Lean arayüzüne giriş | Doğukan |
| 10.30–11.10 | [NNG: Tutorial World][tutorial] | Ortak |
| 11.10–11.20 | Ara | |
| 11.20–12.00 | [NNG: Addition World][toplama] | Ortak |
| 12.00–13.00 | Öğle yemeği | |
| 13.00–13.15 | [NNG: Implication World][gerektirme] | Ortak |
| 13.15–13.50 | [Mathlib](https://leanprover-community.github.io/mathlib4_docs/) kütüphanesi ve otomatik ispat taktikleri | Abdullah |
| 13.50–14.00 | Ara | |
| 14.00–14.50 | Öğrendiğiniz taktiklerle alıştırmalar | Doğukan |
| 14.50–15.00 | Soru ve cevap | Ortak |
| 15.00–16.00 | Sosyal etkinlik | |

### Kurulum seçenekleri

Atölyede Lean Web kullanacağımız için bilgisayarınıza Lean kurmanız veya GitHub hesabı açmanız gerekmemektedir.

- Lean’i kendi bilgisayarınıza kurup çalıştırmak isterseniz [kurulum rehberini](https://lean-lang.org/install/) takip edebilirsiniz.
- Kurulum yapmadan [Mathematics in Lean projesini GitHub Codespaces üzerinden](https://github.com/leanprover-community/mathematics_in_lean#to-use-this-repository-with-github-codespaces) de açabilirsiniz. Bu seçenek için bir GitHub hesabı gerekir.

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
