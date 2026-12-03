# DevOps Learning
 
My portfolio from the CoderCo DevOps bootcamp: notes, labs and projects as I work through each module.
 
## About me
 
- 🏥 I'm an Applications Support Engineer in the NHS, keeping clinical systems and EPR infrastructure running. When those systems go down, patient care feels it, so I take that seriously.
- 🏆 I started out as an apprentice on a council's SAP team and was named Digital and IT Apprentice of the Year 2023.
- 🐧 Linux home labs, self hosting apps and automating anything that doesn't need a human is what pulled me towards DevOps. I want to build and automate the infrastructure, not just support it.

## Tech stack

![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Bash](https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-232F3E?style=for-the-badge&logo=amazonwebservices&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)
![NGINX](https://img.shields.io/badge/NGINX-009639?style=for-the-badge&logo=nginx&logoColor=white)
![Redis](https://img.shields.io/badge/Redis-DC382D?style=for-the-badge&logo=redis&logoColor=white)
![Cloudflare](https://img.shields.io/badge/Cloudflare-F38020?style=for-the-badge&logo=cloudflare&logoColor=white)
![Power Automate](https://img.shields.io/badge/Power_Automate-0066FF?style=for-the-badge&logo=powerautomate&logoColor=white)
![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=for-the-badge&logo=powershell&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
 
## Repo structure
 
Most recent first.
 
| Folder | What's in it |
|---|---|
| [cicd](./cicd) | GitHub Actions work (in progress) |
| [terraform](./terraform) | WordPress on EC2 built with Terraform, cloud-init and shared modules |
| [aws](./aws) | Custom VPC build and a highly available ALB + Auto Scaling setup |
| [docker](./docker/Challenge/) | Flask + Redis visit counter, three replicas behind NGINX |
| [networking](./networking) | Networking notes and my domain + EC2 + DNS project |
| [bash-scripting](./bash-scripting) | Bash scripts with notes and example output |
| [linux](./linux) | Linux notes and my OverTheWire Bandit write-ups |
 
## Progress
 
| Phase 1 | Status | | Phase 2 | Status |
|---|---|---|---|---|
| Linux | ✅ (SadServers ongoing) | | Docker | ✅ |
| Bash | ✅ | | AWS | ✅ |
| Git | ✅ | | Terraform | ✅ |
| Networking | ✅ | | CI/CD | 🟡 In progress |
| | | | Kubernetes | ⚪ Not started |
 
## Highlights
 
**[Terraform](./terraform)**: WordPress on EC2, built and torn down with Terraform.
- Server configures itself on first boot with cloud-init, using a YAML part for packages and a bash part for WordPress
- Network, IAM and EC2 code moved into shared modules used by both assignments, with Assignment 1 still showing "No changes" after the refactor
 
**[AWS](./aws)**: A custom VPC from scratch, then a highly available web app across two AZs on my own domain.
- ALB with HTTPS on aws.hamzahrashid.co.uk, private EC2s reached through SSM with no SSH
- Auto Scaling with self healing and instance refresh tested
- Each instance shows its own Arabic word and AZ colour, picked by an IMDSv2 user data script
 
**[Docker](./docker/Challenge/)**: A Flask app counting visits in Redis, scaled to three replicas behind NGINX.
- Health checks so services only start once their dependencies are ready
 
**[Domain + EC2 + DNS](./networking)**: NGINX on EC2, served on my own domain through Cloudflare.
- Fixed a Cloudflare 521 error and learnt how the SSL/TLS modes reach the origin
 
**[Bash scripting](./bash-scripting)**: Scripts built to match exact example outputs.
- Error handling with exit codes, set -u and bash -x debugging
 
**[OverTheWire Bandit](./linux/bandit)**: Levels 0 → 20, each with the command, an explanation and what I learnt, mistakes included.
 