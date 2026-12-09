variable "synapse_workspace_keys" {
  description = <<EOT
Map of synapse_workspace_keys, attributes below
Required:
    - active
    - customer_managed_key_name
    - synapse_workspace_id
Optional:
    - customer_managed_key_versionless_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    active                              = bool
    customer_managed_key_name           = string
    synapse_workspace_id                = string
    customer_managed_key_versionless_id = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

