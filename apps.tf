# Contenedor APP1
resource "docker_container" "app1" {
  name  = "app1"
  image = "nginx:stable-alpine3.17"

  networks_advanced {
    name = docker_network.app_net.name
  }

  ports {
    internal = 80
    external = 3001
  }

  volumes {
    host_path      = abspath("${path.module}/nginx/app1")
    container_path = "/usr/share/nginx/html"
  }
}

# Contenedor APP2
resource "docker_container" "app2" {
  name  = "app2"
  image = "nginx:stable-alpine3.17"

  networks_advanced {
    name = docker_network.app_net.name
  }

  ports {
    internal = 80
    external = 3002
  }

  volumes {
    host_path      = abspath("${path.module}/nginx/app2")
    container_path = "/usr/share/nginx/html"
  }
}

# Contenedor APP3
resource "docker_container" "app3" {
  name  = "app3"
  image = "nginx:stable-alpine3.17"

  networks_advanced {
    name = docker_network.app_net.name
  }

  ports {
    internal = 80
    external = 3003
  }

  volumes {
    host_path      = abspath("${path.module}/nginx/app3")
    container_path = "/usr/share/nginx/html"
  }
}