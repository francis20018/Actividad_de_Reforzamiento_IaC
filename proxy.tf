# proxy.tf
resource "docker_container" "proxy" {
  name  = "proxy"
  image = "nginx:stable-alpine3.17"

  # Monta el archivo de configuración nginx.conf
 volumes {
  host_path      = "/home/jheyson/Descargas/terraform_docker_dev_env/nginx/nginx.conf"
  container_path = "/etc/nginx/nginx.conf"
}
  ports {
    internal = 80
    external = 8080
  }

  networks_advanced {
    name = docker_network.app_net.name
  }

  depends_on = [
    docker_container.app1,
    docker_container.app2,
    docker_container.app3
  ]
}