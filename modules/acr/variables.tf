# modules/acr/variables.tf

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "registry_name" {
  type = string
}

variable "sku" {
  type    = string
  default = "Standard"
}

variable "tags" {
  type = map(string)
}
