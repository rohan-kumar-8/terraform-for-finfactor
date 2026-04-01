resource "azurerm_web_application_firewall_policy" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags

  dynamic "custom_rules" {
    for_each = var.custom_rules
    content {
      name      = custom_rules.value.name
      priority  = custom_rules.value.priority
      rule_type = custom_rules.value.rule_type
      action    = custom_rules.value.action
      enabled   = custom_rules.value.enabled

      dynamic "match_conditions" {
        for_each = custom_rules.value.match_conditions
        content {
          match_variables {
            variable_name = match_conditions.value.match_variables.variable_name
            selector      = match_conditions.value.match_variables.selector
          }
          operator           = match_conditions.value.operator
          negation_condition = match_conditions.value.negation_condition
          match_values       = match_conditions.value.match_values
          transforms         = match_conditions.value.transforms
        }
      }
    }
  }

  dynamic "managed_rules" {
    for_each = var.managed_rules != null ? [var.managed_rules] : []
    content {
      dynamic "managed_rule_set" {
        for_each = managed_rules.value.managed_rule_sets
        content {
          type    = managed_rule_set.value.type
          version = managed_rule_set.value.version

          dynamic "rule_group_override" {
            for_each = managed_rule_set.value.rule_group_overrides
            content {
              rule_group_name = rule_group_override.value.rule_group_name

              dynamic "rule" {
                for_each = rule_group_override.value.rules
                content {
                  id      = rule.value.id
                  action  = rule.value.action
                  enabled = rule.value.enabled
                }
              }
            }
          }
        }
      }

      dynamic "exclusion" {
        for_each = managed_rules.value.exclusions
        content {
          match_variable          = exclusion.value.match_variable
          selector                = exclusion.value.selector
          selector_match_operator = exclusion.value.selector_match_operator
        }
      }
    }
  }

  dynamic "policy_settings" {
    for_each = var.policy_settings != null ? [var.policy_settings] : []
    content {
      enabled                                   = policy_settings.value.enabled
      mode                                      = policy_settings.value.mode
      request_body_check                        = policy_settings.value.request_body_check
      file_upload_limit_in_mb                   = policy_settings.value.file_upload_limit_in_mb
      max_request_body_size_in_kb               = policy_settings.value.max_request_body_size_in_kb
      request_body_inspect_limit_in_kb          = policy_settings.value.request_body_inspect_limit_in_kb
      file_upload_enforcement                   = policy_settings.value.file_upload_enforcement
      request_body_enforcement                  = policy_settings.value.request_body_enforcement
      js_challenge_cookie_expiration_in_minutes = policy_settings.value.js_challenge_cookie_expiration_in_minutes
    }
  }
}
