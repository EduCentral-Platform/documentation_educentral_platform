---
title: "11. Git, DevOps y operación"
sidebar_label: "Git y DevOps"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 11*

| Término | Definición y aplicación en EduCentral |
|---|---|
| **Git** | Sistema de control de versiones distribuido que registra cambios y permite colaborar. |
| **GitHub** | Plataforma que aloja repositorios Git, PR y automatizaciones. Jira seguirá gestionando tareas. |
| **Repositorio Git** | Proyecto versionado de código, documentación y configuración. |
| **Branch (rama)** | Línea de cambios independiente. Usar rama por historia o tarea según convención aprobada. |
| **Main** | Rama principal estable, protegida mediante revisión y verificaciones cuando sea posible. |
| **Commit** | Registro de cambios con autor, mensaje e identificador; debe ser explicable y trazable a la tarea. |
| **SHA** | Identificador de un objeto/commit Git; permite saber qué versión fue desplegada. |
| **Pull Request (PR)** | Solicitud para revisar e integrar cambios. Enlazar EDU-XX y evidencia de pruebas. |
| **Code review** | Revisión de implementación, seguridad, claridad y cumplimiento de criterios por otro integrante. |
| **Merge** | Integrar cambios de una rama en otra. Resolver conflictos y revisar pruebas antes. |
| **Merge conflict** | Conflicto entre cambios que Git no puede combinar automáticamente. Resolver y volver a probar. |
| **GitHub Flow** | Flujo propuesto: rama desde main, cambios pequeños, PR, revisión, CI y merge. |
| **Convención de commits** | Regla para mensajes consistentes; ej. `feat(attendance): confirm session (EDU-24)` como propuesta a validar. |
| **README** | Guía de ejecución, requisitos, variables, arquitectura básica, pruebas y flujo de trabajo. |
| **DevOps** | Prácticas que conectan desarrollo y operación para entregar software reproducible y confiable. |
| **CI (Continuous Integration)** | Integración frecuente con verificaciones automáticas, como lint y pruebas en cada PR. |
| **CD (Continuous Delivery/Deployment)** | Mantener software listo para entregar o automatizar su despliegue. No significa publicar cualquier cambio sin control. |
| **Pipeline** | Secuencia automatizada de construcción, verificación y entrega. |
| **GitHub Actions** | Automatización propuesta para CI/CD mediante workflows versionados. |
| **Docker** | Herramienta para empaquetar y ejecutar aplicaciones en contenedores. |
| **Imagen / contenedor** | Imagen: plantilla versionada de ejecución; contenedor: instancia ejecutándose a partir de ella. |
| **Dockerfile** | Instrucciones para construir una imagen. |
| **Build multi-stage** | Construcción en varias etapas; compilar frontend y preparar imagen final con solo lo necesario. |
| **Docker Compose** | Define y levanta servicios locales relacionados, como API y PostgreSQL. |
| **Variable de entorno / `.env.example`** | Configuración externa al código; el ejemplo enumera variables sin valores secretos. |
| **Ambiente (environment)** | Entorno de ejecución: local, pruebas, demo/producción. Separar datos y credenciales. |
| **Cloud / nube** | Infraestructura y servicios remotos para ejecutar la aplicación. |
| **PaaS (Platform as a Service)** | Plataforma que facilita desplegar y operar software. Proveedor final y presupuesto pendientes. |
| **PostgreSQL gestionado** | Servicio de DB operado parcialmente por proveedor; verificar persistencia, red, respaldo y cuotas. |
| **Despliegue (deployment)** | Publicar una versión del producto en un entorno. RIWI exige cloud con URL pública funcional, sin túneles a local. |
| **Release** | Versión identificada y validada para entrega. Incluye código y evidencia de aceptación. |
| **Tag** | Referencia Git a una versión, útil para identificar la release sustentada. |
| **Freeze (congelación)** | Corte de cambios para asegurar versión estable. Último commit al menos dos horas antes del inicio oficial de sustentaciones según el plan RIWI. |
| **Rollback de despliegue** | Volver a una versión estable; evaluar compatibilidad de migraciones y evitar pérdida de datos. |
| **Healthcheck** | Comprobación básica de disponibilidad (`/health`), sin revelar información sensible. |
| **Observabilidad** | Capacidad de investigar el estado y fallos del sistema mediante logs y métricas, entre otras señales. |
| **Log estructurado** | Evento con campos consistentes (nivel, fecha, request_id y resultado), útil para correlación. |
| **Backup / restore** | Copia de seguridad y restauración comprobada. Un respaldo sin prueba de recuperación no garantiza continuidad. |
| **RPO (Recovery Point Objective)** | Pérdida máxima de datos tolerada en tiempo; objetivo comercial pendiente. |
| **RTO (Recovery Time Objective)** | Tiempo máximo objetivo de recuperación del servicio; no se ha acordado para operación comercial. |
| **Filesystem efímero** | Almacenamiento que puede perderse al reiniciar/desplegar. No usarlo para boletines oficiales persistentes. |
| **Almacenamiento de objetos** | Servicio para guardar archivos con acceso controlado; opción futura o de despliegue según necesidad. |
| **Runbook** | Guía de operación: diagnóstico, despliegue, migraciones, restauración y escalamiento. |
| **Incidente** | Interrupción o degradación operativa que requiere atención y registro; distinto de riesgo incierto. |
