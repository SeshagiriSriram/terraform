variable "vnet_name" {
  type        = string
  description = "Name of the vNet"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group where the vNet will be placed"
}

variable "location" {
  description = "The Azure region where the resources will be placed"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space to assign to the vNet"
  type        = string
}


variable "subnet_name" {
  description = "Name of the subnet"
  type        = string
}

variable "subnet_address_space" {
  description = "Address space to assign to the subnet"
  type        = string
}


