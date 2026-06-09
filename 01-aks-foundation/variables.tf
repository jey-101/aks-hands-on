# 01-aks-foundation/variables.tf

variable "project" {
  type        = string
  description = "Project name"
  default     = "jk"
}

variable "environment" {
  type        = string
  description = "Environment name (dev/staging/prod)"
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, staging, or prod."
  }
}

variable "location" {
  type        = string
  description = "Azure region"
  default     = "eastus"
}

variable "kubernetes_version" {
  type        = string
  description = "Kubernetes version"
  default     = "1.35.5" # Updated to stable version requested by user
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to all resources"
  default     = {}
}
