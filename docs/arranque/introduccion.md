---
title: "HT-000 · Arranque del proyecto"
sidebar_label: "Resumen de arranque"
description: "Ficha de la historia técnica HT-000 (EDU-8): objetivo, alcance, criterios de aceptación, plan, Definition of Done y decisiones aprobadas en el cuestionario de arranque del 14 de diciembre de 2026."
---

*Cuestionario maestro de arranque · corte del 14/12/2026 · Sprint 1 · base: Documento Maestro v1.0, Glosario v1.0, Roadmap v1.0-rag y RIWI.*

Esta sección reúne los entregables de **HT-000 (EDU-8)**: los estándares, acuerdos, diccionario de datos, matriz de herramientas y ADR que deben aprobarse **antes de desarrollar funcionalidades**. Es la puerta de entrada técnica del proyecto.

## Ficha de la historia técnica

| Campo | Valor |
|---|---|
| Clave | HT-000 (Jira EDU-8) |
| Sprint | Sprint 1 |
| Estimación provisional | 5 SP |
| Perfil sugerido | Todos, con PO y SM coordinando. Sin asignación nominal. |
| Dependencias | Ninguna |
| Ventana | 2026-12-11 a 2026-12-17 (Sprint 1) |
| Hito | H1 — 2026-12-17 |
| Fuentes | Documento Maestro v1.0, Glosario v1.0, Roadmap v1.0-rag, RIWI y Cuestionario maestro de arranque (14 dic. 2026) |

## Control de versión y aprobación

| Campo | Valor |
|---|---|
| Versión | **1.0** |
| Fecha de aprobación | **14/12/2026** |
| Aprobado por | Equipo del proyecto (PO, SM y Developers) |
| PR / evidencia | Pendiente de enlazar en EDU-8 |
| Decisiones cerradas | UUID v4 · RLS habilitado · Sustentación desde el 4 de enero de 2027 |
| Cambios futuros | ADR si afectan arquitectura, datos o seguridad; nota de cambio en el resto |

## Objetivo y alcance

Aprobar y dejar versionados los acuerdos que gobiernan el desarrollo:

- Reglas de trabajo, **DoR/DoD**, flujo **Git**, **PR** y revisión.
- **Nomenclatura** de ramas, commits, base de datos y API.
- Calidad de código con **Ruff, ESLint y Prettier**.
- **Herramientas y versiones** fijadas.
- **Catálogo de módulos** con responsables.
- Contratos **REST/JSON/OpenAPI**.
- Formato de **errores**, **fechas ISO 8601** y **zona horaria**.
- **Identificadores**, **nulos**, **estados**, **tipos y restricciones**.
- **Diccionario de datos**.
- **PostgreSQL OLTP en 3FN**, claves, aislamiento, ciclo de vida y **OLAP futuro**.
- **Seguridad**, manejo de **secretos**, **pruebas** y **despliegue**.

## Criterios de aceptación

La HT se considera aceptada cuando existe evidencia de todos estos puntos:

- [ ] Documento de estándares **versionado y aprobado**.
- [ ] **Diccionario de datos** con campo, tipo, restricción y ejemplo.
- [ ] **Matriz de herramientas y módulos** con responsables.
- [ ] **ADR de arquitectura** (ADR-001) y **ADR de base de datos** (ADR-002).
- [ ] Reglas **reproducibles** (lint, formato, ramas, commits y CI).
- [ ] Aprobado **antes de desarrollar funcionalidades**.

## Plan

- **Sprint:** Sprint 1.
- **Estimación provisional:** 5 SP.
- **Perfil sugerido:** Todos; PO y SM coordinan. Sin asignación nominal.
- **Dependencias:** ninguna.
- **Cierre de decisiones bloqueantes:** antes del Sprint Planning 2 (18 dic. 2026).
- **Orden recomendado:** primero lo que bloquea S2 (IA, fecha de corte, roles, stack y nube); después reglas académicas, arquitectura, datos y API; y antes de S2, Git, DoR/DoD, seguridad, pruebas y despliegue.

## Definition of Done

- Entregable **revisado**.
- **PR o evidencia enlazados**.
- **Criterios verificados**.
- **Documentación actualizada** (incluido este portal Docusaurus).
- Fuente: Documento Maestro v1.0 y RIWI.

## Decisiones aprobadas en el cuestionario (14 dic. 2026)

| Área | Decisión aprobada |
|---|---|
| Arquitectura | **Layered Architecture**, monolito modular (roadmap y ADR-001). Capas con límites tipo clean architecture. |
| Frontend | **React, TypeScript, Vite, Tailwind CSS, TanStack Query, React Hook Form + Zod y Recharts**. |
| Backend | **Python con `uv`** como gestor de paquetes, **FastAPI, Pydantic, SQLAlchemy y Alembic**. |
| Datos | **PostgreSQL** como OLTP en **3FN** y **Snowflake** como almacén analítico futuro (HT-009; requiere ADR). JSON de la API en **`snake_case`**. |
| Identificadores | **UUID v4** en claves primarias; el UUID no sustituye la autorización. |
| Aislamiento | **RLS habilitado** en PostgreSQL como defensa en profundidad, además de `institution_id` y claves foráneas compuestas. |
| Contratos | **OpenAPI/Swagger**; mocks con una herramienta compatible con OpenAPI. |
| Diseño | **Figma** y **Google Stitch**. |
| Nube | Servicios de **AWS** con cuenta trial, pendiente de validación (HT-008). |
| Calendario | **No se trabaja el 24 ni el 31 de diciembre**. Sustentación a partir del **4 de enero de 2027**; último commit al menos **2 h antes** del inicio oficial. |
| IA | El asistente dentro del producto es **obligatorio** (HU-020 / EDU-35 pasa a **Must**). Proveedor de LLM: **OpenRouter**. |

