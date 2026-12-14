---
title: "14. Scrum, capacidad y cronograma"
sidebar_label: "Organización inicial"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 14*

La planificación del 11 de diciembre concreta seis perfiles y el seguimiento en Jira. Consulta el [calendario propuesto](/docs/plan/capacidad/) y el [índice de actividades](/docs/plan/actividades/) para relacionar estas propuestas con los sprints.

## 14.1 Organización del equipo

RIWI exige entre 5 y 6 integrantes, con restricciones de conformación. Propuesta para 5; nombres y disponibilidad por confirmar.

| Perfil | Responsabilidad primaria | Responsabilidad compartida |
|---|---|---|
| 1 — PO / desarrollador full-stack | Backlog, requisitos, informes y validación | Implementación, documentación y pitch |
| 2 — SM / desarrollador | Facilitación, bloqueos, CI/CD y despliegue | Backend, integración, evidencia Scrum |
| 3 — Backend | Identidad, permisos, configuración y datos | Pruebas y revisión cruzada |
| 4 — Frontend | UX, administración, identidad y estudiantes | Integración y accesibilidad |
| 5 — Full-stack académico | Asistencia, calificaciones, boletines y dashboard con apoyo del resto | Pruebas y demo |
| 6 — Si disponible | Refuerzo QA/UX/analítica y módulos académicos | Desarrollo, pruebas y documentación |

No asignar todo el núcleo académico a una sola persona: durante S2 distribuirlo en equipos por flujo vertical. Todos deben contribuir a Git, comprender la solución y poder defenderla. El PO prioriza y valida criterios; SM facilita y gestiona impedimentos; PM (si el equipo lo usa) coordina alcance, riesgos y comunicación sin sustituir responsabilidades Scrum. El cliente propuso aprobación por PM y SM: para el proyecto, revisión técnica compartida y aceptación de producto por PO con PM/SM como apoyo; jurado determina evaluación oficial. Validar este acuerdo en S1.

## 14.2 Capacidad y estrategia de reducción de alcance

El documento no fija horas diarias ni días exactos de trabajo. Ejemplo de planificación, no compromiso: 5 personas × 5 días × 5 h/día = 125 h brutas en semana de desarrollo. Reservar 25% para integración, revisiones, pruebas, reuniones y bloqueos: ~94 h de construcción. Con 6 personas serían 150 h brutas y ~112 h de construcción. Ajustar según horario real y experiencia. No convertir SP en horas mediante una tasa arbitraria; no existe velocidad histórica del equipo confirmada.

El backlog Must inicial es ambicioso para una semana. En S1 hacer estimación técnica por historia, descomponer y comprobar capacidad. Reutilizar un CRUD genérico seguro, una plantilla única de PDF, una escala simple configurable, dashboard con tres métricas centrales y sesiones explícitas en vez de generador de horarios. No recortar aislamiento, cierre de notas, calidad o pruebas para incluir extras. Si sigue sin caber, negociar con PO simplificar edición/configuración de roles (mantener CRUD básico de roles), catálogos y branding, limitar reportes a una vista y CSV, y posponer revisiones avanzadas de boletines solo si se conserva trazabilidad y protección del histórico. Si se confirma IA obligatoria en producto, implementar FAQ con LLM acotado y reducir Should. Cualquier cambio a Must requiere decisión registrada y revisión de requisitos de RIWI.

## 14.3 Cronograma por semanas (alineado con p. 16)

