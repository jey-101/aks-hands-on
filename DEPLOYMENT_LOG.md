# Deployment & Command Log

This file tracks every command executed during the setup of the Azure DevOps Portfolio, along with the rationale for each step.

---

## Hands-on 01: AKS Foundation

### Phase 1: Environment Setup & Backend Bootstrap
**Goal**: Prepare the Azure environment to host Terraform state and initialize the project.

1.  **Check Azure Identity**:
    ```powershell
    az account show
    ```
    *Rationale*: Ensure we are authenticated to the correct Azure subscription before provisioning resources.

2.  **Bootstrap Terraform State Storage**:
    ```powershell
    # PowerShell Script executed:
    $suffix = Get-Random -Minimum 10000 -Maximum 99999
    $rgName = "jk-mgmt-tfstate-rg"
    $saName = "tfstate$suffix"
    az group create --name $rgName --location eastus
    az storage account create --name $saName --resource-group $rgName --location eastus --sku Standard_LRS
    az storage container create --name tfstate --account-name $saName
    ```
    *Rationale*: Production-grade Terraform requires a remote backend to share state safely and prevent local file loss.

3.  **Initialize Terraform**:
    ```powershell
    cd 01-aks-foundation
    terraform init `
      -backend-config="storage_account_name=tfstate91966" `
      -backend-config="container_name=tfstate" `
      -backend-config="key=01-aks-foundation/terraform.tfstate" `
      -backend-config="resource_group_name=jk-mgmt-tfstate-rg"
    ```
    *Rationale*: Connect the local Terraform configuration to the remote Azure Storage backend.

### Phase 2: Infrastructure Provisioning
**Goal**: Deploy the core networking and AKS cluster.

4.  **Check Available Kubernetes Versions**:
    ```powershell
    az aks get-versions --location eastus -o table
    ```
    *Rationale*: Ensure we select a stable, non-preview version (chosen: 1.35.5).

5.  **Plan Infrastructure**:
    ```powershell
    terraform plan -out=tfplan
    ```
    *Rationale*: Preview the 10 resources to be created (RG, VNet, LAW, ACR, AKS) before committing to the apply.

6.  **Apply Infrastructure**:
    ```powershell
    terraform apply tfplan
    ```
    *Rationale*: Provision the actual resources in Azure.
    *Issues Encountered*:
    - **VM Size**: `Standard_B2s` was not available; updated to `Standard_D2s_v3`.
    - **Network Overlap**: Default service CIDR overlapped with VNet; updated to `10.1.0.0/16`.

### Phase 4: Cost Management
**Goal**: Reduce burn rate when the environment is not in use.

8.  **Stop AKS Cluster**:
    ```powershell
    az aks stop --name jk-dev-aks-eastus --resource-group jk-dev-rg-eastus
    ```
    *Rationale*: Azure allows stopping the cluster to cease billing for the underlying VM nodes while keeping the control plane and configuration intact. (Equivalent to stopping an EC2 instance in AWS).
