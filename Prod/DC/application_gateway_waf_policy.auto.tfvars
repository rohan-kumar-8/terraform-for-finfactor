waf_policies = {
  "finfactor-dc-appgw-waf-policy" = {
    name                = "appgw-wafpolicy-ci-dc-01"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    location            = "centralindia"
    tags = {
      product = "Common"
    }

    managed_rules = {
      managed_rule_sets = [
        {
          type    = "OWASP"
          version = "3.2"
          rule_group_overrides = [
            {
              rule_group_name = "General"
              rules = [
                { id = "200002", enabled = false, action = "AnomalyScoring" },
                { id = "200003", enabled = false, action = "AnomalyScoring" },
                { id = "200004", enabled = false, action = "AnomalyScoring" }
              ]
            },
            {
              rule_group_name = "REQUEST-911-METHOD-ENFORCEMENT"
              rules = [
                { id = "911100", enabled = false, action = "AnomalyScoring" }
              ]
            },
            {
              rule_group_name = "REQUEST-913-SCANNER-DETECTION"
              rules = [
                { id = "913100", enabled = false, action = "AnomalyScoring" },
                { id = "913101", enabled = false, action = "AnomalyScoring" },
                { id = "913102", enabled = false, action = "AnomalyScoring" },
                { id = "913110", enabled = false, action = "AnomalyScoring" },
                { id = "913120", enabled = false, action = "AnomalyScoring" }
              ]
            },
            {
              rule_group_name = "REQUEST-920-PROTOCOL-ENFORCEMENT"
              rules = [
                { id = "920100", enabled = false, action = "AnomalyScoring" },
                { id = "920120", enabled = false, action = "AnomalyScoring" },
                { id = "920121", enabled = false, action = "AnomalyScoring" },
                { id = "920160", enabled = false, action = "AnomalyScoring" },
                { id = "920170", enabled = false, action = "AnomalyScoring" },
                { id = "920171", enabled = false, action = "AnomalyScoring" },
                { id = "920180", enabled = false, action = "AnomalyScoring" },
                { id = "920190", enabled = false, action = "AnomalyScoring" },
                { id = "920200", enabled = false, action = "AnomalyScoring" },
                { id = "920201", enabled = false, action = "AnomalyScoring" },
                { id = "920202", enabled = false, action = "AnomalyScoring" },
                { id = "920210", enabled = false, action = "AnomalyScoring" },
                { id = "920220", enabled = false, action = "AnomalyScoring" },
                { id = "920230", enabled = false, action = "AnomalyScoring" },
                { id = "920240", enabled = false, action = "AnomalyScoring" },
                { id = "920250", enabled = false, action = "AnomalyScoring" },
                { id = "920260", enabled = false, action = "AnomalyScoring" },
                { id = "920270", enabled = false, action = "AnomalyScoring" },
                { id = "920271", enabled = false, action = "AnomalyScoring" },
                { id = "920272", enabled = false, action = "AnomalyScoring" },
                { id = "920273", enabled = false, action = "AnomalyScoring" },
                { id = "920274", enabled = false, action = "AnomalyScoring" },
                { id = "920280", enabled = false, action = "AnomalyScoring" },
                { id = "920290", enabled = false, action = "AnomalyScoring" },
                { id = "920300", enabled = false, action = "AnomalyScoring" },
                { id = "920310", enabled = false, action = "AnomalyScoring" },
                { id = "920311", enabled = false, action = "AnomalyScoring" },
                { id = "920320", enabled = false, action = "AnomalyScoring" },
                { id = "920330", enabled = false, action = "AnomalyScoring" },
                { id = "920340", enabled = false, action = "AnomalyScoring" },
                { id = "920341", enabled = false, action = "AnomalyScoring" },
                { id = "920350", enabled = false, action = "AnomalyScoring" },
                { id = "920420", enabled = false, action = "AnomalyScoring" },
                { id = "920430", enabled = false, action = "AnomalyScoring" },
                { id = "920440", enabled = false, action = "AnomalyScoring" },
                { id = "920450", enabled = false, action = "AnomalyScoring" },
                { id = "920460", enabled = false, action = "AnomalyScoring" },
                { id = "920470", enabled = false, action = "AnomalyScoring" },
                { id = "920480", enabled = false, action = "AnomalyScoring" }
              ]
            },
            {
              rule_group_name = "REQUEST-921-PROTOCOL-ATTACK"
              rules = [
                { id = "921110", enabled = false, action = "AnomalyScoring" },
                { id = "921120", enabled = false, action = "AnomalyScoring" },
                { id = "921130", enabled = false, action = "AnomalyScoring" },
                { id = "921140", enabled = false, action = "AnomalyScoring" },
                { id = "921150", enabled = false, action = "AnomalyScoring" },
                { id = "921151", enabled = false, action = "AnomalyScoring" },
                { id = "921160", enabled = false, action = "AnomalyScoring" },
                { id = "921170", enabled = false, action = "AnomalyScoring" },
                { id = "921180", enabled = false, action = "AnomalyScoring" }
              ]
            },
            {
              rule_group_name = "REQUEST-930-APPLICATION-ATTACK-LFI"
              rules = [
                { id = "930100", enabled = false, action = "AnomalyScoring" },
                { id = "930110", enabled = false, action = "AnomalyScoring" },
                { id = "930120", enabled = false, action = "AnomalyScoring" },
                { id = "930130", enabled = false, action = "AnomalyScoring" }
              ]
            },
            {
              rule_group_name = "REQUEST-931-APPLICATION-ATTACK-RFI"
              rules = [
                { id = "931100", enabled = false, action = "AnomalyScoring" },
                { id = "931110", enabled = false, action = "AnomalyScoring" },
                { id = "931120", enabled = false, action = "AnomalyScoring" },
                { id = "931130", enabled = false, action = "AnomalyScoring" }
              ]
            },
            {
              rule_group_name = "REQUEST-932-APPLICATION-ATTACK-RCE"
              rules = [
                { id = "932100", enabled = false, action = "AnomalyScoring" },
                { id = "932105", enabled = false, action = "AnomalyScoring" },
                { id = "932106", enabled = false, action = "AnomalyScoring" },
                { id = "932110", enabled = false, action = "AnomalyScoring" },
                { id = "932115", enabled = false, action = "AnomalyScoring" },
                { id = "932120", enabled = false, action = "AnomalyScoring" },
                { id = "932130", enabled = false, action = "AnomalyScoring" },
                { id = "932140", enabled = false, action = "AnomalyScoring" },
                { id = "932150", enabled = false, action = "AnomalyScoring" },
                { id = "932160", enabled = false, action = "AnomalyScoring" },
                { id = "932170", enabled = false, action = "AnomalyScoring" },
                { id = "932171", enabled = false, action = "AnomalyScoring" },
                { id = "932180", enabled = false, action = "AnomalyScoring" },
                { id = "932190", enabled = false, action = "AnomalyScoring" }
              ]
            },
            {
              rule_group_name = "REQUEST-933-APPLICATION-ATTACK-PHP"
              rules = [
                { id = "933100", enabled = false, action = "AnomalyScoring" },
                { id = "933110", enabled = false, action = "AnomalyScoring" },
                { id = "933111", enabled = false, action = "AnomalyScoring" },
                { id = "933120", enabled = false, action = "AnomalyScoring" },
                { id = "933130", enabled = false, action = "AnomalyScoring" },
                { id = "933131", enabled = false, action = "AnomalyScoring" },
                { id = "933140", enabled = false, action = "AnomalyScoring" },
                { id = "933150", enabled = false, action = "AnomalyScoring" },
                { id = "933151", enabled = false, action = "AnomalyScoring" },
                { id = "933160", enabled = false, action = "AnomalyScoring" },
                { id = "933161", enabled = false, action = "AnomalyScoring" },
                { id = "933170", enabled = false, action = "AnomalyScoring" },
                { id = "933180", enabled = false, action = "AnomalyScoring" },
                { id = "933190", enabled = false, action = "AnomalyScoring" },
                { id = "933200", enabled = false, action = "AnomalyScoring" },
                { id = "933210", enabled = false, action = "AnomalyScoring" }
              ]
            },
            {
              rule_group_name = "REQUEST-941-APPLICATION-ATTACK-XSS"
              rules = [
                { id = "941100", enabled = false, action = "AnomalyScoring" },
                { id = "941101", enabled = false, action = "AnomalyScoring" },
                { id = "941110", enabled = false, action = "AnomalyScoring" },
                { id = "941120", enabled = false, action = "AnomalyScoring" },
                { id = "941130", enabled = false, action = "AnomalyScoring" },
                { id = "941140", enabled = false, action = "AnomalyScoring" },
                { id = "941150", enabled = false, action = "AnomalyScoring" },
                { id = "941160", enabled = false, action = "AnomalyScoring" },
                { id = "941170", enabled = false, action = "AnomalyScoring" },
                { id = "941180", enabled = false, action = "AnomalyScoring" },
                { id = "941190", enabled = false, action = "AnomalyScoring" },
                { id = "941200", enabled = false, action = "AnomalyScoring" },
                { id = "941210", enabled = false, action = "AnomalyScoring" },
                { id = "941220", enabled = false, action = "AnomalyScoring" },
                { id = "941230", enabled = false, action = "AnomalyScoring" },
                { id = "941240", enabled = false, action = "AnomalyScoring" },
                { id = "941250", enabled = false, action = "AnomalyScoring" },
                { id = "941260", enabled = false, action = "AnomalyScoring" },
                { id = "941270", enabled = false, action = "AnomalyScoring" },
                { id = "941280", enabled = false, action = "AnomalyScoring" },
                { id = "941290", enabled = false, action = "AnomalyScoring" },
                { id = "941300", enabled = false, action = "AnomalyScoring" },
                { id = "941310", enabled = false, action = "AnomalyScoring" },
                { id = "941320", enabled = false, action = "AnomalyScoring" },
                { id = "941330", enabled = false, action = "AnomalyScoring" },
                { id = "941340", enabled = false, action = "AnomalyScoring" },
                { id = "941350", enabled = false, action = "AnomalyScoring" },
                { id = "941360", enabled = false, action = "AnomalyScoring" }
              ]
            },
            {
              rule_group_name = "REQUEST-942-APPLICATION-ATTACK-SQLI"
              rules = [
                { id = "942100", enabled = false, action = "AnomalyScoring" },
                { id = "942110", enabled = false, action = "AnomalyScoring" },
                { id = "942120", enabled = false, action = "AnomalyScoring" },
                { id = "942130", enabled = false, action = "AnomalyScoring" },
                { id = "942140", enabled = false, action = "AnomalyScoring" },
                { id = "942150", enabled = false, action = "AnomalyScoring" },
                { id = "942160", enabled = false, action = "AnomalyScoring" },
                { id = "942170", enabled = false, action = "AnomalyScoring" },
                { id = "942180", enabled = false, action = "AnomalyScoring" },
                { id = "942190", enabled = false, action = "AnomalyScoring" },
                { id = "942200", enabled = false, action = "AnomalyScoring" },
                { id = "942210", enabled = false, action = "AnomalyScoring" },
                { id = "942220", enabled = false, action = "AnomalyScoring" },
                { id = "942230", enabled = false, action = "AnomalyScoring" },
                { id = "942240", enabled = false, action = "AnomalyScoring" },
                { id = "942250", enabled = false, action = "AnomalyScoring" },
                { id = "942251", enabled = false, action = "AnomalyScoring" },
                { id = "942260", enabled = false, action = "AnomalyScoring" },
                { id = "942270", enabled = false, action = "AnomalyScoring" },
                { id = "942280", enabled = false, action = "AnomalyScoring" },
                { id = "942290", enabled = false, action = "AnomalyScoring" },
                { id = "942300", enabled = false, action = "AnomalyScoring" },
                { id = "942310", enabled = false, action = "AnomalyScoring" },
                { id = "942320", enabled = false, action = "AnomalyScoring" },
                { id = "942330", enabled = false, action = "AnomalyScoring" },
                { id = "942340", enabled = false, action = "AnomalyScoring" },
                { id = "942350", enabled = false, action = "AnomalyScoring" },
                { id = "942360", enabled = false, action = "AnomalyScoring" },
                { id = "942361", enabled = false, action = "AnomalyScoring" },
                { id = "942370", enabled = false, action = "AnomalyScoring" },
                { id = "942380", enabled = false, action = "AnomalyScoring" },
                { id = "942390", enabled = false, action = "AnomalyScoring" },
                { id = "942400", enabled = false, action = "AnomalyScoring" },
                { id = "942410", enabled = false, action = "AnomalyScoring" },
                { id = "942420", enabled = false, action = "AnomalyScoring" },
                { id = "942421", enabled = false, action = "AnomalyScoring" },
                { id = "942430", enabled = false, action = "AnomalyScoring" },
                { id = "942431", enabled = false, action = "AnomalyScoring" },
                { id = "942432", enabled = false, action = "AnomalyScoring" },
                { id = "942440", enabled = false, action = "AnomalyScoring" },
                { id = "942450", enabled = false, action = "AnomalyScoring" },
                { id = "942460", enabled = false, action = "AnomalyScoring" },
                { id = "942470", enabled = false, action = "AnomalyScoring" },
                { id = "942480", enabled = false, action = "AnomalyScoring" },
                { id = "942490", enabled = false, action = "AnomalyScoring" },
                { id = "942500", enabled = false, action = "AnomalyScoring" }
              ]
            },
            {
              rule_group_name = "REQUEST-943-APPLICATION-ATTACK-SESSION-FIXATION"
              rules = [
                { id = "943100", enabled = false, action = "AnomalyScoring" },
                { id = "943110", enabled = false, action = "AnomalyScoring" },
                { id = "943120", enabled = false, action = "AnomalyScoring" }
              ]
            },
            {
              rule_group_name = "REQUEST-944-APPLICATION-ATTACK-JAVA"
              rules = [
                { id = "944100", enabled = false, action = "AnomalyScoring" },
                { id = "944110", enabled = false, action = "AnomalyScoring" },
                { id = "944120", enabled = false, action = "AnomalyScoring" },
                { id = "944130", enabled = false, action = "AnomalyScoring" },
                { id = "944200", enabled = false, action = "AnomalyScoring" },
                { id = "944210", enabled = false, action = "AnomalyScoring" },
                { id = "944240", enabled = false, action = "AnomalyScoring" },
                { id = "944250", enabled = false, action = "AnomalyScoring" }
              ]
            },
            {
              rule_group_name = "Known-CVEs"
              rules = [
                { id = "800100", enabled = false, action = "AnomalyScoring" },
                { id = "800110", enabled = false, action = "AnomalyScoring" },
                { id = "800111", enabled = false, action = "AnomalyScoring" },
                { id = "800112", enabled = false, action = "AnomalyScoring" },
                { id = "800113", enabled = false, action = "AnomalyScoring" },
                { id = "800114", enabled = false, action = "Log" }
              ]
            }
          ]
        }
      ]
    }

    policy_settings = {
      enabled                                   = true
      file_upload_enforcement                   = true
      file_upload_limit_in_mb                   = 100
      js_challenge_cookie_expiration_in_minutes = 30
      max_request_body_size_in_kb               = 128
      mode                                      = "Prevention"
      request_body_check                        = true
      request_body_enforcement                  = true
      request_body_inspect_limit_in_kb          = 128
    }
  }
}
