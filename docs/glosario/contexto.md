---
title: "1. Contexto y core del negocio"
sidebar_label: "Contexto del negocio"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 1*

La planificación del 11 de diciembre concreta seis perfiles y el seguimiento en Jira. Consulta el [calendario propuesto](/docs/plan/capacidad/) y el [índice de actividades](/docs/plan/actividades/) para relacionar estas propuestas con los sprints.

## 1.1 Problema y oportunidad

EduCentral busca atender instituciones educativas que gestionan asistencia, notas, informes y otros registros mediante papel, Excel, Google Workspace y grupos de mensajería. La dispersión de información puede provocar transcripciones, duplicidades, errores, retrasos y dificultades para determinar qué actividades están pendientes y quién debe atenderlas. El discovery indica instituciones con más de 200 estudiantes por jornada; no constituye una estadística de mercado ni una validación del ahorro.

El cliente inicial es simulado, dentro de un proyecto integrador de tres semanas. El mercado comercial propuesto son colegios colombianos, públicos o privados, con prioridad de validación en privados; el segmento definitivo no está confirmado. No hay institución piloto confirmada. SIAN365 sirve como referente de experiencia de usuario, no como integración ni como producto que debamos copiar.

## 1.2 Core business (núcleo del negocio)

**Vender capacidad operativa y visibilidad institucional mediante un servicio de software que centraliza registros académicos, automatiza procesos y convierte datos confiables en decisiones accionables.** No vendemos datos de estudiantes, ni únicamente un conjunto de CRUD, ni prometemos reemplazar todos los sistemas existentes.

| Dimensión | Definición para EduCentral |
|---|---|
| Comprador | Rectoría, dirección o administración institucional autorizada. |
| Usuarios operativos | Docentes, directivos y administrativos; otros roles con permisos específicos. |
| Beneficiarios | Comunidad educativa, inicialmente de forma indirecta; acudientes mediante boletines y portal futuro. |
| Propuesta de valor | Menos tareas repetitivas, errores y registros dispersos; más trazabilidad y control de pendientes. |
| Diferenciador | Detectar cuellos de botella a partir de sesiones y calificaciones esperadas, no solo contar registros. |
| Ingresos | Suscripción B2B por institución, estudiantes activos y módulos; implementación y servicios adicionales como hipótesis. |
| Costos del proveedor | Infraestructura, desarrollo, soporte, seguridad, ventas, respaldo y proveedores externos. |
| Validación | Comparar un proceso manual de referencia con el flujo digital en datos sintéticos; validar después con un piloto autorizado. |

## 1.3 Core funcional: cómo se genera valor

```mermaid
flowchart TD
    A[Configurar institución y permisos] --> B[Registrar estudiantes y asignar docentes]
    B --> C[Definir sesiones y esquema de calificaciones]
    C --> D[Registrar asistencia y notas]
    D --> E[Validar y persistir registros]
    E --> F[Calcular indicadores y detectar pendientes]
    F --> G[Directivos gestionan pendientes]
    G --> H[Cerrar periodo autorizado]
    H --> I[Generar informe y boletín versionado]
```

La auditoría, autorización y seguridad atraviesan todo el flujo. Los informes operativos pueden consultarse antes del cierre; la emisión oficial del boletín exige un periodo cerrado. La gestión de pendientes la realizan usuarios autorizados; el sistema no sanciona automáticamente.

## 1.4 Alcance del MVP y límites

| Clasificación | Incluye |
|---|---|
| Must — obligatorio | Autenticación, CRUD de roles y usuarios, configuración institucional, sedes y jornadas, estudiantes y matrículas, estructura académica, asignaciones, sesiones, asistencia y confirmación, notas y ponderaciones, cierre/reapertura, dashboard, informes CSV, boletines PDF individuales, **asistente IA (EDU-35 / HU-020)**, seguridad, auditoría, pruebas y despliegue. |
| Should — opcional | Importación CSV de estudiantes, horarios/calendario simple y boletines en lote. |
| Won't — posterior | Convivencia y orientación confidencial, certificados verificables, migración histórica y almacén analítico, portal de acudientes, integraciones externas y suscripciones SaaS automatizadas. |

No se desarrollan en el MVP aplicaciones móviles nativas, trabajo offline, QR/biometría, LMS de tareas y entregas, ni facturación real. El sistema podrá convivir con herramientas actuales sin conectarlas directamente. **La IA dentro del producto es obligatoria** por decisión del cuestionario del 14/12/2026; EDU-35 / HU-020 pasa a **Must** y el proveedor aprobado es **OpenRouter**. Ver [Estándares y acuerdos de trabajo](/docs/arranque/estandares/).

## 1.5 Calendario de referencia

| Sprint | Ventana acordada en la planificación | Días de trabajo | Horas-equipo brutas / efectivas | SP obligatorios |
|---|---|---:|---:|---:|
| S1 | 11–17 diciembre de 2026 | 5 | 180 / 150 | 23 |
| S2 | 18–24 diciembre de 2026 (sin 24) | 4 | 144 / 120 | 97 |
| S3 | 25–31 diciembre de 2026 (sin 25 ni 31) | 3 | 108 / 90 | 8 |
| Total | 12 jornadas efectivas | 12 | 432 / 360 | 128 |

Seis integrantes, 08:00–14:00 (America/Bogota), seis horas brutas diarias por persona; cinco horas de foco estimadas. No se trabaja fines de semana ni el 25 de diciembre; por decisión del 14/12/2026 tampoco se trabaja el 24 ni el 31 de diciembre. La sustentación quedó confirmada para el 4 de enero de 2027 (hora exacta por confirmar con RIWI). S2 concentra el 75,8 % de los SP obligatorios (97 de 128, incluida la IA como Must); la viabilidad se protege recortando Should si hay sobrecarga, pues los SP no son horas ni garantizan velocidad.

