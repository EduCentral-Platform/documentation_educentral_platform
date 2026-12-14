---
title: "ADR-001 · Arquitectura layered modular"
sidebar_label: "ADR-001 Arquitectura"
description: "Decisión de arquitectura del MVP: Layered Architecture en monolito modular, con capas y límites de clean architecture."
---

# ADR-001 · Arquitectura layered modular

- **Estado:** Aprobado.
- **Fecha:** 14 de diciembre de 2026.
- **Decisores:** PO, SM y equipo técnico (HT-000 / EDU-8).
- **Fuentes:** Cuestionario maestro de arranque (Q11.1–Q11.9), Documento Maestro v1.0 §9, Roadmap v1.0-rag.

## Contexto

El MVP debe entregarse en tres semanas, con un equipo de seis personas y un alcance funcional amplio (asistencia, notas, cierre, informes y boletines). RIWI exige una arquitectura **Clean, Hexagonal o Layered**. El equipo necesita una estructura comprensible, testeable y que permita separar reglas de negocio de la infraestructura sin añadir la complejidad operativa de microservicios.

## Decisión

Se adopta **Layered Architecture** en un **monolito modular**, con límites inspirados en clean architecture:

- **Routers:** exponen HTTP, validan entrada y delegan.
- **Servicios de aplicación:** orquestan casos de uso y transacciones.
- **Dominio:** reglas de cálculo, autorización y estados.
- **Repositorios:** acceso a datos mediante SQLAlchemy.
- **Modelos:** entidades y esquemas de persistencia.

Reglas adicionales:

- Las reglas de cálculo y autorización viven en **servicios y dominio**, nunca en routers ni en React.
- La **SPA se sirve desde el mismo origen** que la API, para simplificar cookies y HTTPS.
- Los tipos se comparten mediante **contratos OpenAPI/Swagger**; si el tiempo lo permite, se generan tipos TypeScript.
- **No** se usan microservicios, colas ni Kubernetes en el MVP.
- El frontend es una SPA con React, TypeScript y Vite; el backend es Python con FastAPI, Pydantic, SQLAlchemy y Alembic.

> Nota de consolidación: el cuestionario registró «clean architecture» en Q11.1 y la ficha de HT-000 exige «Layered Architecture, monolito modular». Esta ADR reconcilia ambas respuestas: **layered modular monolith con límites de clean architecture**.

## Consecuencias

**Positivas**

- Estructura conocida y rápida de implementar.
- Separación clara de responsabilidades y pruebas por capa.
- Menor costo operativo que microservicios.
- Facilita la revisión cruzada y la incorporación de nuevos integrantes.

**Negativas / riesgos**

- Un monolito mal modularizado puede acoplar módulos; se mitiga con límites explícitos y revisión de PR.
- La generación de tipos compartidos depende del tiempo disponible; si no se hace, hay riesgo de desalineación entre contrato y frontend.

## Alternativas consideradas

| Alternativa | Motivo de descarte |
|---|---|
| Clean architecture estricta con múltiples capas adicionales | Mayor curva y tiempo para un MVP de tres semanas. |
| Microservicios | Complejidad operativa y de despliegue innecesaria para el alcance. |
| Monolito sin capas | Dificulta pruebas, autorización y mantenibilidad. |

## Referencias

- [Estándares y acuerdos de trabajo](/docs/arranque/estandares/)
- [Matriz de herramientas, módulos y responsables](/docs/arranque/matriz-herramientas/)
- [Arquitectura y tecnologías](/docs/ingenieria/arquitectura/)
