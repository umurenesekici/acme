resource "oci_core_vcn" "acme" {
  compartment_id = oci_identity_compartment.acme.id
  cidr_blocks    = ["10.0.0.0/16"]
  display_name   = "acme-vcn"
}
