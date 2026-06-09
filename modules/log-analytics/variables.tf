# modules/log-analytics/variables.tf

variable "resource_group_name" {
  type        = string
}

variable "location" {
  type        = string
}

variable "workspace_name" {
  type        = string
}

variable "retention_days" {
  type        = number
  default     = 30
}

variable "tags" {
  type        = map(string)
}
