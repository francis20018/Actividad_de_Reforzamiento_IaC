
# Contenedores Nginx (app1, app2, app3)
resource "docker_container" "app1" {
  name  = "app1"
  image = "nginx:stable-alpine3.17"
  networks_advanced {
    name = docker_network.app_net.name
  }
  ports {
    internal = 80
    external = 8081
  }
}

resource "docker_container" "app2" {
  name  = "app2"
  image = "nginx:stable-alpine3.17"
  networks_advanced {
    name = docker_network.app_net.name
  }
  ports {
    internal = 80
    external = 8082
  }
}

resource "docker_container" "app3" {
  name  = "app3"
  image = "nginx:stable-alpine3.17"
  networks_advanced {
    name = docker_network.app_net.name
  }
  ports {
    internal = 80
    external = 8083
  }
}
