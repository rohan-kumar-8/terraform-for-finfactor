monitor_activity_log_alerts = {
"resource-disk-config-change-alert" = {
    name                = "RESOURCE DISK CONFIG CHANGE ALERT"
    resource_group_name = "rg-si-prod-monitoring-axisexport-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/FINFACTOR-PROD-HUB-DC-RG/providers/Microsoft.Compute/disks/dataexportaxis-OS-Disk-VM", "/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/FINFACTOR-PROD-HUB-DC-RG/providers/Microsoft.Compute/disks/finfactor-prod-jumperbox_OsDisk_1_0a81da6fa2e74ba69f19c1c20cbcc386", "/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/FINFACTOR-PROD-HUB-DC-RG/providers/Microsoft.Compute/disks/finfactor-win-jumperbox-OS-Disk", "/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.Compute/disks/dr-win-jumpbox_OsDisk_1_aff3de1cb8bc4d87a5b3dba8edafb39e", "/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/rg-si-prod-monitoring-axisexport-01/providers/Microsoft.Compute/disks/Axis-data-export-dr-disk", "/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.Compute/disks/finfactor-dr-jumperbox_OsDisk", "/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/mc_finfactor-prod-hub-dc-rg_finfactor-prod-aks_centralindia/providers/Microsoft.Compute/disks/pvc-e0fceadc-718a-4c7f-93b9-37a1ba8f36f3"]
    description         = "This Alert would be triggered for any administrative activities on the Disks"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "admin-alert"
      },
    ]
  }
"app-gateway-config-change-alert" = {
    name                = "APP GATEWAY CONFIG CHANGE ALERT"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/finfactor-prod-hub-dc-rg/providers/Microsoft.Network/applicationGateways/finfactor-prod-appgw", "/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.Network/applicationGateways/finfactor-dr-appgw"]
    description         = "DEVOPS | APP GATEWAY CONFIG ALERT | https://learn.zoho.com/support-doc\nThis Alert has been setup for any config change in APP Gateways"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  }
  "asg-admin-activities" = {
    name                = "ASG Admin activities"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | ASG Admin activities | https://learn.zoho.in/support-doc\nAlert rule for Application Security Group admin activities"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      resource_type = "microsoft.network/applicationsecuritygroups"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  }
  "create-or-update-public-ip-addresses-alert" = {
    name                = "Create or Update Public IP Addresses alert"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | Create or Update Public IP Addresses alert | https://learn.zoho.in/CreateOrUpdatePublicIPAddressesAlert"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      operation_name = "Microsoft.Network/publicIPAddresses/write"
      resource_type = "microsoft.network/publicipaddresses"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  }
  "create-policy-assignment" = {
    name                = "Create Policy Assignment"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | Create Policy Assignment | https://learn.zoho.in/CreatePolicyAssignment"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      operation_name = "Microsoft.Authorization/policyAssignments/write"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "devops"
      },
    ]
  }
  "create-specific-polic-operations-alert" = {
    name                = "Create specific polic operations alert"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | Create specific polic operations alert | https://learn.zoho.in/CreateSpecificPolicOperationsAlert"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      operation_name = "Microsoft.Authorization/policyAssignments/write"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "devops"
      },
    ]
  }
  "create-update-network-security-group" = {
    name                = "Create Update Network Security Group"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | Create Update Network Security Group | https://learn.zoho.in/CreateUpdateNetworkSecurityGroup\n"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      operation_name = "Microsoft.Network/networkSecurityGroups/write"
      resource_type = "microsoft.network/networksecuritygroups"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  }
  "create-update-security-solution" = {
    name                = "Create Update Security Solution"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | Create Update Security Solution | https://learn.zoho.in/CreateUpdateSecuritySolution"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Security"
      operation_name = "Microsoft.Security/securitySolutions/write"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "devops"
      },
    ]
  }
  "delete-network-security-group-alert" = {
    name                = "Delete Network Security Group Alert"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | Delete Network Security Group Alert | https://learn.zoho.in/DeleteNetworkSecurityGroupAlert"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      operation_name = "Microsoft.Network/networkSecurityGroups/delete"
      resource_type = "microsoft.network/networksecuritygroups"
      levels = ["Warning"]
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  }
  "delete-network-security-group-rule" = {
    name                = "Delete Network Security Group Rule"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | Delete Network Security Group Rule | https://learn.zoho.in/DeleteNetworkSecurityGroupRule"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      operation_name = "Microsoft.Network/networkSecurityGroups/securityRules/delete"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  }
  "delete-network-security-group-rule-alert" = {
    name                = "Delete network security group rule alert"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | Delete network security group rule alert | https://learn.zoho.in/DeleteNetworkSecurityGroupRuleAlert"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      operation_name = "Microsoft.Network/networkSecurityGroups/securityRules/delete"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "devops"
      },
    ]
  }
  "delete-public-ip-address-alert" = {
    name                = "Delete Public IP Address Alert"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | Delete Public IP Address Alert | https://learn.zoho.in/DeletePublicIPAddressAlert"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      operation_name = "Microsoft.Network/publicIPAddresses/delete"
      resource_type = "microsoft.network/publicipaddresses"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  }
  "delete-security-solution" = {
    name                = "Delete Security Solution"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | Delete Security Solution | https://learn.zoho.in/DeleteSecuritySolution"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Security"
      operation_name = "Microsoft.Security/securitySolutions/delete"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "devops"
      },
    ]
  }
  "delete-specific-policy-operations-alert" = {
    name                = "Delete specific Policy operations alert"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | Delete specific Policy operations alert | https://learn.zoho.in/DeleteSpecificPolicyOperationsAlert"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      operation_name = "Microsoft.Authorization/policyAssignments/delete"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "devops"
      },
    ]
  }
  "firewall-admin-activity" = {
    name                = "Firewall admin activity"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | Firewall Admin Activity | https://learn.zoho.in/support-doc\nAlert rule for firewall admin activities"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      resource_type = "microsoft.network/firewallpolicies"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  }
  "nsg-admin-activity-monitoring-rule" = {
    name                = "NSG admin activity monitoring rule"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | NSG admin activity monitoring rule | https://learn.zoho.in/support-doc"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      resource_type = "microsoft.network/networksecuritygroups"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "devops"
      },
    ]
  }
  "permiter-security-monitoring" = {
    name                = "Permiter Security Monitoring"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | Permiter Security Monitoring | https://learn.zoho.in/support-doc"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      resource_type = "microsoft.network/networksecurityperimeters"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  }
  "security-alert-rule" = {
    name                = "Security Alert Rule"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | Security Alert Rule | https://learn.zoho.in/support-doc"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Security"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  }
  "sql-server-alert" = {
    name                = "SQL SERVER ALERT"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0"]
    description         = "DEVOPS | SQL SERVER ALERT | https://learn.zoho.in/support-doc"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      resource_type = "microsoft.sql/servers"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  }
  "vm-jumperbox-dc-dr-admin-activity-alert" = {
    name                = "VM JUMPERBOX DC-DR ADMIN ACTIVITY ALERT"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/FINFACTOR-PROD-HUB-DC-RG/providers/Microsoft.Compute/virtualMachines/finfactor-prod-jumperbox", "/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.Compute/virtualMachines/finfactor-dr-jumperbox"]
    description         = "DEVOPS | VMJUMPERBOXDC-DRADMINACTIVITYALERT | https://learn.zoho.in/support-doc\nThis Alert is configured to monitor Administration Log Activity"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category = "Administrative"
      levels = []
      statuses = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "devops"
      },
    ]
  }
}