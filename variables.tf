variable "netapp_volume_quota_rule_lookup" {
  description = <<EOT
Map of netapp_volume_quota_rule_lookup, attributes below
Required:
    - name
    - volume_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name      = string
    volume_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

