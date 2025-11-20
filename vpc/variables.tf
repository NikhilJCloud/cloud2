variable "cidr_block" {
description = "cidr block"
default = string
}

variable "private" {
  description = "private subnet cidr"
  default = list[string]
}

variable "public" {
  description = "public subnet cidr"
  default = list[string]
}
variable "avaibility_zones" {
  description = "avaibility_zones"
  default = list[string]
}

