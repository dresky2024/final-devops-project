# 🚀 The DevOps Loop Project (Flask + Redis + Terraform)

Это мой первый полноценный DevOps-проект, в котором реализован полный цикл автоматизации (CI/CD) и управления инфраструктурой как кодом (IaC).

## 🛠 Технологический стек
*   **App:** Python (Flask) + Redis
*   **Containerization:** Docker
*   **CI/CD:** GitHub Actions (автоматическая сборка и деплой в Docker Hub)
*   **Infrastructure as Code:** Terraform
*   **OS:** Ubuntu (WSL2)

## 🏗 Архитектура проекта
Проект состоит из двух микросервисов:
1.  **Web-app:** Flask-приложение, которое считает количество посещений.
2.  **Database:** Redis для хранения счетчика просмотров.

Все ресурсы связаны через внутреннюю сеть Docker и управляются с помощью Terraform.

## 🚀 Как запустить проект локально

### 1. Предварительные требования
Убедитесь, что у вас установлены:
*   Docker & Docker Compose
*   Terraform v1.5+

### 2. Клонирование и запуск
```bash
# Клонируйте репозиторий
git clone https://github.com
cd final-devops-project

# Инициализация Terraform
terraform init

# Развертывание инфраструктуры
terraform apply -auto-approve
