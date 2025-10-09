
# Redis
resource "docker_container" "redis" {
  name  = "redis"
  image = "redis:7.2-alpine"
  networks_advanced {
    name = docker_network.persistence_net.name
  }
  ports {
    internal = 6379
    external = 6379
  }
}

# PostgreSQL
resource "docker_container" "postgres" {
  name  = "postgres"
  image = "postgres:16-alpine"
  env = ["POSTGRES_PASSWORD=postgres"]
  networks_advanced {
    name = docker_network.persistence_net.name
  }
  ports {
    internal = 5432
    external = 5432
  }
}
