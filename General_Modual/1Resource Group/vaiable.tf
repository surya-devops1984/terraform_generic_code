variable "rgs" {
  description = "Map of all Resource Groups to create"
  type = map(object({
    name        = string
    location    = string
    managed_by  = optional(string, null)
    tags        = optional(map(string), null)
  }))
}
