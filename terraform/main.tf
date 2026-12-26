terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  # Windows with Docker Desktop
  host = "npipe:////./pipe/docker_engine"
}

resource "docker_image" "app" {
  name = "devops-git-app:1.0"
  build {
    context = "${path.module}/../app"
  }
}

resource "docker_container" "app" {
  name  = "devops-git-app"
  image = docker_image.app.image_id

  ports {
    internal = 80
    external = 8080
  }
}
