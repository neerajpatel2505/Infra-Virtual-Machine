# Azure Linux VM - Step-by-step

This Terraform configuration creates an Azure resource group, virtual network,
subnet, and Ubuntu Linux VM. The VM is configured for password-based SSH,
installs Nginx on first boot, and allows HTTP traffic on port 80.

## Prerequisites

- Windows with Terraform installed and available in PowerShell.
- Azure CLI installed and an Azure subscription with permission to create
  resources.
- The Azure Storage backend configured in
  `envirnment/dev/providers.tf` must already exist: resource group
  `rg-terraform-state`, storage account `statefilest`, and container `tfstate`.
- Enough regional vCPU quota and an available VM SKU in the configured region.

The current VM size is `Standard_D2s_v4` in East US (2 vCPUs). VM SKU capacity
can change by region and subscription.

## 1. Sign in to Azure

Open PowerShell in the `infra_vm` folder and sign in:

```powershell
az login
az account show
```

If you have multiple subscriptions, select the one to deploy into:

```powershell
az account set --subscription "<subscription-id-or-name>"
```

## 2. Set the VM password without putting it in code

Terraform reads the sensitive `linux_vm_admin_password` variable from the
`TF_VAR_linux_vm_admin_password` environment variable. Do not add the password
to `terraform.tfvars` or commit it in a source file.

To set it persistently for your Windows user:

1. Open Start and search for **Edit environment variables for your account**.
2. Under **User variables**, select **New**.
3. Set **Variable name** to `TF_VAR_linux_vm_admin_password`.
4. Set **Variable value** to the VM password you want to use.
5. Save the changes, then close and reopen PowerShell or the VS Code terminal.

The value is stored in your Windows user environment. Processes running as
your user can read it. For a one-terminal session instead, set it in that
PowerShell session before running Terraform:

```powershell
$env:TF_VAR_linux_vm_admin_password = "<your-vm-password>"
```

To restrict SSH access to your current public IP, set this optional variable
before applying (replace the example with your public IP in CIDR notation):

```powershell
$env:TF_VAR_ssh_source_address_prefix = "<your-public-ip>/32"
```

If this variable is not set, the current configuration allows SSH from any
source IP. HTTP on port 80 is open to all sources.

## 3. Initialize and validate Terraform

From the `infra_vm` folder:

```powershell
Set-Location .\envirnment\dev
terraform init
terraform fmt -check
terraform validate
```

`terraform init` connects to the configured Azure Storage backend. If it fails,
verify that the backend resources listed under Prerequisites exist and that
your Azure identity can access them.

## 4. Review and deploy

Review the planned changes, then create the resources:

```powershell
terraform plan
terraform apply
```

Confirm the plan when Terraform asks. The VM password should not be prompted
for if `TF_VAR_linux_vm_admin_password` is set in the current environment.
Wait for `terraform apply` to complete successfully; cloud-init installs and
starts Nginx during the VM's first boot.

## 5. Get the public IP and test Nginx

Display the VM public IP:

```powershell
terraform output linux_vm_public_ips
```

Open `http://<public-ip>` in a browser. The default Nginx page should appear
after the VM finishes booting and cloud-init completes.

## 6. Connect over SSH

From PowerShell, connect using the public IP shown above:

```powershell
ssh azureuser@<public-ip>
```

Enter the VM password when the SSH client prompts. Password-based SSH is enabled
for the `azureuser` account. The NSG allows inbound TCP port 22; restrict its
source address as described above rather than leaving it open to the internet.

## 7. Remove the resources when finished

From `envirnment/dev`, remove resources managed by this Terraform configuration:

```powershell
terraform destroy
```

Review the plan before confirming. This deletes the VM and the other managed
infrastructure.

## Password and state security

Terraform's `sensitive` flag hides the password from normal CLI display, but
the VM password can still be present in Terraform state. Keep the Azure Storage
backend and its access controls secure; do not share or commit state files.

