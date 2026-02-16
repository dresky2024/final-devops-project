terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.0.2"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

# 1. Создаем внутреннюю сеть для общения контейнеров
resource "docker_network" "app_network" {
  name = "final_app_network"
}

# 2. Определяем образ твоего приложения
resource "docker_image" "flask_app" {
  name = "xxnb22/final-app:latest"
}

# 3. Определяем образ Redis
resource "docker_image" "redis" {
  name = "redis:alpine"
}

# 4. Запускаем контейнер с Redis
resource "docker_container" "redis" {
  name  = "redis"
  image = docker_image.redis.image_id
  networks_advanced {
    name = docker_network.app_network.name
  }
}

# 5. Запускаем твое Flask-приложение
resource "docker_container" "flask_app" {
  name  = "flask_web_app"
  image = docker_image.flask_app.image_id
  
  # Пробрасываем порт 5000 на 5000
  ports {
    internal = 5000
    external = 5000
  }

  networks_advanced {
    name = docker_network.app_network.name
  }

  # Указываем, что Flask должен запускаться ПОСЛЕ Redis
  depends_on = [docker_container.redis]
}
