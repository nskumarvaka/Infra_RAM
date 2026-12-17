locals {
  environment_application_ids = {
    dev  = "c42d1"
    qa   = "c42q1"
    uat  = "c42u1"
    prod = "c42p1"
  }

  effective_application_id = var.application_id != "" ? var.application_id : lookup(local.environment_application_ids, var.environment, "")

  names = {
    for key, resource in var.resources :
    key => resource.resource_type == "resource_group" ? join("-", [
      var.organization,
      var.business_unit,
      var.platform,
      var.subscription_code,
      local.effective_application_id,
      var.workload
      ]) : format(
      "%s%s-%s%02d%s",
      local.effective_application_id,
      var.workload,
      resource.resource_type,
      resource.instance_sequence,
      resource.suffix == "" ? "" : "-${resource.suffix}"
    )
  }
}
