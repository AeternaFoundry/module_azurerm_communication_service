variable "communication_services" {
  description = <<EOT
Map of communication_services, attributes below
Required:
    - data_location
    - name
    - resource_group_name
Optional:
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    data_location       = string
    name                = string
    resource_group_name = string
    tags                = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.communication_services : (
        can(regex("^(([a-zA-Z])|([a-zA-Z][0-9a-zA-Z-]{0,62}[0-9a-zA-Z]))$", v.name))
      )
    ])
    error_message = "must be between 1 and 64 characters in length and start with letters and contain only letters, numbers and hyphens. And it cannot end with hyphen"
  }
  validation {
    condition = alltrue([
      for k, v in var.communication_services : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.communication_services : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.communication_services : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.communication_services : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.communication_services : (
        contains(["Africa", "Asia Pacific", "Australia", "Brazil", "Canada", "Europe", "France", "Germany", "India", "Japan", "Korea", "Norway", "Switzerland", "UAE", "UK", "United States", "usgov"], v.data_location)
      )
    ])
    error_message = "must be one of: \"Africa\", \"Asia Pacific\", \"Australia\", \"Brazil\", \"Canada\", \"Europe\", \"France\", \"Germany\", \"India\", \"Japan\", \"Korea\", \"Norway\", \"Switzerland\", \"UAE\", \"UK\", \"United States\", \"usgov\""
  }
  validation {
    condition = alltrue([
      for k, v in var.communication_services : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

