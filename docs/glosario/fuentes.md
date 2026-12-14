---
title: "17. Fuentes y mantenimiento del glosario"
sidebar_label: "Fuentes del glosario"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 17*

## Fuentes de contexto

1. `EduCentral_Documento_Maestro_v1.0.md` (10/12/2026): secciones 1–8 (negocio, alcance, roles y reglas); 9–13 (arquitectura, datos, API, UX, IA y seguridad); 14–18 (Scrum, operación, QA y entregables); 19 (roadmap comercial). Documento consultado directamente para construir este glosario.
2. Enunciado RIWI — Proyecto Integrador Ruta Avanzada 2026 C5 BQA: requisitos de evaluación según la trazabilidad del documento maestro, §2. La interpretación sobre IA y el cronograma de sustentación se mantienen pendientes de confirmación; este glosario no es una nueva auditoría del PDF.
3. Product Backlog EDU en Jira: 7 épicas y 37 elementos de trabajo registrados y verificados en la planificación previa; 123 SP obligatorios y 20 opcionales en ese corte, 6 historias futuras sin estimar (tras las decisiones HT-001/HT-007 del 14/12/2026: **128 SP obligatorios y 15 opcionales**, con EDU-35 como Must en Sprint 2). Este documento no modifica el tablero.
4. Roadmap y planificación Scrum v1.0 en Confluence y EDU-13: fechas propuestas, capacidad de 6 integrantes, horario y organización diaria.
5. Respuestas del cliente simulado durante discovery. Los términos técnicos generales y explicaciones se añaden como material formativo contextualizado; las propuestas se diferencian de requisitos confirmados.

## Referencias de aprendizaje (documentación oficial para profundizar)

- [Scrum Guide](https://scrumguides.org/) — Scrum y responsabilidades, eventos, artefactos y compromisos.
- [PostgreSQL](https://www.postgresql.org/docs/) — SQL, tipos, restricciones, transacciones e índices.
- [FastAPI](https://fastapi.tiangolo.com/) · [Pydantic](https://docs.pydantic.dev/) · [SQLAlchemy](https://docs.sqlalchemy.org/) · [Alembic](https://alembic.sqlalchemy.org/) — backend, validación y persistencia.
- [React](https://react.dev/) · [TypeScript](https://www.typescriptlang.org/docs/) · [Vite](https://vite.dev/) — frontend.
- [Git](https://git-scm.com/doc) · [GitHub Docs](https://docs.github.com/) · [Docker](https://docs.docker.com/) — control de versiones, CI/CD y despliegue.
- [OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org/) — guías de seguridad y controles defensivos.
- [pytest](https://docs.pytest.org/) · [Playwright](https://playwright.dev/) · [Vitest](https://vitest.dev/) — pruebas.

Referencias sugeridas, no consultas externas realizadas en esta elaboración. Verificar versiones y características al fijar el stack.

## Decisiones que no deben darse por cerradas

- Segmento comercial prioritario, tarifas, infraestructura y presupuesto.
- Diferenciación administrador/coordinador, catálogo de permisos y política de exportación.
- Escalas, redondeo, recuperación, plazos, tratamiento de ausencias/tardanzas y condiciones de cierre.
- Retención, archivo histórico, acceso de orientación y obligaciones jurídicas antes de usar datos reales.
- Obligatoriedad del asistente IA, proveedor, límites y seguridad.
- Velocidad del equipo y hora exacta de sustentación; la fecha quedó confirmada para el 4 de enero de 2027 y la IA del producto es obligatoria (OpenRouter).

## Cómo mantenerlo durante los tres sprints

Responsabilidad propuesta: cada integrante aporta dudas y definiciones de su módulo; PM/PO valida conceptos funcionales y comerciales, SM coordina la actualización, y el responsable técnico revisa exactitud. Actualizar después de cada refinement o decisión que cambie el significado de un término. Vincular el cambio con la HU/HT o ADR correspondiente y comunicarlo en la Daily cuando afecte dependencias.

Plantilla de incorporación:

```md
### Término (English equivalent / sigla)
- Definición:
- Aplicación en EduCentral:
- Ejemplo o regla de negocio:
- Alcance: Must / Should / futuro / referencia general.
- Referencia: EDU-XX / ADR-XX / sección del documento maestro.
- Estado: propuesto / aprobado / modificado.
- Fecha y responsable de revisión:
```

| Versión | Fecha | Cambio |
|---|---|---|
| 1.0 | 2026-12-11 | Creación inicial de glosario funcional, comercial y técnico; mapa completo de actividades del backlog EDU. |

---

**Regla de consulta del equipo:** si no podemos explicar un término con una definición, un ejemplo de EduCentral y una consecuencia para el negocio o la implementación, debemos revisarlo antes de dar la tarea por comprendida.
