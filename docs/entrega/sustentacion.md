---
title: "18. Entregables y sustentación"
sidebar_label: "Entregables y defensa"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 18*

> **Fecha confirmada (14/12/2026):** la sustentación se realizará el **4 de enero de 2027**; la hora exacta está por confirmar con RIWI. El **30 de diciembre de 2026** es el cierre interno. No se trabaja el 24 ni el 31 de diciembre. El último commit debe quedar al menos **2 horas antes** del inicio oficial.

## 18.1 Checklist de entrega oficial

- [ ] Formación y acuerdos del equipo verificados.
- [ ] Repositorio Git con código completo, README, instrucciones, arquitectura y estrategia de ramas.
- [ ] Product Backlog, Sprint Backlog, historias de usuario, criterios de aceptación y tablero actualizado.
- [ ] Evidencia de reuniones, acuerdos, avances, impedimentos y cambios.
- [ ] Mockups/prototipos de interfaces y flujos principales.
- [ ] Documento técnico **en español, PDF independiente**, revisado con resultados reales.
- [ ] Documento técnico **en inglés, PDF independiente**, revisado con resultados reales.
- [ ] Arquitectura, modelo de datos, justificación tecnológica y alcance documentados.
- [ ] Casos de prueba, evidencias funcionales, registro de defectos y correcciones.
- [ ] Registro del uso responsable de IA/automatización y revisión humana.
- [ ] URL pública cloud, accesible sin túneles locales, datos demo y prueba de disponibilidad.
- [ ] Último commit y despliegue dentro del plazo oficial; SHA y tag registrados.
- [ ] Pitch comercial en inglés y apoyo visual, máximo 10 minutos incluido Q&A.
- [ ] Pitch técnico en español, máximo 20 minutos incluido Q&A.
- [ ] Ensayo de defensa individual y puntualidad del equipo.

El presente Markdown es documento maestro de planeación y base para los dos PDFs técnicos; no sustituye sus versiones finales ni evidencias de ejecución. Los diagramas Mermaid son editables en visores compatibles (GitHub, Obsidian u otros). Para exportación final, verificar renderizado y legibilidad de tablas; separar anexos técnicos extensos si es necesario.

## 18.2 Índice del documento técnico final (ES y EN)

1. Nombre e identificación del equipo / Project and team identification.
2. Problema, contexto y objetivos / Problem, context and objectives.
3. Propuesta de valor, alcance y MVP / Value proposition, scope and MVP.
4. Historias de usuario, criterios de aceptación / User stories and acceptance criteria.
5. Arquitectura y decisiones tecnológicas / Architecture and technical decisions.
6. Modelo de datos, API y reglas / Data model, API and business rules.
7. Seguridad y requisitos no funcionales / Security and non-functional requirements.
8. Metodología Scrum, Git y contribuciones / Scrum, Git and contributions.
9. Pruebas, defectos, resultados y evidencia / Testing, defects, results and evidence.
10. Despliegue, URL y versión / Deployment, public URL and release.
11. IA responsable, limitaciones y roadmap / Responsible AI, limitations and roadmap.
12. Anexos y referencias / Appendices and references.

## 18.3 Pitch comercial — esquema en inglés

RIWI solicita participación auténtica; no memorizar texto generado por IA. Cada integrante prepara y practica sus propias palabras a partir de esta estructura.

| Tiempo | Sección | Mensaje clave |
|---|---|---|
| 0:00–0:45 | Problem | Schools using fragmented records spend time consolidating information. |
| 0:45–1:30 | Target users | Principals, administrators and teachers need reliable operational visibility. |
| 1:30–3:15 | Solution / demo | Register attendance and grades, identify pending records, generate a report and bulletin. |
| 3:15–4:30 | Value | Reduce repetitive work and improve traceability; show measured demo results if available. |
| 4:30–5:30 | Business model | Subscription per active student and modules, with implementation services. |
| 5:30–6:30 | Differentiation / close | From academic records to actionable operational insights; pilot is the next validation step. |
| 6:30–10:00 | Q&A | Answer with evidence; distinguish hypotheses from results. |

No afirmar ahorro de 30%, 50% u otro porcentaje sin medición. Mostrar el caso económico etiquetado como ejemplo. Preguntas a ensayar: Why not Excel? Who pays? How do you protect student data? How do you measure value? What makes the solution different? How will you acquire your first school?

## 18.4 Pitch técnico — esquema en español

| Tiempo | Sección |
|---|---|
| 0:00–2:00 | Problema, MVP y alcance |
| 2:00–5:00 | Arquitectura por capas y justificación tecnológica |
| 5:00–7:00 | Modelo relacional, restricciones, RBAC y aislamiento |
| 7:00–12:00 | Demo: sesión, configuración, asistencia, notas, cierre y boletín |
| 12:00–14:00 | Pruebas, casos negativos, seguridad, cloud y evidencia Scrum/Git |
| 14:00–15:00 | IA si está implementada, limitaciones y decisiones |
| 15:00–20:00 | Q&A técnico |

Preparar dataset con dos instituciones, docentes de distintos grupos, notas completas e incompletas, sesiones vencidas y un periodo abierto. Probar previamente el orden de acciones para no bloquear el cierre por datos no previstos. Cada integrante debe explicar al menos un caso de uso que no haya desarrollado, una decisión técnica, una prueba y su contribución verificable. Una captura o grabación de respaldo puede apoyar la exposición, pero no sustituye la aplicación cloud operativa requerida.
