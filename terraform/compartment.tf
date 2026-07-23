resource "oci_identity_compartment" "acme" {
  compartment_id = var.tenancy_ocid   # PARENT = root (tenancy). Compartment root'un altina acilir.
  name           = "acme"              # ← kutunun adi (kisa, bosluksuz). ornek: acme
  description    = "Acme alt yapısı"
  enable_delete  = true               # destroy calisinca gercekten silinsin diye (yoksa Terraform birakip gecer)
}
