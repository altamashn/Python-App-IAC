# 🚀 Azure Web App Infrastructure with Terraform & Azure DevOps CI/CD

Production-grade **Infrastructure as Code (IaC)** implementation using Terraform, fully integrated with Azure DevOps Pipelines for CI/CD automation.  
Provision a container-based Azure Web App with a scalable architecture and clean environment separation between Development and Production.

---

## ✨ Project Highlights

- ✅ Modular Terraform setup  
- 🛡️ Environment isolation (Dev & Prod)  
- 🤖 Automated deployments with Azure DevOps  
- ☁️ Secure remote state management (Azure Storage)

---

## 🧱 Azure Resources Provisioned

| Icon  | Resource                 | Purpose                                               |
|-------|--------------------------|-------------------------------------------------------|
| 📁    | Resource Group           | Logical grouping of Azure resources                   |
| 🧱    | App Service Plan         | Manages scaling, pricing & compute resources          |
| 🖥️    | Web App (Containerized)  | Hosts Python Application                  |
| 📦    | Azure Container Registry | Stores & serves container images (ACR)                |

---

## 🌐 Environment Separation

Two isolated environments:

- 🧪 **Development (Dev):** Testing & validation  
- 🚀 **Production (Prod):** Stable, live deployment  

Each environment has:

- `backend.tf` (Remote state configuration)  
- `providers.tf` (Provider definition)  
- `terraform.tfvars` (Stores variable values)  
- Modular resource calls  
---

## 📁 Project Folder Structure
```
PYTHON-APP-IAC/
├── Terraform/
│ ├── Environments/
│ │ ├── Dev/
│ │ │ ├── backend.tf
│ │ │ ├── data.tf
│ │ │ ├── main.tf
│ │ │ ├── providers.tf
│ │ │ ├── terraform.tfvars
│ │ │ └── variables.tf
│ │ └── Prod/
│ │ ├── backend.tf
│ │ ├── data.tf
│ │ ├── main.tf
│ │ ├── providers.tf
│ │ ├── terraform.tfvars
│ │ └── variables.tf
│ └── Modules/
│ ├── Compute/
│ │ ├── main.tf
│ │ └── variables.tf
│ └── ResourceGroup/
│ ├── main.tf
│ ├── output.tf
│ └── variables.tf
├── azure-pipelines.yml # Azure DevOps CI/CD pipeline
└── .gitignore # Excludes state & sensitive files
```
---

## ⚙️ Azure DevOps CI/CD Pipeline

Defined in `azure-pipelines.yml`, the pipeline automates:

1. ⚙️ Terraform Init  
2. ✅ Terraform Validate 
3. 📐 Terraform Format
4. 🚀 Terraform Plan  
5. 🗄️ Archive Files  
6. 📦 Publish build artifacts  

### Pipeline Snapshots


<img width="786" height="976" alt="terraform-build" src="https://github.com/user-attachments/assets/3101c85f-184a-457b-9f22-c8244bcf69ef" />


#### 🏗️ Terraform Build Output


<img width="1414" height="385" alt="Artifacts" src="https://github.com/user-attachments/assets/f4a6733d-c3f4-43eb-bd11-05310e4674d6" />


---

## 🔒 Security Considerations

| Icon | Feature         | Description                                      |
|------|-----------------|--------------------------------------------------|
| ☁️   | Remote State    | Stored securely in Azure Storage Account         |
| 🔒   | Secrets & Vars  | Managed via `terraform.tfvars` (use Key Vault!) |
| 🚫   | .gitignore      | Protects `.tfstate`, `.backup`, and sensitive files |
