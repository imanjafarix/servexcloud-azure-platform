##############################################################################
# Policies module — Baseline governance
#
# Assigns Microsoft's built-in policy definitions to a given management
# group. Uses built-in policies for allowed locations, allowed resource
# types, and required tags.
#
# Design note: We are NOT using a custom initiative here because the three
# policies belong to different categories. For larger policy sets, a custom
# initiative should be created so they can be managed together.
##############################################################################

# Local values — calculated constants to keep the code clean
locals {
  # Built-in policy definition IDs (these are Microsoft-global and identical across all tenants)
  # Source: portal.azure.com → Policy → Definitions
  allowed_locations_policy_id      = "/providers/Microsoft.Authorization/policyDefinitions/e56962a6-4747-49cd-b67b-bf8b01975c4c"
  allowed_locations_rg_policy_id   = "/providers/Microsoft.Authorization/policyDefinitions/e765b5de-1225-4ba3-bd56-1ac6695af988"
  require_tag_policy_id            = "/providers/Microsoft.Authorization/policyDefinitions/871b6d14-10aa-478d-b590-94f262ecfa99"
}

##############################################################################
# 1. Allowed regions for resources
##############################################################################

resource "azurerm_management_group_policy_assignment" "allowed_locations" {
  name                 = "allowed-locations"
  display_name         = "Allowed locations for resources"
  description          = "Restricts where resources can be created. Helps prevent accidental data sovereignty violations and unexpected costs."
  policy_definition_id = local.allowed_locations_policy_id
  management_group_id  = var.management_group_id

  parameters = jsonencode({
    listOfAllowedLocations = {
      value = var.allowed_locations
    }
    effect = {
      value = var.policy_effect
    }
  })
}

##############################################################################
# 2. Allowed regions for resource groups
# (Resource groups use a separate policy from resources — Azure quirk)
##############################################################################

resource "azurerm_management_group_policy_assignment" "allowed_locations_rg" {
  name                 = "allowed-locations-rg"
  display_name         = "Allowed locations for resource groups"
  description          = "Same rule as above, but for resource groups (requires a separate policy in Azure)."
  policy_definition_id = local.allowed_locations_rg_policy_id
  management_group_id  = var.management_group_id

  parameters = jsonencode({
    listOfAllowedLocations = {
      value = var.allowed_locations
    }
    effect = {
      value = var.policy_effect
    }
  })
}

##############################################################################
# 3. Require mandatory tags
# Loops through var.required_tags and creates one assignment per tag.
##############################################################################

resource "azurerm_management_group_policy_assignment" "require_tags" {
  for_each = toset(var.required_tags)

  name                 = "require-tag-${each.value}"
  display_name         = "Require tag '${each.value}' on resources"
  description          = "Resources missing the '${each.value}' tag are flagged. Ensures traceability for cost and ownership."
  policy_definition_id = local.require_tag_policy_id
  management_group_id  = var.management_group_id

##############################################################################
# 3. Require mandatory tags
#
# NOTE: The built-in policy definition for 'require-tag' has a hardcoded
# Audit effect and therefore does NOT accept an 'effect' parameter.
# We only pass 'tagName'. To enforce a Deny effect for tag requirements,
# a separate custom definition or another built-in policy is required
# (for example, 'require-tag-and-value').
##############################################################################
parameters = jsonencode({
    tagName = {
      value = each.value
    }
  })
}