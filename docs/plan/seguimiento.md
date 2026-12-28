---
title: Seguimiento público del proyecto
sidebar_label: Seguimiento público
description: Material disponible del proyecto y próximos hitos de la planificación.
---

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
| 2026-12-24 | EDU-15 (HU-002) — Configuración institucional, sedes y jornadas | [Pantalla institucional](/docs/ingenieria/experiencia/#institucion), [contrato API](/docs/ingenieria/api/#edu-15) y [evidencia parcial CP04](/docs/ingenieria/pruebas/#cp04). | Frontend implementado en `feat/EDU-15-institution-settings` con RHF/Zod, TanStack Query, estados de carga/error/vacío/éxito, modo lectura, permisos y 21 pruebas del módulo (90 en total). Integrado en `main` mediante el PR #33. |
| 2026-12-25 | EDU-15 (HU-002) — Integración de la API institucional | [Contrato API](/docs/ingenieria/api/#edu-15), [verificación CP04](/docs/ingenieria/pruebas/#cp04) y [PR #34](https://github.com/EduCentral-Platform/educentral-platform/pull/34). | Backend integrado con `main` en la rama `feat/EDU-15-organization-api`; Compose healthy, Alembic en `0005_merge_edu17_hu006`, 4 de 4 pruebas de organización con PostgreSQL real y smoke HTTP de permisos/aislamiento (`403`/`404`). Pendientes el recorrido E2E de navegador y el merge del PR #34. |
| 2026-12-28 | EDU-18 (HU-005) — Configuración académica | [HU-005](/docs/ingenieria/HU-005/), [pantalla](/docs/ingenieria/experiencia/#academica), [contrato API](/docs/ingenieria/api/#edu-18) y [evidencia](/docs/ingenieria/pruebas/#edu-18). | Datos, backend y frontend implementados en `feat/EDU-18-academic-configuration`: migración `0006_edu18` con traslado de grupos legados, endpoints con permisos/CSRF/RLS, pantalla con formularios, estados y apertura de periodos, e invalidación de catálogos de Asignaciones. Pruebas locales backend y frontend en verde; pendiente el recorrido E2E con Compose y CI del commit. |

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
