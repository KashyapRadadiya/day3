# Day 3: Infrastructure as Code (IaC) with Terraform

This project demonstrates how to provision and manage a local Docker container using **Terraform** with the Docker provider.  
It is part of my DevOps internship tasks.

---

## 📌 Project Overview
- **Task**: Provision a local Docker container using Terraform  
- **App**: Nginx (running on host port `8081`)  
- **Infrastructure as Code**: Terraform configuration manages Docker image and container lifecycle  
- **Tools Used**: Terraform, Docker  

---

## ⚙️ Terraform Configuration

### Files in this project:
- **main.tf** → Contains provider config, variables, Docker image, container resource, and outputs  
- **.gitignore** → Excludes Terraform state, plan, and local files  
- **README.md** → Documentation for this project  

### Resources Defined:
1. **Provider**: Docker provider connected to the local Docker daemon  
2. **docker_image.nginx**: Pulls the `nginx:stable-alpine` image  
3. **docker_container.nginx**: Creates and runs a container from the image with port mapping `8081:80`  
4. **Outputs**: Container ID, name, host port, and port mappings  

---

### Prerequisites
- [Docker] installed and running  
- [Terraform] installed  