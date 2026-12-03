# Terraform
 
My Terraform projects from the CoderCo DevOps bootcamp, deploying to AWS.
 
| Project | What it does |
|---|---|
| [Assignment 2: EC2 with cloud-init](./Assignment-2) | WordPress on EC2, configured on first boot by cloud-init using a YAML part for packages and a bash part for the WordPress setup. Reuses the shared modules |
| [Assignment 1: WordPress on EC2](./Assignment-1) | WordPress on EC2 with its own VPC, security group and IAM role for SSM, set up by a bash user data script |
| [Shared modules](./modules) | Network, IAM and EC2 modules used by both assignments |
 
## Running a project
 
```bash
cd Assignment-2
cp terraform.tfvars.example terraform.tfvars   # fill in your values
terraform init
terraform apply
terraform destroy                               # when finished
```
 