terraform {
  required_version = "~> 1.10.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.6.2"
    }
  }
}

provider "docker" {}

variable "image_id" {
  description = "ID of the application image already built on this Docker daemon."
  type        = string
}

resource "docker_container" "web" {
  name  = "ci-cd-pipeline-web"
  image = var.image_id

  ports {
    internal = 80
    external = 8080
    ip       = "127.0.0.1"
  }
}

output "app_url" {
  value = "http://127.0.0.1:${docker_container.web.ports[0].external}/"
}
