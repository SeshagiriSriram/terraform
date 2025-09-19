terraform {
required_providers {
docker = {
source = "kreuzwerker/docker"
version = "~> 3.0.1"
}
}
}

provider "docker" {
#host = "npipe:////.//pipe//docker_engine"
#host = "unix:///var/run/docker.sock"
host="tcp://wsl-ubuntu:2376"
}

resource "docker_image" "nginx" {
name = "nginx"
keep_locally = false
}

resource "docker_container" "nginx" {
image = docker_image.nginx.image_id
name = "tutorial_nginx"

ports {
internal = 80
external = 8004
}
}