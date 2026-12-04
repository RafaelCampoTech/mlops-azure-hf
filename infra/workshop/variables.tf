variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "eastus"
}

variable "project" {
  description = "Short project name, used as the base name for resources."
  type        = string
}

variable "alert_email" {
  type        = string
  description = "Email address that receives budget alerts."
}

# Remaining inputs stay on the base module defaults. Uncomment to override.
# variable "tags" {
#   type        = map(string)
#   description = "Tags applied to every resource in the group."
# }
#
# variable "monthly_budget" {
#   type        = number
#   description = "Monthly budget in USD for the resource group."
# }
#
# variable "budget_start_date" {
#   type        = string
#   description = "First day of the budget period, in ISO 8601 format."
# }
