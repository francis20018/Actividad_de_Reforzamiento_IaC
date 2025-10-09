
# Grafana
resource "docker_container" "grafana" {
  name  = "grafana"
  image = "grafana/grafana:10.0.0"
  networks_advanced {
    name = docker_network.monitor_net.name
  }
  ports {
    internal = 3000
    external = 3000
  }
}
