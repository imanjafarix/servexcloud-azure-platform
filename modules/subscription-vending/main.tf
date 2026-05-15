##############################################################################
# Subscription Vending Module
#
# Wraps the official Azure Verified Module 'lz-vending' to create new
# subscriptions under a Microsoft Customer Agreement and place them in the
# appropriate management group.
#
# Reference: https://registry.terraform.io/modules/Azure/lz-vending/azurerm
##############################################################################

module "lz_vending" {
  for_each = var.subscriptions

  source  = "Azure/lz-vending/azurerm"
  version = "~> 5.0"

  # Identity and placement
  location = "swedencentral"

  # Subscription creation
  subscription_alias_enabled  = true
  subscription_alias_name     = "sub-${each.key}"
  subscription_display_name   = each.value.display_name
  subscription_workload       = each.value.workload
  subscription_billing_scope  = "/providers/Microsoft.Billing/billingAccounts/${var.billing_account_name}/billingProfiles/${var.billing_profile_name}/invoiceSections/${var.invoice_section_name}"

  # Management group placement
  subscription_management_group_association_enabled = true
  subscription_management_group_id                  = basename(each.value.management_group_id)

  # Tags
  subscription_tags = each.value.tags

  # We do not need the module's networking or role assignments features here
  virtual_network_enabled = false
  role_assignment_enabled = false
}