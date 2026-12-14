---
title: "2. Alineación con RIWI"
sidebar_label: "Requisitos de RIWI"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 2*

La planificación del 11 de diciembre concreta seis perfiles y el seguimiento en Jira. Consulta el [calendario propuesto](/docs/plan/capacidad/) y el [índice de actividades](/docs/plan/actividades/) para relacionar estas propuestas con los sprints.

Fuente principal: *Enunciado Proyecto Integrador Ruta Avanzada 2026 C5 BQA*, 20 páginas. Las páginas indicadas corresponden a la numeración física del PDF (incluye portada).

| ID | Exigencia del documento | Solución / evidencia a producir | Responsable propuesto | Pág. |
|---|---|---|---|---|
| R01 | Problema real y propuesta original viable | Discovery, hipótesis de valor, comparación funcional, entrevistas futuras | PO | 5–6 |
| R02 | Equipo de 5–6, misma jornada, máximo 4 de una misma ruta | Registro de integrantes y acuerdo de equipo; verificar restricciones de conformación | SM | 7 |
| R03 | Roles y conocimiento compartido | PO, SM, frontend y backend; responsabilidad compartida y revisión cruzada | Todo el equipo | 8–9 |
| R04 | Backend con lógica, validación y errores | API REST, servicios de dominio, validación y pruebas | Backend | 9 |
| R05 | Clean, Hexagonal o Layered Architecture obligatoria | Layered Architecture modular, ADR y diagrama | Backend | 9 |
| R06 | Frontend funcional, responsive, formularios y estados | SPA React, navegación por permisos, loading/empty/error | Frontend | 9–10 |
| R07 | Persistencia, relaciones y CRUD; 3FN cuando aplique | PostgreSQL, modelo ER, migraciones, restricciones y consultas | Backend | 10 |
| R08 | MVP priorizado, flujo de extremo a extremo | Historias Must y escenario de demostración; evidencia de aceptación | PO + equipo | 10 |
| R09 | IA/automatización responsable en desarrollo | Registro de uso, revisión humana y capacidad de explicación; **asistente de producto obligatorio (EDU-35 / HU-020 Must)** | Equipo | 6, 11 |
| R10 | Scrum, Product/Sprint Backlog y criterios de aceptación | Tablero **Jira**, sprints, actas y DoD | PO / SM | 11–12 |
| R11 | Git, commits propios, ramas, PR y flujo definido | GitHub Flow documentado, revisiones y trazabilidad por HU | Equipo | 12 |
| R12 | Casos de prueba, evidencias y defectos | Matriz de pruebas, CI, registro de bugs y evidencias de corrección | QA compartido | 12 |
| R13 | Repositorio y README | Código, instrucciones, variables, arquitectura, estrategia de ramas | Equipo | 13 |
| R14 | Documento técnico en español e inglés, PDF separados | Exportar dos documentos revisados con evidencias reales | PO + equipo | 13 |
| R15 | Mockups y prototipos | Figma, flujos principales y matriz de pantallas | Frontend | 13 |
| R16 | Pitch comercial en inglés, 10 min máximo incluido Q&A | 6–7 min exposición, 3–4 min preguntas, participación de todos | Equipo | 14 |
| R17 | Pitch técnico en español, 20 min máximo incluido Q&A | Demo, arquitectura, decisiones, validación y respuestas | Equipo | 15 |
| R18 | Cloud, URL pública operativa, no túneles a local | Frontend y API en cloud, DB persistente, smoke tests y credenciales demo | DevOps compartido | 15 |
| R19 | Último commit máximo 2 h antes del inicio general de sustentaciones | Congelación interna anterior al límite, tag y verificación de URL | SM | 15 |
| R20 | Tres semanas y evaluación individual | Plan semanal, revisión cruzada, contribuciones y ensayo individual | Equipo | 16–17 |
| R21 | No limitarse a CRUD; herramienta de seguimiento | Cierre y reapertura de periodos, cálculo de notas, boletines, cumplimiento y permisos | PO + equipo | 18 |
| R22 | Profesionalismo y originalidad | Acuerdos, decisiones justificadas, comunicación y evidencia propia | Equipo | 7, 17–19 |

**Contradicción resuelta (cuestionario del 14/12/2026):** la IA dentro del producto es **obligatoria**. Por decisión del equipo, **HU-020 / EDU-35 pasa a Must**, sin presentar un buscador convencional como IA. El asistente del producto se apoya en el manual y en indicadores agregados autorizados, sin SQL libre ni escrituras. El proveedor de LLM es **OpenRouter**. El uso de IA durante el desarrollo también es obligatorio y se registra con revisión humana; ver [Estándares y acuerdos de trabajo](/docs/arranque/estandares/).

**Restricciones adicionales:** la p. 16 contiene una inconsistencia textual en el margen de espera ("cinco (2) minutos"); se debe confirmar con RIWI y llegar antes del turno. El cronograma exacto, fechas de sustentación y rúbrica detallada no aparecen en el material facilitado.
