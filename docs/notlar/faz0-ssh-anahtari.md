# Faz 0 Notları — SSH Anahtarı

## Karar
- Tip: `ed25519` (güncel, hızlı, güvenli varsayılan)
- İsim: proje-özel — `~/.ssh/acme_oracle` (genel varsayılan `id_ed25519` yerine)
- Passphrase: var (MFA'daki "ekstra katman" mantığıyla aynı — key dosyası
  çalınsa bile passphrase olmadan işe yaramaz)

## Neden proje-özel isim
İleride başka proje/sunucu için ayrı key gerekirse karışmasın diye.
Genel varsayılan isim yerine `acme_oracle` kullanıldı.

## Doğrulama
```
-rw-------  acme_oracle       (600 - sadece owner okur/yazar, SSH bunu zorunlu tutar)
-rw-r--r--  acme_oracle.pub   (644 - herkes okuyabilir, paylaşılması gereken taraf bu)
```

## Sıradaki adım (Phase 1'de, şimdi değil)
Public key (`acme_oracle.pub`) Oracle Cloud VM'lerine (Terraform ile ilk VM'ler
oluşturulunca) eklenecek. VM henüz yok, bu adım bekliyor.
