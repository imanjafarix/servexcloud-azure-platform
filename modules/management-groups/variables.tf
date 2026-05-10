variable "root_management_group_name" {
  description = "Visningsnamnet på toppnoden under Tenant Root Group (t.ex. 'servexcloud')."
  type        = string

  validation {
    condition     = length(var.root_management_group_name) > 0 && length(var.root_management_group_name) <= 90
    error_message = "Management group-namnet måste vara mellan 1 och 90 tecken."
  }
}

variable "root_management_group_id_suffix" {
  description = "Det interna ID-suffixet (utan 'mg-' prefix). Används för att bygga unikt MG-ID."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.root_management_group_id_suffix))
    error_message = "Endast små bokstäver, siffror och bindestreck är tillåtna."
  }
}

variable "tenant_root_id" {
  description = "Tenant ID — används som parent_management_group_id för rotnoden."
  type        = string
}

variable "child_management_groups" {
  description = <<-EOT
    En karta över barn-management-groups som ska skapas under root-noden.
    Nyckeln blir både ID-suffix och visningsnamn-bas.
    'parent_key' anger vilken annan barn-MG i samma karta som ska vara förälder
    (eller null/omitted för att hänga direkt under root).
  EOT

  type = map(object({
    display_name = string
    parent_key   = optional(string)
  }))

  default = {}
}