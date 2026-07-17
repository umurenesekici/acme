# Faz 0 Notları — Ansible Kurulum Yöntemi

## Karar: Homebrew

## Değerlendirilen seçenekler
- **Homebrew**: `brew install ansible` — Python bağımlılığını da otomatik kurar.
- **pipx**: Ansible'ın resmi dokümantasyonunun önerdiği, Python uygulamalarını
  izole ortamda çalıştıran yöntem — Python'u ayrıca yönetmek gerekir.

## Neden Homebrew
- Terraform kararıyla tutarlı: mevcut ihtiyaca uygun, basit yöntem.
- Python bağımlılığını brew kendi çözüyor, ekstra adım gerekmiyor.

## Kurulum sonucu
```
ansible [core 2.21.2]
python version = 3.14.6 (Homebrew'in kendi izole ortamında)
config file = None   # ansible.cfg henüz yok, Faz 2'de (vault_password_file ile) oluşturulacak
```

## Sıradaki adım (Faz 2, şimdi değil)
`ansible.cfg` içine `vault_password_file` ayarı, absolute path ile
(`/Users/uee/Desktop/Umur/acme/...` altında) eklenecek.
