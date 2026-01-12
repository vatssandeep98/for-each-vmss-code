variable "rgs" {
    type= map(object({
        name     = string
        location = string
        tags     = optional(map(string))
    }))
  
}
variable "storage_accounts" {
  description = "A map of storage account configurations"
  type = map(object({
    name                     = string
    resource_group_name      = string
    location                 = string
    account_tier             = string
    account_replication_type = string
    tags                     = optional(map(string))

  }))
}

variable "vnets" {
  type = map(object({
    name = string
    location = string
    resource_group_name = string
    address_space = list(string)
    dns_servers = optional(list(string), [])
   subnets = optional(map(object({
      subnet_name      = string
      address_prefixes = list(string)
    })), {})
    tags = optional(map(string))
  }
  ))
}
