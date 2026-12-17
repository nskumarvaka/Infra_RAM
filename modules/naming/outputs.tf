output "application_id" {
  description = "Application ID resolved for the selected environment."
  value       = local.effective_application_id

  precondition {
    condition     = local.effective_application_id != ""
    error_message = "Set environment to a mapped environment or provide an application_id override."
  }
}

output "names" {
  description = "Generated names keyed by the resource definitions supplied to the module."
  value       = local.names

  precondition {
    condition = alltrue([
      for key, resource in var.resources :
      resource.resource_type == "resource_group" ?
      length(local.names[key]) <= 90 && can(regex("^[a-z0-9]+(-[a-z0-9]+)*$", local.names[key])) :
      resource.resource_type == "kv" ?
      length(local.names[key]) >= 3 && length(local.names[key]) <= 24 && can(regex("^[a-zA-Z][a-zA-Z0-9-]{1,22}[a-zA-Z0-9]$", local.names[key])) :
      resource.resource_type == "st" ?
      length(local.names[key]) >= 3 && length(local.names[key]) <= 24 && can(regex("^[a-z0-9]{3,24}$", local.names[key])) :
      resource.resource_type == "adf" ?
      length(local.names[key]) >= 3 && length(local.names[key]) <= 63 && can(regex("^[a-zA-Z0-9][a-zA-Z0-9-]{1,61}[a-zA-Z0-9]$", local.names[key])) :
      length(local.names[key]) <= 128 && can(regex("^[a-zA-Z0-9][a-zA-Z0-9_-]*$", local.names[key]))
    ])
    error_message = "A generated name violates the Azure resource naming constraints for its resource type."
  }
}
