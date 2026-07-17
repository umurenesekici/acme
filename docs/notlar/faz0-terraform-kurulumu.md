# Faz 0 Notları — Terraform Kurulum Yöntemi

## Karar: Homebrew

## Değerlendirilen seçenekler
- **Homebrew**: macOS paket yöneticisi, `brew install terraform` ile mevcut/güncel
  sürümü kurar. Sürüm yönetimi yok, tek sürüm kurulu olur.
- **tfenv**: Terraform'a özel versiyon yöneticisi. Aynı makinede birden fazla
  sürüm tutup proje bazında seçim yapmayı sağlar (nvm'in Terraform karşılığı).

## Neden Homebrew
- Bu projede tek proje / tek Terraform sürümü ihtiyacı var — tfenv'in çözdüğü
  "birden fazla sürüm arasında geçiş" problemi burada gerçekte yok.
- Disiplin Kuralı 7 (scope creep yasak): ihtiyacı olmayan bir problem için araç
  kurmak, gerçekte olmayan bir senaryo için over-engineering olurdu.
- tfenv'i KULLANMADAN da ne işe yaradığını ve ne zaman gerekeceğini bilmek
  (birden fazla proje/takım farklı sürümlere bağımlı olduğunda) tek başına
  yeterli bir farkındalık — mülakatta "neden kullanmadım, ne zaman kullanırdım"
  sorusuna cevap verebilecek durumdayız.

## Karşı görüş (neden tfenv değil, bilerek)
Büyük şirket ortamlarını simüle etmek adına tfenv seçilebilirdi, ama bu mevcut
gerçek ihtiyacı değil, hipotetik bir senaryoyu önceliklendirmek olurdu.
