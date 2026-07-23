# ADR-001: Subnet Ayrımı (Public/Private)

## Context
DB'nin nerede barındırılacağına karar vermemiz gerekiyordu: public subnet'te
olup security list kuralıyla (3306 portu sadece web sunucularına açık) mı
korunacak, yoksa hiç public IP almayan private subnet'te mi olacak.

Üç senaryo üzerinden tartıştık:
1. Security list tek katman olarak yeterli mi, yoksa insan hatasına karşı
   ek bir katman mı gerekiyor?
2. Private subnet'teki bir sunucu internete çıkışı olmadan nasıl güncelleme
   (`dnf update`) çekecek?
3. Web sunucusu ele geçirilirse saldırgan zaten DB'ye erişebiliyor —
   bu durumda subnet ayrımının hâlâ bir değeri var mı?

## Decision
DB, **private subnet**'e konacak; hiçbir zaman public IP almayacak.
Security list kuralı yalnızca web sunucularının subnet'inden gelen 3306
trafiğine izin verecek. Private subnet'in internete çıkışı için VCN'e bir
**NAT Gateway** eklenecek — bu, private sunucuların dışarıya istek atmasına
(`dnf update` gibi) izin verirken, dışarıdan private sunuculara doğrudan
bağlantı kurulmasını engelleyecek (tek yönlü erişim).

Web sunucusunun DB'ye bağlanırken kullandığı hesap, **least-privilege**
prensibiyle sınırlandırılacak (sadece gerekli CRUD işlemleri, tablo
silme/kullanıcı oluşturma yetkisi yok) ve bu hesabın kimlik bilgileri
sunucu üzerinde düz metin tutulmayacak — Ansible Vault ile şifrelenecek
(Phase 2'de uygulanacak).

## Consequences
- **Artı:** Security list yanlış yapılandırılsa bile (insan hatası),
  private subnet ikinci bağımsız bir savunma katmanı sağlıyor — DB'ye
  giden bir route yok, defense in depth sağlanmış oluyor.
- **Artı:** Web sunucusu ele geçirilse bile saldırgan yalnızca izin
  verilen tek yola (DB'ye) hapsoluyor; monitoring gibi diğer private
  subnet'lere sıçrayamıyor (blast radius sınırlı kalıyor).
- **Artı:** DB'nin kullanıcı hesabı kısıtlı olduğu için, web sunucusu
  üzerinden DB'ye erişilse bile yapılabilecek zarar sınırlı kalıyor.
- **Eksi / ek iş:** NAT Gateway'in VCN'e eklenmesi ve route table
  yapılandırması Phase 1'de ek bir iş kalemi olarak planlanmalı.
- **Eksi / ek iş:** Ansible Vault ve secrets yönetimi Phase 2'ye
  bırakıldı; Phase 1 bitene kadar DB kimlik bilgileri geçici olarak
  nasıl yönetilecek netleştirilmeli.
