# modules/aks/variables.tf

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "cluster_name" {
  type = string
}

variable "kubernetes_version" {
  type = string
}

variable "vnet_subnet_id" {
  type = string
}

variable "log_analytics_workspace_id" {
  type = string
}

variable "node_count" {
  type    = number
  default = 1
}

variable "vm_size" {
  type    = string
  default = "Standard_D2s_v3"
}

variable "service_cidr" {
  type        = string
  default     = "10.1.0.0/16"
  description = "The CIDR used for Kubernetes services"
}

variable "dns_service_ip" {
  type        = string
  default     = "10.1.0.10"
  description = "The IP address used for the Kubernetes DNS service"
}

variable "tags" {
  type = map(string)
}
