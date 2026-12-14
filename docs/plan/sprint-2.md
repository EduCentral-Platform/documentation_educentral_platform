---
title: "5. Sprint 2 — Desarrollo e integración"
sidebar_label: "Sprint 2 · Integración"
---

*Roadmap v1.0-rag · planificación propuesta del 11/12/2026 · 5*

**ID Jira:** 2. **Ventana:** 2026-12-18 a 2026-12-23. **Capacidad:** 4 días, 144 horas-persona brutas, 120 efectivas estimadas. **Carga:** 21 actividades, 97 SP (incluye EDU-35, asistente IA Must).

**Sprint Goal:** implementar el flujo obligatorio del MVP y desplegarlo en cloud. Riesgo alto de concentración de esfuerzo: aproximadamente 75 % de los SP obligatorios. Validar viabilidad, dependencias y alcance en Planning; no asumir velocidad previa.

> **Ajuste del 14/12/2026:** el 24 de diciembre no se trabaja. El contenido previsto para S2-D05 (integración) debe absorberse en S2-D04 o replanificarse; el hito H2 se adelanta al **23 de diciembre**. EDU-35 (asistente IA, 5 SP) entró como Must: si el Planning 2 confirma sobrecarga, se recorta Should (EDU-33, EDU-36, EDU-34) y no ningún Must.

### S2-D01 — 2026-12-18 — Fundamentos

- M1: criterios y demostración.
- M2: CI, Docker y autenticación (EDU-12, EDU-14).
- M3: API de institución y RBAC (EDU-15, EDU-16).
- M4: UI de login y administración.
- M5: catálogos y estudiantes (EDU-18, EDU-19).
- M6: migraciones y seed.
- Entregable: infraestructura y autenticación.

### S2-D02 — 2026-12-21 — Gestión académica

- M1: QA de permisos.
- M2: aislamiento multiinstitucional y auditoría (EDU-21).
- M3: usuarios y asignaciones (EDU-17, EDU-20).
- M4: UI de roles y catálogos.
- M5: sesiones y asistencia (EDU-22, EDU-23).
- M6: QA de CRUD y datos.
- Entregable: gestión académica y asistencia.

### S2-D03 — 2026-12-22 — Operación académica

- M1: QA de asistencia y notas.
- M2: confirmación y auditoría (EDU-24).
- M3: escala y notas (EDU-25, EDU-26).
- M4: UI de asistencia y notas.
- M5: ponderación de notas (EDU-27).
- M6: QA de cálculos y permisos.
- Entregable: asistencia y notas funcionales.

### S2-D04 — 2026-12-23 — Inteligencia operativa

- M1: QA de cierres e informes.
- M2: cierre y reapertura (EDU-28).
- M3: API de exportaciones (EDU-30).
- M4: UI de dashboard (EDU-29).
- M5: boletines PDF (EDU-31).
- M6: SQL, KPI y QA.
- Entregable: dashboard, informes y boletines.

### S2-D05 — Integración (absorbida en la jornada del 23)

- M1: aceptación E2E.
- M2: cloud y CI (EDU-32).
- M3: correcciones de API.
- M4: integración UI.
- M5: PDF e informes E2E.
- M6: regresión y evidencias.
- Entregable: MVP HTTPS desplegado.

### S2 — Checklist del hito H2 (2026-12-23)

- [ ] Autenticación y RBAC.
- [ ] Instituciones, sedes y jornadas.
- [ ] CRUD de usuarios y estudiantes.
- [ ] Catálogos y asignaciones.
- [ ] Asistencia y confirmación.
- [ ] Notas, ponderaciones y cierre/reapertura.
- [ ] Dashboard e informes.
- [ ] Boletines PDF.
- [ ] Auditoría y seguridad.
- [ ] URL pública cloud y pruebas E2E.
