---
title: "0. Contexto del producto y core del negocio"
sidebar_label: "Contexto del plan"
---

*Roadmap v1.0-rag · planificación propuesta del 11/12/2026 · 0*

**Propósito:** servir como contexto recuperable para los seis integrantes y sus asistentes de IA, a fin de orientar el trabajo diario, respetar el alcance del MVP y reducir tareas operativas repetitivas.

**Fuente primaria del plan:** Roadmap de Confluence, consultado el 11 de diciembre de 2026. Las fechas se recuperaron de la representación HTML (la exportación Markdown de Confluence omitía sus elementos de calendario) y se contrastaron con los tres sprints de Jira. Se conservan las actividades, capacidad, hitos, perfiles y restricciones de la fuente. Se añaden contexto de negocio de la conversación, identificadores de consulta y recomendaciones RAG en secciones diferenciadas.

**Estado:** planificación propuesta. Al verificar Jira el 2026-12-11 los tres sprints figuraban como futuros. Este documento no acredita trabajo ejecutado. El 14/12/2026 el equipo confirmó la sustentación para el **4 de enero de 2027**, cerró **UUID v4** y **RLS habilitado**, y aprobó el asistente IA como Must. Consultar Jira para el estado operativo vigente y la sección [Arranque](/docs/arranque/) para las decisiones aprobadas.

## Producto y alcance

EduCentral es una propuesta de plataforma web SaaS B2B de gestión educativa e inteligencia operativa para instituciones educativas, con enfoque inicial en colegios. Nace como proyecto integrador de RIWI y tiene una posible etapa de comercialización posterior.

El problema central es la dispersión de datos y procesos entre papel, Excel, Google Workspace y grupos de mensajería. Esto puede producir duplicidades, errores, retrasos, cuellos de botella y dificultad para tomar decisiones. La propuesta no busca reemplazar indiscriminadamente todas las herramientas existentes ni construir un ERP completo en tres semanas.

El core del negocio es convertir registros académicos confiables en información útil para reducir trabajo manual y facilitar decisiones institucionales:

1. Registrar estudiantes, docentes, grupos, asignaciones y estructura académica.
2. Capturar y confirmar asistencia y registrar calificaciones con reglas configurables.
3. Validar datos y controlar acceso, cambios y trazabilidad.
4. Calcular resultados, generar informes y emitir boletines institucionales.
5. Visualizar pendientes y cuellos de botella para que directivos y administradores puedan actuar.

**Cliente comercial:** institución educativa. **Usuarios iniciales:** directivos, administradores y docentes; otros roles institucionales según permisos y alcance aprobado. La plataforma contempla múltiples sedes y jornadas, marca institucional y aislamiento de datos entre instituciones. Los docentes solo deben acceder a sus asignaciones autorizadas. No hay portal de estudiantes/acudientes ni integraciones externas comprometidas en la primera versión.

**Valor esperado:** ahorro de tiempo, reducción de reprocesos y costos operativos, mayor control y mejor toma de decisiones. Son hipótesis que requieren medición; no son ahorros demostrados. El modelo comercial propuesto es suscripción por estudiantes y funcionalidades, con licencia de uso. Precio, rentabilidad y condiciones comerciales pendientes de validación.

**Cinco capacidades indispensables confirmadas en discovery:** CRUD de roles, generación de informes, generación de boletines, toma de asistencia y registro de notas. El resto del núcleo obligatorio habilita y protege estas capacidades.
