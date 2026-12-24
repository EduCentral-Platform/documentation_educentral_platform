---
title: Seguimiento público del proyecto
sidebar_label: Seguimiento público
description: Material disponible del proyecto y próximos hitos de la planificación.
---

## Frontend y pruebas del 2026-12-24 {#frontend-20261224}

Se publicaron **10 PR nuevos** y se actualizó el [PR #20 de configuración académica](https://github.com/EduCentral-Platform/educentral-platform/pull/20). Los once seguían en borrador al cierre del corte. El [tablero EDU](https://danielbd2802.atlassian.net/jira/software/projects/EDU/boards/2/backlog) mantiene el estado operativo de cada tarea.

:::warning[Integración pendiente]
Los controles de frontend y las pruebas de backend pasaron en los once PR. Docker Compose falló al iniciar la API porque Alembic encontró varias revisiones terminales. El fallo también se reprodujo en [main](https://github.com/EduCentral-Platform/educentral-platform/actions/runs/51508891159). Repetir la CI y validar en ambiente compartido cuando el equipo responsable resuelva las migraciones.
:::

### Orden de revisión según la rama base

| Base al corte | PR que parten de esa base |
|---|---|
| `main` | [#20 · Catálogos](https://github.com/EduCentral-Platform/educentral-platform/pull/20), [#21 · Usuarios](https://github.com/EduCentral-Platform/educentral-platform/pull/21), [#22 · Sesiones](https://github.com/EduCentral-Platform/educentral-platform/pull/22), [#28 · Pruebas](https://github.com/EduCentral-Platform/educentral-platform/pull/28) y [#30 · Asignaciones](https://github.com/EduCentral-Platform/educentral-platform/pull/30) |
| #22 | [#23 · Notas](https://github.com/EduCentral-Platform/educentral-platform/pull/23), [#24 · Cierres](https://github.com/EduCentral-Platform/educentral-platform/pull/24), [#25 · Informes](https://github.com/EduCentral-Platform/educentral-platform/pull/25) y [#26 · Agenda](https://github.com/EduCentral-Platform/educentral-platform/pull/26) |
| #25 | [#27 · Boletines](https://github.com/EduCentral-Platform/educentral-platform/pull/27) reutiliza la descarga privada. |
| #28 | [#29 · Demo](https://github.com/EduCentral-Platform/educentral-platform/pull/29) reutiliza los recorridos de Playwright. |

Tras integrar cada base, revisar el destino y los archivos de sus PR dependientes. Los cambios nuevos se limitaron a `frontend/`. Queda pendiente actualizar el [grafo del proyecto](/docs/ingenieria/graphify/) antes de completar la revisión.

- [Pantallas, rutas y versiones para probar](/docs/ingenieria/experiencia/#rutas-frontend)
- [Evidencia de navegador y límites de las simulaciones](/docs/ingenieria/pruebas/#edu99)
- [Respaldo visual para la sustentación](/docs/entrega/sustentacion/#edu117)

## Avance documentado al 11 de diciembre de 2026

| Disponible para consulta | Qué se puede revisar |
|---|---|
| [Alcance del MVP](/docs/producto/mvp/) | Flujo académico previsto, prioridades y límites de la primera entrega. |
| [Diseño de ingeniería](/docs/ingenieria/) | Propuesta de arquitectura, modelo de datos, contratos API y casos de prueba. |
| [Glosario](/docs/glosario/) | Definiciones compartidas y ejemplos de los indicadores académicos. |
| [Documentación oficial](/docs/oficial/) | Estado de publicación del enunciado y de los documentos técnicos finales. |

## Evidencia entregada

| Fecha | Actividad | Evidencia | Estado |
|---|---|---|---|
| 2026-12-14 | EDU-11 (HT-006) — Prototipo UI/UX y flujos en Figma | [Prototipo interactivo y guía de revisión](/docs/ingenieria/prototipo-ui-ux/). | Prototipo entregado. Pendientes la revisión del PO y la comprobación de los estándares de HT-001, según la evidencia adjunta. |
| 2026-12-14 | EDU-12 (HT-002) | [Entorno reproducible](/docs/ingenieria/operacion/#entorno-local) y [PR #2](https://github.com/EduCentral-Platform/educentral-platform/pull/2). | Base técnica integrada. |
| 2026-12-16 | EDU-16 (HU-003) | [Contrato de roles](/docs/ingenieria/api/#edu-16) y [PR #8](https://github.com/EduCentral-Platform/educentral-platform/pull/8). | Implementación integrada. Pendientes la coordinación del contrato y la evidencia de revisión. |
| 2026-12-17 | EDU-16 (HU-003) | [Contrato de roles](/docs/ingenieria/api/#edu-16), [reglas de autorización](/docs/producto/permisos/#reglas-edu-16) y [evidencia CP02](/docs/ingenieria/pruebas/#cp02). | Contrato y reglas documentados en el portal; evidencia de autorización, protección de roles base y desactivación en pruebas locales. |
| 2026-12-16 | EDU-32 (HT-004) | [Matriz y evidencia local](/docs/ingenieria/pruebas/#ht-004). | Pruebas locales registradas. Pendientes Playwright, HTTPS y recuperación en cloud. |
| 2026-12-17 | EDU-32 (HT-004) | [Resultados locales de Playwright](/docs/ingenieria/pruebas/#ht-004-playwright-local). | 4 de 7 escenarios aprobados. Pendientes login, API de usuarios, pantalla de asignaciones y validación cloud. |

## Hitos previstos

| Fecha objetivo | Hito | Detalle |
|---|---|---|
| 17 de diciembre de 2026 | Revisión de alcance, diseño y estándares | [Sprint 1](/docs/plan/sprint-1/) |
| 23 de diciembre de 2026 | MVP integrado, probado y desplegado | [Sprint 2](/docs/plan/sprint-2/) |
| 30 de diciembre de 2026 | Cierre interno y preparación de la sustentación | [Sprint 3](/docs/plan/sprint-3/) |
| 4 de enero de 2027 | Sustentación | Fecha confirmada; hora exacta por confirmar con RIWI |

El roadmap v1.0-rag propone estas fechas. Al corte indicado, la ejecución de los tres hitos está pendiente de verificación pública. El 30 de diciembre corresponde al cierre interno. La sustentación quedó confirmada para el **4 de enero de 2027**. [Calendario y capacidad del equipo](/docs/plan/capacidad/).

## Registro Scrum y evidencias (HT-007)

| Elemento | Dónde se registra |
|---|---|
| Tablero y estado de historias | Tablero **Jira** (única herramienta): Backlog → Ready → In Progress → Review → Testing → Done |
| Acuerdos y decisiones | Este portal (`/docs/arranque/`) + comentarios en la historia de Jira |
| Reuniones | Acta por ceremonia: fecha, participantes, objetivo, acuerdos, impedimentos, acción/responsable/fecha y evidencia |
| Cambios de alcance | Nota de cambio en la historia (impacto y decisión del PO); ADR si afecta arquitectura, datos o seguridad |
| Bloqueos | Etiqueta `Blocked` en Jira el mismo día + impedimento en el acta del Daily |
| Evidencia por historia | PR verde + captura/log sanitizado + caso de prueba (checklist DoD) |

Las fechas oficiales (hora de sustentación y corte RIWI) se registran aquí apenas RIWI las confirme; mientras tanto rigen las relativas de [Calendario y capacidad](/docs/plan/capacidad/).

## Referencias de trabajo

En el [índice de actividades](/docs/plan/actividades/) puedes localizar EDU-8 (estándares), EDU-13 (planificación), EDU-32 (pruebas y despliegue), EDU-37 (documentación bilingüe) y EDU-38 (sustentación).
