# OIDC trust configurations for Workload Identity Federation.
# Each one tells CoreWeave which issuer and audience to accept when a workload
# exchanges an OIDC token for temporary AI Object Storage credentials.
resource "coreweave_workload_federation_oidc_config" "main" {
  for_each = var.oidc_configs

  name        = each.key
  issuer_url  = each.value.issuer_url
  audience    = each.value.audience
  description = each.value.description
  active      = each.value.active
}
