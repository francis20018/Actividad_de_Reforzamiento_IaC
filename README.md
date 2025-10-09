
# 🌱 Ambiente DEV con Terraform + Docker

Este proyecto crea un entorno de desarrollo local con los siguientes servicios:
- 3 contenedores **Nginx** (`app1`, `app2`, `app3`) en la red `app_net`
- **Redis** y **PostgreSQL** en la red `persistence_net`
- **Grafana** en la red `monitor_net`

## 🚀 Instrucciones

1. Clonar el repositorio o descomprimir el ZIP
   ```bash
   git clone <repo-url> o unzip terraform_docker_dev_env.zip
   cd terraform_docker_dev_env
   ```

2. Inicializar Terraform
   ```bash
   terraform init
   ```

3. Crear un workspace DEV
   ```bash
   terraform workspace new dev
   ```

4. Ver el plan de ejecución
   ```bash
   terraform plan
   ```

5. Aplicar la infraestructura
   ```bash
   terraform apply -auto-approve
   ```

6. Ver los contenedores creados
   ```bash
   docker ps
   ```

7. Destruir el entorno cuando ya no lo necesites
   ```bash
   terraform destroy -auto-approve
   ```

## 🧠 Convenciones de commits
Usar **Conventional Commits**:
- `feat:` nueva funcionalidad
- `fix:` corrección de errores
- `docs:` documentación
- `refactor:` cambio en el código sin modificar funcionalidad
