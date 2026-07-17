# Faz 0 Notları — .gitignore ve Vault Password File

> Bu dosya, Faz 0'da .gitignore ve Ansible Vault password file konusunda
> yürütülen tartışmanın özetidir. Amaç: kararları ve NEDENLERİNİ hatırlamak.

## 1. Terraform .gitignore satırları

| Satır | Neden |
|---|---|
| `.terraform/` | `init` ile tekrar üretilebilir provider/module cache'i, repoya ait değil |
| `*.tfstate`, `*.tfstate.*` | En kritik satır — state altyapı + secret bilgisi taşır, repo PUBLIC |
| `crash.log`, `crash.*.log` | Beklenmedik çökme sonrası debug dökümü, geçici |
| `*.tfvars`, `*.tfvars.json` | Değişken DEĞERLERİ (şifre, key vb.) — şablon değil gerçek veri |
| `override.tf` ve varyantları | Kişisel/lokal kaynak override'ı, versiyon kontrolüne ait değil |
| `.terraform.tfstate.lock.info` | Apply yarıda kesilirse tek kişi çalışırken de oluşabilir. Eklemenin maliyeti sıfır, dosya hiç oluşmasa bile zarar vermez → belirsizlikte ucuz olan tarafı seç |
| `.terraformrc`, `terraform.rc` | CLI config, credential/plugin mirror ayarı içerebilir, makineye özel |

**Not düşülmesi gereken hata:** "Tek kişi çalışıyoruz, bu yüzden şu satırlara gerek yok"
mantığı çoğu satır için YANLIŞ — ignore sebepleri ekip büyüklüğüyle değil, dosyanın
tekrar-üretilebilir/hassas/geçici olmasıyla ilgili. Bu, dosyanın en üstünde zaten bir
kez işaretlenmiş olan "repo görünürlüğü ile hesap ele geçirme riskini karıştırma"
hatasının bir başka versiyonu.

## 2. Ansible .gitignore satırları

| Satır | Neden |
|---|---|
| `.ansible/` | Controller'ın config/cache dizini, makineye özel |
| `*.retry` | Başarısız playbook run sonrası oluşan geçici retry dosyası |

**Önemli fark:** Resmi `github/gitignore` şablonunda (`Global/Ansible.gitignore`)
Vault password file için HİÇBİR satır yok — çünkü bu dosyanın adı/konumu
standart değil, herkes kendi seçiyor. Şablona güvenip "korundum" sanmak yanlış
güven duygusu yaratır.

## 3. Vault password file neden repo dışında tutuluyor

Karar: `/Users/uee/Desktop/Umur/acme/` altında, **git repo'sunun tamamen dışında**.

Neden: `.gitignore` bir dosyayı `git add .` akışından hariç tutar, ama dosya hâlâ
repo klasörünün fiziksel içindeyse şu senaryolar korumayı delebilir:
- `git add -f` ile zorla ekleme
- IDE'nin otomatik staging'i
- Tüm proje klasörünü zip'leyip yedekleme/paylaşma

Dosya repo klasörünün tamamen dışında olduğunda bu senaryoların hiçbiri geçerli
değil — çünkü git o dosyayı hiç görmüyor.

Ayrıca: `.gitignore` dosyasının kendisi COMMIT edilir, yani public'te görünür.
Bir satır eklemek dosyanın adını/varlığını ilan etmek demek — ama bizim durumumuzda
dosya zaten repo dışında olduğu için buna hiç gerek kalmadı.

## 4. Absolute vs relative path — genel ilke

Soru evrensel bir "absolute her zaman daha iyi" kuralı değil. Asıl soru:
**referans aldığın şey ile hedef dosya birlikte mi hareket ediyor, yoksa bağımsız mı?**

- Birlikte hareket ediyorlarsa (örn. dosya repo İÇİNDE, repo başka makineye clone'lanıyor)
  → relative path mantıklı, çünkü ikisi arasındaki ilişki hep aynı kalır.
- Bağımsızlarsa (bizim durumumuz: vault password file repo dışında, makineye özel)
  → relative path'in "neye göre relative olduğu" belirsizleşir (cron, farklı dizinden
  çalıştırma gibi durumlarda kırılır) → absolute path gerekli.

**Test edilen gerçek:** Aynı proje klasörü sabit olsa bile, komutu FARKLI bir
çalışma dizininden (`cwd`) çalıştırırsan aynı relative satır farklı bir şeye işaret
eder ya da hiç bulamaz. "Proje klasörü sabit" olması, "relative path her yerden
aynı şeyi bulur" anlamına gelmiyor.

**Doğrulanacak (henüz test edilmedi, Ansible kurulunca bakılacak):** `ansible.cfg`
içindeki `vault_password_file` ayarının relative path'i neye göre çözdüğü
(çalıştırma anındaki cwd'ye göre mi, `ansible.cfg`'nin kendi konumuna göre mi) —
bizim kararımızı (absolute path) etkilemiyor çünkü dosya zaten repo dışında,
ama genel bilgi için test edilmeye değer.

## 5. Sıradaki adım

`ansible.cfg` / `vault_password_file` ayarı, Ansible kurulana kadar (Faz 2)
bekliyor — şimdiden yapılmadı, scope creep olmasın diye.
