# Evidencia de Despliegue: Azure App Service (Web App for Containers)

**Estudiante:** Camila Leon Zapata
**Proyecto:** Despliegue en Azure con Terraform y GitHub Actions

## 1. Pipeline de GitHub Actions (appservice.yml)
*[[ INSERTA AQUÍ LA CAPTURA DE PANTALLA DEL ACTION EN GITHUB (EL FLUJO EN VERDE) ]]*

**Explicación:**
La imagen evidencia la ejecución exitosa del workflow de GitHub Actions dedicado a la Azure Web App for Containers. Este pipeline realiza dos tareas fundamentales: primero, hace build de la imagen Docker de la aplicación basándose en el `Dockerfile` y la publica en Docker Hub utilizando las credenciales almacenadas en los secretos del repositorio. Segundo, utiliza la acción `azure/webapps-deploy@v2` para iniciar sesión en Azure e instruir al App Service a que extraiga (pull) la nueva versión de la imagen del contenedor recién creada, garantizando la actualización automática de la aplicación.

## 2. Recurso en el Portal de Azure
*[[ INSERTA AQUÍ LA CAPTURA DE PANTALLA DEL RECURSO "app-tarea3-node" EN EL PORTAL DE AZURE ]]*

**Explicación:**
Aquí se observa el panel de control del recurso Azure App Service alojado dentro de nuestro plan Linux (`plan-tarea3-node`), el cual fue provisionado mediante el script `appservice.tf` de Terraform. Se puede notar la integración de la Web App con el esquema de contenedores, la URL pública final de la aplicación, y las configuraciones de entorno (`WEBSITES_PORT=8080`) que se inyectaron automáticamente mediante Terraform para asegurar la correcta comunicación entre el contenedor expuesto y Azure.

## 3. Aplicación Desplegada y Funcionando en Contenedor
*[[ INSERTA AQUÍ LA CAPTURA DE PANTALLA DE LA PÁGINA WEB ABIERTA EN EL NAVEGADOR MOSTRANDO LA URL DEL APP SERVICE ]]*

**Explicación:**
Esta imagen muestra el resultado final: la aplicación web Node.js respondiendo peticiones HTTP de forma pública en la red a través del App Service. El mensaje en pantalla confirma que el contenedor de Docker está corriendo correctamente bajo el sistema Linux aprovisionado. Todo el ciclo de aprovisionamiento de infraestructura (Terraform), contenerización (Docker) y despliegue automatizado (CI/CD GitHub Actions) se ha integrado de forma correcta y resiliente.