## Entregables adicionales de este HT

- **Checklist DoD** para la plantilla de PR (ver [Checklist DoD y plantilla de PR](/docs/arranque/checklist-dod-pr/)).
- **Definiciones nuevas para el glosario**: `uv`, Swagger/OpenAPI, Snowflake, AWS, Google Stitch y OpenRouter (ver [Glosario del arranque](/docs/arranque/glosario-arranque/)).
- **PDFs técnicos** (español e inglés) **también publicados en el portal Docusaurus**.

## Decisiones aún abiertas o por confirmar

Estas respuestas quedaron registradas como pendientes en el cuestionario y no deben darse por cerradas:

| Tema | Estado |
|---|---|
| Proveedor cloud definitivo (AWS vs. alternativa) | Pendiente de validación en HT-008. |
| Región, dominio y presupuesto/cuotas cloud | Por definir. |
| PO, SM y PM nominales | Sin efecto bloqueante: la asignación es **operativa en Jira** (quien ejerce la función), no un requisito de la documentación. Se registra en el tablero, no en este portal. |
| Propiedad intelectual en caso de comercialización | RIWI. |
| Retención legal de datos | Sin plazo verificado; no borrar automáticamente. |
| Hora exacta de sustentación | **Fecha confirmada: 4 de enero de 2027**; hora exacta por confirmar con RIWI. |
| Precios en el pitch | No se harán implícitos; habrá una sección de contacto para acordar con la institución. |

## Cierre de HT-001 (EDU-9): alcance, reglas y capacidad

Estado evaluado el 14/12/2026. HT-001 queda **lista para cerrar** con la evidencia enlazada en Jira; sus criterios se resolvieron así en cada módulo:

| Criterio HT-001 | Resolución | Módulo |
|---|---|---|
| Problema / Product Goal validados | Sin cambios; tesis y objetivo vigentes | [Discovery](/docs/producto/discovery/), [Visión](/docs/producto/vision/) |
| MoSCoW | **Congelado v1**; asistente IA como Must (EDU-35) | [Alcance del MVP](/docs/producto/mvp/) |
| Reglas académicas | **Congeladas v1**: se dan por claras; ajustes solo por nota de cambio | [Reglas de negocio](/docs/producto/reglas/) |
| RBAC | Un rol administrador en el MVP; coordinador como plantilla de permisos | [Roles y permisos](/docs/producto/permisos/) |
| Riesgos | Riesgo de capacidad con orden de recorte Should definido | [Riesgos](/docs/plan/riesgos/) |
| Hipótesis económicas | Invariantes como **simuladas** hasta medir en sustentación | [Modelo de negocio](/docs/producto/negocio/) |
| Capacidad | 12 jornadas · 432 h brutas / 360 efectivas; 128 SP Must vs 15 SP opcionales | [Capacidad](/docs/plan/capacidad/) |
| Contradicción RIWI (IA) | **Resuelta**: IA obligatoria, proveedor OpenRouter | [Alineación con RIWI](/docs/producto/riwi/) |

Pendientes que **no** bloquean HT-001: nombres PO/SM/PM en Jira, proveedor cloud y región (HT-008), hora exacta de sustentación y retención legal.

**Estado de Sprint 1 tras este cierre:** EDU-8, EDU-9 y EDU-13 (HT-007: planificación, ceremonias, tablero Jira, WIP y registro de bloqueos) quedan listas para Done con la evidencia enlazada en Jira; siguen abiertas EDU-10 (contratos API CRUD) y EDU-11 (prototipo Figma). Sprint 2 se recalculó a **21 actividades / 97 SP** con EDU-35 como Must y orden de recorte Should. EDU-12, de Sprint 2, quedó adelantada y mergeada en el repo de código.

## Navegación de la sección

- [Estándares y acuerdos de trabajo](/docs/arranque/estandares/)
- [Diccionario de datos y modelo OLTP](/docs/arranque/diccionario-datos/)
- [Matriz de herramientas, módulos y responsables](/docs/arranque/matriz-herramientas/)
- [ADR-001 · Arquitectura](/docs/arranque/adr-001-arquitectura/)
- [ADR-002 · Base de datos](/docs/arranque/adr-002-base-datos/)
- [Checklist DoD y plantilla de PR](/docs/arranque/checklist-dod-pr/)
- [Glosario del arranque](/docs/arranque/glosario-arranque/)
