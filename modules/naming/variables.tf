variable "organization" {
  description = "Organization code used in resource group names."
  type        = string
}

variable "business_unit" {
  description = "Business unit code used in resource group names."
  type        = string
}

variable "platform" {
  description = "Platform code used in resource group names."
  type        = string
}

variable "subscription_code" {
  description = "Human-readable subscription code; does not create or select a subscription."
  type        = string
}

variable "environment" {
  description = "Environment code resolved through the module's application ID map."
  type        = string
}

variable "application_id" {
  description = "Optional application ID override. Leave empty to resolve it from environment."
  type        = string
  default     = ""
}

variable "workload" {
  description = "Workload code appended to the application ID."
  type        = string
}

variable "resources" {
  description = "Resource names to generate, keyed by their use in the calling configuration."
  type = map(object({
    resource_type     = string
    instance_sequence = number
    suffix            = optional(string, "")
  }))

  validation {
    condition = alltrue([
      for resource in values(var.resources) :
      resource.instance_sequence >= 1 &&
      resource.instance_sequence <= 99 &&
      resource.instance_sequence == floor(resource.instance_sequence) &&
      can(regex("^[a-z][a-z0-9_-]{0,31}$", resource.resource_type)) &&
      (resource.suffix == "" || can(regex("^[a-z0-9]+(-[a-z0-9]+)*$", resource.suffix)))
    ])
    error_message = "Resource types must be lowercase codes; sequences must be integers from 1 to 99; suffixes must be lowercase alphanumeric segments separated by hyphens."
  }
}
