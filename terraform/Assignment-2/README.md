# Terraform Assignment 2 – EC2 Deployment with Cloud-Init
 
Deploys the WordPress stack from Assignment 1, this time configured with cloud-init, and reuses the shared network, IAM and EC2 modules.
 
```mermaid
flowchart LR
    yaml["cloud-config.yaml"] --> ci
    sh["user-data.sh"] --> ci
    ci["cloudinit_config<br/>multipart → gzip → base64"] -->|user_data_base64| ec2["module.ec2"]
```
 
## cloud-init.tf
 
A `cloudinit_config` data source bundles two parts:
 
- **`templates/cloud-config.yaml`** (`text/cloud-config`): installs packages and writes the homepage HTML with `write_files`
- **`templates/user-data.sh`** (`text/x-shellscript`, rendered with `templatefile()`): services, MariaDB, WordPress install via WP-CLI, sets the homepage
cloud-init runs by **stage**, not by the order of the parts: packages and files are in place before any script runs.
 
With `gzip` on, the output is binary and has to be base64 encoded in Terraform. It goes to `user_data_base64`, because `user_data` would encode it a second time.
 
## Reusable modules
 
Both assignments call the same modules from `terraform/modules/`.
 
| Change | Why |
|---|---|
| EC2 module takes `user_data` / `user_data_base64` as inputs (default `null`) | The caller decides what runs. Assignment 1 passes bash, Assignment 2 passes cloud-init |
| DB/WordPress variables moved out of the EC2 module | They belong to whichever caller renders the template |
| Name prefix and `ami_id` as inputs | Nothing deployment specific is hard coded |
| The root wires module outputs together | Sibling modules don't call each other |
 
After the refactor, `terraform plan` on Assignment 1 still reported **No changes**.
 
## Usage
 
```bash
cp terraform.tfvars.example terraform.tfvars
terraform init && terraform apply
```
 
Check the boot via SSM with `cloud-init status --wait --long` and `/var/log/cloud-init-output.log`.
 
## Screenshots
 
![WordPress homepage](images/web-page.png)
![WordPress admin dashboard](images/wp-admin.png)
 
## What I learned
 
- `runcmd` list items are shell-quoted; use `- |` blocks for `$(...)` and variables
- Don't write to `/tmp` during cloud-init; use `/run/<dir>`
- Base64 is encoding, not encryption, and gzip output needs `user_data_base64`
- Passing user data *into* the module is what made it reusable
 