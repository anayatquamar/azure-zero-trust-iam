# Azure Zero Trust IAM — Enterprise Identity & Access Governance

<p align="center">
  <img src="https://img.shields.io/badge/Microsoft%20Entra%20ID-Zero%20Trust-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Terraform-IAM%20Automation-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Security-PIM%20%26%20Conditional%20Access-EF4444?style=for-the-badge" />
</p>

Enterprise **Zero Trust Identity & Access Management (IAM)** architecture using Microsoft Entra ID, Managed Identities, Just-In-Time (JIT) Privileged Identity Management (PIM), Conditional Access, Workload Identity Federation (OIDC), and Azure Key Vault RBAC.

## Architecture Flow

```mermaid
flowchart LR
    User["User / CI-CD Pipeline"] --> CA["Conditional Access / OIDC Federation"]
    CA --> Entra["Microsoft Entra ID"]
    Entra --> PIM["PIM Just-In-Time Elevation"]
    PIM --> RBAC["Least-Privilege Azure RBAC"]
    RBAC --> MI["User-Assigned Managed Identity"]
    MI --> KV["Azure Key Vault (RBAC)"]
```

## Repository Structure

```text
azure-zero-trust-iam/
├── main.tf
├── variables.tf
├── terraform.tfvars.example
├── .gitignore
├── policies/conditional-access-baseline.json
├── scripts/access-review-audit.ps1
└── README.md
```

## Quick Start

```bash
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -out=tfplan
```
