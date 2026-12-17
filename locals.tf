locals {
  common_tags = merge(var.tags, {
    project     = var.project
    environment = var.environment
    managed_by  = "terraform"
  })

  resource_name_definitions = {
    resource_group = {
      resource_type     = "resource_group"
      instance_sequence = 1
    }
    virtual_network = {
      resource_type     = "vnet"
      instance_sequence = var.resource_sequences.virtual_network
    }
    subnet_app = {
      resource_type     = "snet"
      instance_sequence = var.resource_sequences.subnet
      suffix            = "app-integration"
    }
    subnet_private_endpoints = {
      resource_type     = "snet"
      instance_sequence = var.resource_sequences.subnet
      suffix            = "private-endpoints"
    }
    nsg_app = {
      resource_type     = "nsg"
      instance_sequence = var.resource_sequences.network_security_group
      suffix            = "app"
    }
    nsg_private_endpoints = {
      resource_type     = "nsg"
      instance_sequence = var.resource_sequences.network_security_group
      suffix            = "private-endpoints"
    }
    dns_link_web = {
      resource_type     = "vnetlink"
      instance_sequence = var.resource_sequences.dns_link
      suffix            = "web"
    }
    dns_link_vault = {
      resource_type     = "vnetlink"
      instance_sequence = var.resource_sequences.dns_link
      suffix            = "vault"
    }
    dns_link_sql = {
      resource_type     = "vnetlink"
      instance_sequence = var.resource_sequences.dns_link
      suffix            = "sql"
    }
    dns_link_blob = {
      resource_type     = "vnetlink"
      instance_sequence = var.resource_sequences.dns_link
      suffix            = "blob"
    }
    dns_link_file = {
      resource_type     = "vnetlink"
      instance_sequence = var.resource_sequences.dns_link
      suffix            = "file"
    }
    dns_link_queue = {
      resource_type     = "vnetlink"
      instance_sequence = var.resource_sequences.dns_link
      suffix            = "queue"
    }
    dns_link_table = {
      resource_type     = "vnetlink"
      instance_sequence = var.resource_sequences.dns_link
      suffix            = "table"
    }
    dns_link_adf = {
      resource_type     = "vnetlink"
      instance_sequence = var.resource_sequences.dns_link
      suffix            = "adf"
    }
    log_analytics = {
      resource_type     = "log"
      instance_sequence = var.resource_sequences.log_analytics
    }
    application_insights = {
      resource_type     = "appi"
      instance_sequence = var.resource_sequences.application_insights
    }
    web_test = {
      resource_type     = "webtest"
      instance_sequence = var.resource_sequences.web_test
      suffix            = "frontend"
    }
    workbook = {
      resource_type     = "workbook"
      instance_sequence = var.resource_sequences.workbook
    }
    key_vault = {
      resource_type     = "kv"
      instance_sequence = var.resource_sequences.key_vault
    }
    key_vault_example_01 = {
      resource_type     = "kv"
      instance_sequence = 1
    }
    key_vault_example_02 = {
      resource_type     = "kv"
      instance_sequence = 2
    }
    key_vault_example_03 = {
      resource_type     = "kv"
      instance_sequence = 3
    }
    identity_frontend = {
      resource_type     = "umi"
      instance_sequence = var.resource_sequences.managed_identity
      suffix            = "frontend"
    }
    identity_backend = {
      resource_type     = "umi"
      instance_sequence = var.resource_sequences.managed_identity
      suffix            = "backend"
    }
    identity_function = {
      resource_type     = "umi"
      instance_sequence = var.resource_sequences.managed_identity
      suffix            = "function"
    }
    storage_account = {
      resource_type     = "st"
      instance_sequence = var.resource_sequences.storage_account
    }
    sql_server = {
      resource_type     = "sql"
      instance_sequence = var.resource_sequences.sql_server
    }
    sql_database_landing_zone = {
      resource_type     = "sqldb"
      instance_sequence = var.resource_sequences.sql_database
      suffix            = "landing"
    }
    sql_database_ram = {
      resource_type     = "sqldb"
      instance_sequence = var.resource_sequences.sql_database
      suffix            = "ram"
    }
    app_service_plan_frontend = {
      resource_type     = "asp"
      instance_sequence = var.resource_sequences.app_service_plan
      suffix            = "frontend"
    }
    app_service_plan_backend = {
      resource_type     = "asp"
      instance_sequence = var.resource_sequences.app_service_plan
      suffix            = "backend"
    }
    app_service_frontend = {
      resource_type     = "app"
      instance_sequence = var.resource_sequences.app_service
      suffix            = "frontend"
    }
    app_service_backend = {
      resource_type     = "app"
      instance_sequence = var.resource_sequences.app_service
      suffix            = "backend"
    }
    data_factory = {
      resource_type     = "adf"
      instance_sequence = var.resource_sequences.data_factory
    }
    data_factory_identity = {
      resource_type     = "adf"
      instance_sequence = var.resource_sequences.data_factory
      suffix            = "umi"
    }
    function_app = {
      resource_type     = "func"
      instance_sequence = var.resource_sequences.function_app
    }
    function_app_plan = {
      resource_type     = "asp"
      instance_sequence = var.resource_sequences.app_service_plan
      suffix            = "function"
    }
    action_group = {
      resource_type     = "ag"
      instance_sequence = var.resource_sequences.action_group
      suffix            = "high"
    }
    alert_api_failures = {
      resource_type     = "alert"
      instance_sequence = var.resource_sequences.alert
      suffix            = "api-failures"
    }
    alert_function_failures = {
      resource_type     = "alert"
      instance_sequence = var.resource_sequences.alert
      suffix            = "function-failures"
    }
    alert_sql_connectivity = {
      resource_type     = "alert"
      instance_sequence = var.resource_sequences.alert
      suffix            = "sql-connectivity"
    }
    alert_adf_pipeline_failures = {
      resource_type     = "alert"
      instance_sequence = var.resource_sequences.alert
      suffix            = "adf-pipeline-failures"
    }
    alert_application_downtime = {
      resource_type     = "alert"
      instance_sequence = var.resource_sequences.alert
      suffix            = "application-downtime"
    }
    alert_frontend_downtime = {
      resource_type     = "alert"
      instance_sequence = var.resource_sequences.alert
      suffix            = "frontend-downtime"
    }
    alert_backend_downtime = {
      resource_type     = "alert"
      instance_sequence = var.resource_sequences.alert
      suffix            = "backend-downtime"
    }
    alert_function_downtime = {
      resource_type     = "alert"
      instance_sequence = var.resource_sequences.alert
      suffix            = "function-downtime"
    }
    private_endpoint_key_vault = {
      resource_type     = "pe"
      instance_sequence = var.resource_sequences.private_endpoint
      suffix            = "key-vault"
    }
    private_endpoint_sql = {
      resource_type     = "pe"
      instance_sequence = var.resource_sequences.private_endpoint
      suffix            = "sql"
    }
    private_endpoint_frontend = {
      resource_type     = "pe"
      instance_sequence = var.resource_sequences.private_endpoint
      suffix            = "frontend"
    }
    private_endpoint_backend = {
      resource_type     = "pe"
      instance_sequence = var.resource_sequences.private_endpoint
      suffix            = "backend"
    }
    private_endpoint_function = {
      resource_type     = "pe"
      instance_sequence = var.resource_sequences.private_endpoint
      suffix            = "function"
    }
    private_endpoint_storage_blob = {
      resource_type     = "pe"
      instance_sequence = var.resource_sequences.private_endpoint
      suffix            = "storage-blob"
    }
    private_endpoint_storage_file = {
      resource_type     = "pe"
      instance_sequence = var.resource_sequences.private_endpoint
      suffix            = "storage-file"
    }
    private_endpoint_storage_queue = {
      resource_type     = "pe"
      instance_sequence = var.resource_sequences.private_endpoint
      suffix            = "storage-queue"
    }
    private_endpoint_storage_table = {
      resource_type     = "pe"
      instance_sequence = var.resource_sequences.private_endpoint
      suffix            = "storage-table"
    }
    private_endpoint_adf = {
      resource_type     = "pe"
      instance_sequence = var.resource_sequences.private_endpoint
      suffix            = "data-factory"
    }
    diagnostic_key_vault = {
      resource_type     = "diag"
      instance_sequence = var.resource_sequences.diagnostic_setting
      suffix            = "key-vault"
    }
    diagnostic_sql_server = {
      resource_type     = "diag"
      instance_sequence = var.resource_sequences.diagnostic_setting
      suffix            = "sql-server"
    }
    diagnostic_data_factory = {
      resource_type     = "diag"
      instance_sequence = var.resource_sequences.diagnostic_setting
      suffix            = "data-factory"
    }
    diagnostic_function_app = {
      resource_type     = "diag"
      instance_sequence = var.resource_sequences.diagnostic_setting
      suffix            = "function-app"
    }
    diagnostic_frontend = {
      resource_type     = "diag"
      instance_sequence = var.resource_sequences.diagnostic_setting
      suffix            = "frontend"
    }
    diagnostic_backend = {
      resource_type     = "diag"
      instance_sequence = var.resource_sequences.diagnostic_setting
      suffix            = "backend"
    }
  }

  sql_database_names = {
    landing_zone = module.naming.names["sql_database_landing_zone"]
    ram          = module.naming.names["sql_database_ram"]
  }
}

data "azurerm_client_config" "current" {}
