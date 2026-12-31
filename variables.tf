variable "mssql_database_lookup" {
  description = <<EOT
Map of mssql_database_lookup, attributes below
Required:
    - name
    - server_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name      = string
    server_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.mssql_database_lookup : (
        can(regex("^[^<>*%&:\\\\\\/?]{0,127}[^\\s.<>*%&:\\\\\\/?]$", v.name))
      )
    ])
    error_message = "can't end with '.' or ' ', can't contain '<,>,*,%,&,:,\\,/,?' or control characters, and can't have more than 128 characters"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

