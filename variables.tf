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
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_quota_rule_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.volume_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

