variable "subscription_id" {
  description = "Subscription där provider initieras. Inga resurser skapas här (MGs lever på tenant-nivå), men providern kräver en subscription för autentisering."
  type        = string
}

variable "root_management_group_name" {
  description = "Visningsnamnet på toppnoden i hierarkin."
  type        = string
  default     = "servexcloud"
}

variable "root_management_group_id_suffix" {
  description = "ID-suffixet för toppnoden (används för att bygga unika MG-IDs)."
  type        = string
  default     = "servexcloud"
}