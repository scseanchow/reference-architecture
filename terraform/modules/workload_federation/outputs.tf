output "oidc_configs" {
  value = {
    for k, v in coreweave_workload_federation_oidc_config.main : k => {
      id          = v.id
      issuer_url  = v.issuer_url
      audience    = v.audience
      role_prefix = "role/${v.issuer_url}:"
    }
  }
  description = "Map of created OIDC configurations: name -> { id, issuer_url, audience, role_prefix }. Append a token subject to role_prefix to get the principal for access policies."
}
