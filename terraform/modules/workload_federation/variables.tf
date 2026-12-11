variable "oidc_configs" {
  type = map(object({
    issuer_url  = string
    audience    = string
    description = optional(string)
    active      = optional(bool)
  }))
  description = "OIDC trust configurations for Workload Identity Federation. Map key = configuration name."
  default     = {}
}
