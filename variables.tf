variable "vpc_config" {
    description = "to get the cidr and name of vpc from user"
    type = object({
      name = string
      cidr_block = string
    })
    validation {
      condition = can(cidrnetmask(var.vpc_config.cidr_block))
      error_message = "invalid cidr format"
    }
  
}
variable "subnet_config" {
    description = "to get the cidr and name of vpc from user"
    type = map(object({
      cidr_block = string
      az= string 
      public = optional(bool,false)
    }))
    validation {
      condition = alltrue([for config in var.subnet_config : can(cidrnetmask(config.cidr_block))])
      error_message = "invalid cidr format"
    }
  
}