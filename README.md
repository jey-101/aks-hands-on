# Azure DevOps Portfolio — AKS & Terraform

This mono-repo contains a series of hands-on exercises designed to demonstrate enterprise-grade Azure Platform Engineering and DevOps skills. It mirrors production patterns from real-world AWS-to-Azure transitions.

## Architecture Overview

The portfolio is structured as a series of incremental hands-on tasks, each building on the previous ones.

| Hands-on | Topic | Status |
|---|---|---|
| 01 | [AKS Foundation](./01-aks-foundation) | ✅ Completed |
| 02 | [Azure DevOps CI/CD](./02-azure-devops-cicd) | ⏳ Next |
| 03 | [Terraform Shared Modules](./03-terraform-core) | ⏳ Pending |
| 04 | [Microservice Deployment](./04-microservice-deploy) | ⏳ Pending |
| 05 | [Serverless ETL](./05-serverless-etl) | ⏳ Pending |
| 06 | [Enterprise CI/CD](./06-cicd-enterprise) | ⏳ Pending |
| 07 | [Observability Stack](./07-observability) | ⏳ Pending |
| 08 | [Portfolio Cleanup](./08-portfolio-cleanup) | ⏳ Pending |

## Global Standards

- **Infrastructure as Code**: Terraform >= 1.7
- **Provider**: AzureRM ~> 3.100
- **State Management**: Azure Blob Storage (Partial Config)
- **Identity**: Managed Identity & Workload Identity (No secrets)
- **Networking**: CNI-based VNet integration

## How to Run

Each hands-on directory is a root module. To run a specific hands-on:

1. Navigate to the directory: `cd 01-aks-foundation`
2. Initialize Terraform: `terraform init -backend-config=backend.conf` (or use environment variables)
3. Create a plan: `terraform plan -out=tfplan`
4. Apply: `terraform apply tfplan`

See individual directory READMEs for specific details.
