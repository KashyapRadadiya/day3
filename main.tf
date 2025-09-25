# Terraform configuration to provision a Docker container with a clean structure.

terraform {
  required_version = ">= 1.0.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = ">= 2.16.0"
    }
  }
}

####################################
# Provider Configuration
####################################
provider "docker" {
  # For Linux/macOS (default):
  # host = "unix:///var/run/docker.sock"

  # For Windows (Docker Desktop):
  host = "npipe:////./pipe/docker_engine"
}

####################################
# Variables
####################################
variable "container_name" {
  description = "Name of the Docker container"
  type        = string
  default     = "terraform-nginx"
}

variable "container_port" {
  description = "Container's internal port to expose"
  type        = number
  default     = 80
}

variable "host_port" {
  description = "Port on the host machine to bind to"
  type        = number
  default     = 8081
}

variable "image_name" {
  description = "Docker image to use"
  type        = string
  default     = "nginx:stable-alpine"
}

####################################
# Resources
####################################
# Pull nginx image
resource "docker_image" "nginx" {
  name         = var.image_name
  keep_locally = false
}

# Run a container from the pulled image
resource "docker_container" "nginx" {
  name  = var.container_name
  image = docker_image.nginx.name

  ports {
    internal = var.container_port
    external = var.host_port
  }

  env = [
    "ENV=development"
  ]

  restart = "unless-stopped"
}

####################################
# Outputs
####################################
output "container_id" {
  description = "ID of the created container"
  value       = docker_container.nginx.id
}

output "container_name" {
  description = "Name of the container"
  value       = docker_container.nginx.name
}

output "host_port" {
  description = "Host port bound to the container"
  value       = var.host_port
}

output "container_ports" {
  description = "Port mapping(s) from the container"
  value       = docker_container.nginx.ports
}