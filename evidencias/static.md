# Evidencia de Despliegue: Azure Static Web Apps

**Estudiante:** Camila Leon Zapata
**Proyecto:** Despliegue en Azure con Terraform y GitHub Actions

## 1. Pipeline de GitHub Actions (webstatic.yml)
*[[ INSERTA AQUÍ LA CAPTURA DE PANTALLA DEL ACTION EN GITHUB (EL FLUJO EN VERDE) ]]*

**Explicación:**
En la imagen superior se observa la ejecución exitosa del pipeline de integración y despliegue continuo (CI/CD) configurado mediante GitHub Actions. Este flujo de trabajo utiliza la acción oficial `Azure/static-web-apps-deploy@v1`. El proceso toma el código fuente alojado en el repositorio (rama `main`), lo empaqueta y lo sube automáticamente a Azure Static Web Apps usando el token de seguridad inyectado mediante los secretos del repositorio, logrando así un despliegue sin intervención manual.

## 2. Recurso en el Portal de Azure
*[[ INSERTA AQUÍ LA CAPTURA DE PANTALLA DEL RECURSO "stapp-tarea3-node" EN EL PORTAL DE AZURE ]]*

**Explicación:**
Esta imagen muestra el recurso de Azure Static Web App instanciado en el portal de Azure. La infraestructura subyacente fue provisionada previamente mediante Terraform utilizando el archivo `static.tf` con un tier de precios `Free`. Se puede visualizar la URL asignada automáticamente por Azure y el estado del recurso, demostrando que la infraestructura fue creada exitosamente a través de la metodología de Infraestructura como Código (IaC).

## 3. Aplicación Desplegada y Funcionando
*[[ INSERTA AQUÍ LA CAPTURA DE PANTALLA DE LA PÁGINA WEB ABIERTA EN EL NAVEGADOR MOSTRANDO EL MENSAJE "¡Hola! Despliegue exitoso..."]]*

**Explicación:**
En la última imagen se evidencia la aplicación web en funcionamiento, respondiendo desde la URL pública generada por Azure Static Web Apps. Esto valida que el código fuente desarrollado localmente completó todo el ciclo de vida: fue estructurado por Terraform, procesado por GitHub Actions y finalmente servido por la infraestructura de nube de Microsoft Azure.
