terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.0.2"
    }
  }
}

provider "docker" {}

# Red para apps
resource "docker_network" "app_net" {
  name            = "app_net"
  check_duplicate = false
}

# Red de persistencia
resource "docker_network" "persistence_net" {
  name            = "persistence_net"
  check_duplicate = false
}

# Red de monitoreo
resource "docker_network" "monitor_net" {
  name            = "monitor_net"
  check_duplicate = false
}
