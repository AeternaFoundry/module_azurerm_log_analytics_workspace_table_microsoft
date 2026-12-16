variable "log_analytics_workspace_table_microsofts" {
  description = <<EOT
Map of log_analytics_workspace_table_microsofts, attributes below
Required:
    - name
    - workspace_id
Optional:
    - description
    - display_name
    - labels
    - retention_in_days
    - total_retention_in_days
    - column (block):
        - description (optional)
        - display_by_default (optional)
        - display_name (optional)
        - hidden (optional)
        - name (required)
        - type (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                    = string
    workspace_id            = string
    description             = optional(string)
    display_name            = optional(string)
    labels                  = optional(set(string))
    retention_in_days       = optional(number)
    total_retention_in_days = optional(number)
    column = optional(list(object({
      description        = optional(string)
      display_by_default = optional(bool)
      display_name       = optional(string)
      hidden             = optional(bool)
      name               = string
      type               = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_workspace_table_microsofts : (
        contains(["Alert", "AppCenterError", "ComputerGroup", "InsightsMetrics", "Operation", "Usage"], v.name)
      )
    ])
    error_message = "must be one of: \"Alert\", \"AppCenterError\", \"ComputerGroup\", \"InsightsMetrics\", \"Operation\", \"Usage\""
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_workspace_table_microsofts : (
        can(regex("^(/[^/]+/[^/]+)+$", v.workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_workspace_table_microsofts : (
        v.display_name == null || (length(v.display_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_workspace_table_microsofts : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_workspace_table_microsofts : (
        v.column == null || alltrue([for item in v.column : (can(regex(".*_CF", item.name)))])
      )
    ])
    error_message = "`column.name` must end with '_CF'"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_workspace_table_microsofts : (
        v.column == null || alltrue([for item in v.column : (contains(["boolean", "dateTime", "dynamic", "guid", "int", "long", "real", "string"], item.type))])
      )
    ])
    error_message = "must be one of: \"boolean\", \"dateTime\", \"dynamic\", \"guid\", \"int\", \"long\", \"real\", \"string\""
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_workspace_table_microsofts : (
        v.column == null || alltrue([for item in v.column : (item.description == null || (length(item.description) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_workspace_table_microsofts : (
        v.column == null || alltrue([for item in v.column : (item.display_name == null || (length(item.display_name) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_workspace_table_microsofts : (
        v.retention_in_days == null || (v.retention_in_days >= 4 && v.retention_in_days <= 730)
      )
    ])
    error_message = "must be between 4 and 730"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_workspace_table_microsofts : (
        v.total_retention_in_days == null || ((v.total_retention_in_days >= 4 && v.total_retention_in_days <= 730) || (contains([1095, 1460, 1826, 2191, 2556, 2922, 3288, 3653, 4018, 4383], v.total_retention_in_days)))
      )
    ])
    error_message = "any of: must be between 4 and 730; must be one of: 1095, 1460, 1826, 2191, 2556, 2922, 3288, 3653, 4018, 4383"
  }
}

