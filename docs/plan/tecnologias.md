---
title: "Anexo B. Contexto técnico de referencia — decisiones propuestas"
sidebar_label: "Tecnologías propuestas"
---

*Roadmap v1.0-rag · planificación propuesta del 11/12/2026 · Anexo B*

Estos acuerdos se desprenden del Documento Maestro y la planificación previa; requieren revisión y aprobación en EDU-8 y EDU-10. No implican que exista código implementado o que las versiones estén fijadas.

| Capa | Herramienta propuesta |
|---|---|
| Frontend | React, TypeScript, Vite, Tailwind CSS |
| Backend | Python, FastAPI, arquitectura por capas |
| Persistencia operacional | PostgreSQL, SQLAlchemy, Alembic, 3FN |
| Informes y visualización | ReportLab, CSV, Recharts |
| Prototipado | Figma |
| Pruebas | Pytest, Vitest, Playwright |
| Calidad | Ruff, ESLint, Prettier |
| Entornos y entrega | Docker Compose, GitHub, GitHub Actions, cloud PaaS por definir |
| Gestión y documentación | Jira, Confluence, Markdown en repositorio |
| IA opcional dentro del producto | API LLM con consultas autorizadas, proveedor por definir |

No confundir el RAG de apoyo interno al equipo (objetivo de este archivo) con el asistente IA del producto EDU-35 (opcional y condicionado). Tampoco confundir PostgreSQL OLTP del MVP con OLAP o un data warehouse futuro. Los contratos API, convenciones, modelo ER y reglas RBAC aprobados en S1 deben guiar el código posterior. Usar datos sintéticos para desarrollo, pruebas y demostraciones; no introducir información real de estudiantes, credenciales ni secretos en el RAG o en prompts.