| Semana / objetivo | Actividades | Salida verificable |
|---|---|---|
| S1 — Planeación y diseño | Día 1: equipo, problema y restricciones. Día 2: roles, reglas y MVP. Día 3: mockups, ER y arquitectura. Día 4: contratos, backlog, estimación y riesgos. Día 5: Sprint Planning, revisión y aprobación; esqueleto si está autorizado. | Alcance validado, mockups, modelo lógico, backlog ordenado, tablero y ADR; no afirmar código funcional si no existe |
| S2 — Desarrollo e integración | Día 1: identidad, DB y despliegue inicial. Día 2: administración, catálogos, roles y asignaciones. Día 3: asistencia y notas. Día 4: cierre, dashboard, informes y boletines. Día 5: integración E2E, pruebas, corrección y demo interna. Trabajo paralelo por flujo, integración diaria. | Incremento cloud funcional, pruebas Must, evidencia, defectos y revisión |
| S3 — Cierre y sustentación | Completar evidencias y PDF bilingües, revisar bugs sin ampliar alcance, medir tiempos, ensayo comercial/técnico e individual, congelar release antes del corte. | Dos PDFs separados, repositorio, mockups, URL pública, pitch y entrega oficial |

Las fechas concretas y horas de cierre dependen del cronograma oficial; los días son una distribución relativa sugerida. El último commit no puede superar el límite de dos horas antes del inicio general de sustentaciones; fijar congelación interna idealmente el día anterior.

## 14.4 Sprint Backlog propuesto para S2

**Sprint Goal:** ejecutar desde una cuenta administradora hasta un boletín válido, mostrando pendientes reales y aislamiento.

| Flujo | Historias | Tareas técnicas de ejemplo | Dueño sugerido |
|---|---|---|---|
| Plataforma | HT-002, HU-001–003, HT-003 | Migraciones, sesión, guards, RBAC, auditoría, CI y cloud | Backend + SM |
| Administración | HU-004–008 | Catálogos, usuarios, CRUD estudiantes, asignaciones y sesiones; pantallas y API | Frontend + backend |
| Registro docente | HU-009–013 | Lista, lotes, validaciones, confirmación, escala y cálculo | Full-stack + frontend |
| Dirección | HU-014–017 | Cierre, agregaciones SQL, dashboard, exportación y PDF | PO dev + full-stack/backend |
| Calidad | HT-004, EN-001 parcial | Seeds, pruebas, validación de accesos, smoke y documentos continuos | Todo el equipo |

Las tareas se asignan nominalmente en Sprint Planning; cada issue incluirá aceptación, responsable, estimación, dependencia, link a PR y evidencia. El PO ordena backlog; Developers seleccionan el Sprint Backlog según capacidad, no una asignación unilateral por PM.

## 14.5 Cadencia, tablero y control de cambios

- Sprint Planning: objetivo, capacidad, selección y plan de trabajo.
- Daily Scrum: 15 minutos para Developers; inspeccionar progreso y adaptar plan, no reporte individual al PM.
- Refinement: aclarar historias, dividir y estimar según necesidad.
- Sprint Review: inspeccionar incremento real con PO y interesados; registrar feedback.
- Retrospective: identificar mejora concreta y responsable.
- Tablero: Backlog → Ready → In Progress → Review → Testing → Done; `Blocked` como etiqueta, no esconder impedimentos. Límite WIP propuesto: una tarea activa por persona; priorizar desbloqueo e integración.
- Etiquetas: `must`, `should`, `epic:*`, `frontend`, `backend`, `qa`, `risk`, `needs-refinement`; campos de ID, SP, sprint, responsable y estado.
- Seguimiento diario: historias Done, burndown si se estima, bloqueos, defectos críticos, cobertura de escenarios Must. No fabricar métricas ni actas retrospectivas ficticias.
- Cambio de alcance: registrar solicitud, impacto en valor/capacidad/riesgo, decisión PO y ajuste del backlog; nunca comprometer automáticamente trabajo adicional.

Plantilla de acta: fecha | participantes | objetivo | acuerdos | impedimentos | acción/responsable/fecha | evidencia. Plantilla de ADR: ID | contexto | alternativas | decisión | consecuencias | estado.

> **HT-007 (14/12/2026):** esta cadencia queda **congelada como acuerdo del equipo**. El Sprint Backlog lo seleccionan los Developers en el Planning; el tablero es Jira (única herramienta) con WIP de una tarea por persona y bloqueos visibles con la etiqueta `Blocked` el mismo día. Los nombres de PO/SM/PM se asignan de forma operativa en Jira y no bloquean este acuerdo.
