# Hands-on 01 — AKS Foundation

## What this builds
This module provisions the core infrastructure foundation required for the entire portfolio. It includes a Resource Group, a VNet with subnets, a Log Analytics workspace for monitoring, an Azure Container Registry (ACR), and a managed AKS cluster with Workload Identity enabled.

## AWS Equivalent
- **Resource Group**: AWS Account / Resource Groups
- **VNet**: AWS VPC
- **Subnets**: AWS Subnets (Public/Private)
- **AKS**: AWS EKS (Elastic Kubernetes Service)
- **ACR**: AWS ECR (Elastic Container Registry)
- **Log Analytics**: AWS CloudWatch Logs / Insights
- **Workload Identity**: AWS IRSA (IAM Roles for Service Accounts)

## Architecture Diagram
```mermaid
graph TD
    RG[Resource Group]
    VNet[VNet 10.0.0.0/16] --> AKS_Subnet[AKS Subnet 10.0.1.0/24]
    VNet --> PE_Subnet[Private Endpoint Subnet 10.0.2.0/24]
    AKS_Subnet --> AKS[AKS Cluster]
    AKS --> LAW[Log Analytics Workspace]
    AKS --> ACR[Azure Container Registry]
```

## Prerequisites
- Azure CLI installed and authenticated (`az login`)
- Terraform >= 1.7
- An Azure Storage Account and Container for the Terraform backend

## How to deploy
1. Rename `terraform.tfvars.example` to `terraform.tfvars` and update values.
2. Initialize:
   ```bash
   terraform init \
     -backend-config="storage_account_name=<YOUR_STORAGE_ACCOUNT>" \
     -backend-config="container_name=tfstate" \
     -backend-config="key=01-aks-foundation/terraform.tfstate" \
     -backend-config="resource_group_name=<YOUR_RG>"
   ```
3. Plan: `terraform plan`
4. Apply: `terraform apply -auto-approve`

## Key Outputs
- `cluster_name`: Name of the AKS cluster
- `acr_login_server`: The login URL for ACR
- `kubelet_identity_object_id`: Used for RBAC assignments

## Cost Estimate
- AKS (1x B2s node): ~$30-40/month
- LAW + ACR: Minimal for dev usage
- Total: ~$1.50 - $2.00 per day

## How to stop/teardown
- Run `terraform destroy` to remove all resources.
- Note: AKS can be stopped via CLI to save costs without destroying:
  `az aks stop --name <cluster_name> --resource-group <rg_name>`
