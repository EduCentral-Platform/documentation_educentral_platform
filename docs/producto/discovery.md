---
title: "3. Discovery, problema y objetivos"
sidebar_label: "Discovery y objetivos"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 3*

## 3.1 Problema identificado

El cliente describe instituciones que utilizan papel, hojas de cálculo, Google Workspace y grupos de WhatsApp. La información queda dispersa, se consolida manualmente y dificulta conocer qué procesos se han ejecutado, cuáles están pendientes y dónde se originan los retrasos. Los costos de tiempo, papel, reprocesos y recursos no están cuantificados aún.

### Causas e hipótesis

| Causa | Consecuencia esperada | Evidencia a buscar |
|---|---|---|
| Múltiples registros para un mismo proceso | Duplicidad e inconsistencias | Muestra anonimizada de formatos y reprocesos |
| Consolidación periódica manual | Entregas tardías de informes | Tiempo cronometrado por proceso |
| Falta de estado de cumplimiento | Seguimiento reactivo | Entrevistas con rector y docentes |
| Acceso no segmentado o informal | Dificultad para controlar cambios | Revisión de permisos y flujo actual |
| Falta de indicadores actualizados | Decisiones con información incompleta | Ejemplos de decisiones y datos requeridos |

No hay institución piloto ni mediciones reales confirmadas. No afirmar que todas las instituciones tienen estos problemas ni que SIAN365 carece de funcionalidades. El cliente identifica su UI/UX como referente; se diseñará una identidad propia, sin copiar activos.

## 3.2 Objetivo general

Diseñar, desarrollar, validar y desplegar una aplicación web que centralice procesos académicos prioritarios y facilite decisiones institucionales mediante automatización de reportes, seguimiento de asistencia y calificaciones, control de acceso y trazabilidad.

## 3.3 Objetivos específicos

- Implementar un flujo académico completo desde la configuración de usuarios hasta la emisión de boletines.
- Digitalizar asistencia y registro de resultados, sin crear un LMS de actividades y entregas.
- Calcular indicadores operativos y presentar pendientes con responsable y alcance.
- Automatizar informes y boletines a partir de registros existentes y plantillas institucionales.
- Proteger la información con permisos por rol, institución y asignación académica.
- Demostrar un MVP estable, medible, desplegado y documentado con Scrum.
- Validar posteriormente la disposición de pago, los tiempos recuperados y la viabilidad comercial.

## 3.4 Stakeholders y Jobs to Be Done

| Stakeholder | Necesidad principal | Resultado esperado |
|---|---|---|
| Rector | Saber qué ocurre y qué requiere atención | Indicadores confiables y decisiones priorizadas |
| Administrador/coordinador | Organizar usuarios, cursos y registros | Menos consolidación manual y control de cambios |
| Docente | Registrar asistencia y notas sin repetir trabajo | Registro rápido y retroalimentación de pendientes |
| Director de grupo | Seguir el estado de su grupo | Visión consolidada del curso asignado |
| Orientador | Gestionar seguimiento autorizado | Acceso acotado y confidencial, en fase posterior |
| Acudiente | Conocer el avance de su estudiante | Boletines y portal futuro |
| Soporte institucional | Resolver incidentes y capacitar | Diagnóstico y operación sin acceso indiscriminado a datos |
| PO / SM / equipo | Construir y validar dentro del plazo | Incremento funcional y evidencia de aprendizaje |

## 3.5 Indicadores de éxito propuestos

Las metas son hipótesis para validar, no resultados medidos ni promesas comerciales.

| KPI | Fórmula / medición | Meta inicial propuesta |
|---|---|---|
| Tiempo de toma de asistencia | Mediana de minutos por curso/sesión | Reducir ≥30% frente a proceso de referencia |
| Tiempo de generación de boletines | Mediana de tiempo total para 30 estudiantes | Reducir ≥50% incluyendo revisión |
| Tiempo de informe directivo | Minutos desde solicitud hasta informe utilizable | Reducir ≥50% |
| Cumplimiento de asistencia | Sesiones confirmadas / sesiones esperadas vencidas × 100 | ≥95% en piloto, si se valida |
| Cumplimiento de notas | Registros válidos / registros esperados exigibles × 100 | ≥95% al cierre |
| Incidencia de errores | Registros erróneos / registros revisados × 100 | Menor que línea base |
| Aceptación del MVP | Escenarios Must aprobados / escenarios Must definidos | 100% antes de demo |
| Aislamiento | Pruebas negativas de accesos indebidos aprobadas | 100% |

Para la sustentación: comparar el mismo conjunto ficticio de datos con un proceso manual controlado; usar al menos tres repeticiones, conservar tiempos y limitaciones. Para piloto: medir antes/después con usuarios reales autorizados y ventanas equivalentes.
