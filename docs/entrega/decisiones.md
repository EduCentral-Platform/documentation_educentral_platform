---
title: "17. Riesgos, decisiones y preguntas pendientes"
sidebar_label: "Riesgos y decisiones"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 17*

La planificación del 11 de diciembre concreta seis perfiles y el seguimiento en Jira. Consulta el [calendario propuesto](/docs/plan/capacidad/) y el [índice de actividades](/docs/plan/actividades/) para relacionar estas propuestas con los sprints.

## 17.1 Registro inicial de riesgos

Probabilidad e impacto: A = alto, M = medio, B = bajo. Evaluación cualitativa propuesta.

| ID | Riesgo | P/I | Mitigación y respuesta | Responsable |
|---|---|---|---|---|
| RK01 | Sobrealcance para una semana de construcción | A/A | Limitar MVP, estimar S1, posponer Should, integración diaria | PO/SM |
| RK02 | Fuga de información entre instituciones | M/A | Scope central, FK compuestas, pruebas negativas, solo datos sintéticos | Backend |
| RK03 | IA ambigua en enunciado | A/M | Consultar Team Leader S1, solución acotada y fallback | PO/SM |
| RK04 | Cloud no disponible/costo no previsto | M/A | Validar proveedor S1, desplegar temprano, presupuesto aprobado y alternativa cloud | SM |
| RK05 | Error en cálculo o cierre de notas | M/A | Reglas acordadas, Decimal, transacciones y pruebas de borde | Backend |
| RK06 | PDF incorrecto o perdido en reinicio | M/A | Plantilla única, almacenamiento persistente, pruebas de versiones | Full-stack |
| RK07 | Sin institución piloto ni datos de ahorro reales | A/M | Demo sintética, benchmark controlado, transparentar hipótesis y plan de piloto | PO |
| RK08 | Desconocimiento de tecnologías o código IA | M/A | Stack dominado, revisión cruzada, explicación individual y registro IA | Equipo |
| RK09 | Dependencias frontend/backend tardías | M/A | OpenAPI temprano, mocks controlados y slices verticales | Equipo |
| RK10 | Incumplimiento de corte o documentación bilingüe | M/A | Documentar continuo, congelación anticipada y revisión de entregables | SM/PO |
| RK11 | Datos sensibles y retención sin definición | M/A | No datos reales, revisión jurídica antes de producción, minimización | PO |
| RK12 | Conflictos de titularidad comercial | M/A | Acuerdo de equipo e institución formadora antes de venta, licencia clara | Equipo |
| RK13 | Ausencia o indisponibilidad de integrantes | M/M | Dueños secundarios, revisión cruzada, actualizar capacidad y prioridades | SM |

## 17.2 Decisiones registradas (propuestas)

| ADR | Decisión | Razón | Estado |
|---|---|---|---|
| ADR-001 | Monolito modular por capas | Menor complejidad operativa, cumple RIWI | Por aprobar |
| ADR-002 | PostgreSQL relacional | Datos académicos relacionales e integridad | Por aprobar |
| ADR-003 | Multiinstitucional desde modelo y permisos | Comercialización futura y aislamiento | Por aprobar |
| ADR-004 | Web responsive, online, mismo origen | Alcance y seguridad de sesión | Por aprobar |
| ADR-005 | IA sin acceso directo a expedientes | Privacidad y reproducibilidad | Por aprobar |
| ADR-006 | Sin integraciones externas ni facturación en MVP | Discovery y plazo | Por aprobar |
| ADR-007 | Historial preservado, archivo analítico posterior | Evitar duplicación y pérdida de información | Por aprobar |
| ADR-008 | CRUD con desactivación donde existe historial | Integridad y trazabilidad | Por aprobar |

## 17.3 Refinement pendiente (preguntas esenciales, no bloquean este borrador)

| Tema | Pregunta al cliente/equipo | Decisión provisional |
|---|---|---|
| Mercado (pregunta 1 sin selección explícita) | ¿Colegios privados, públicos o ambos primero? | Colegios colombianos; priorizar entrevistas privadas |
| Alcance de centralización (pregunta 26 omitida) | ¿Módulos propios con exportaciones son suficientes inicialmente? | Sí, sin integraciones externas según respuesta 27 |
| Capacidad y fechas | ¿Equipo de 5 o 6, horas disponibles, fechas y hora oficial de entrega? | Cronograma relativo, estimación de ejemplo |
| Coordinación | ¿Coordinador administrativo es rol distinto de administrador? | Plantilla de rol separada |
| Permisos | ¿Quién puede delegar permisos, corregir asistencia y exportar qué campos? | Matriz de mínimo privilegio, por aprobar |
| Notas | ¿Escala, pesos, redondeo, recuperación, notas cualitativas y cierre por grupo o institución? | Numérico, ponderación configurable, cierre institucional por periodo |
| Asistencia | ¿Cómo se cuentan tardanzas/justificadas y cuándo vence el registro? | Política provisional sección 7 |
| Boletines | ¿Campos, firma, escala, emisión por curso y diseño requerido? | Una plantilla con branding, sin firmas ficticias |
| Informes | ¿Qué indicadores y decisiones concretas quiere rectoría? | Cumplimiento, asistencia, notas y pendientes |
| Archivo | ¿Qué conservar, por cuánto tiempo y quién autoriza el acceso histórico? | Preservar expediente; política pendiente |
| IA | ¿Requisito de producto confirmado y proveedor/cupo aprobado? | **Resuelto el 14/12/2026:** asistente **Must** (EDU-35), proveedor OpenRouter |
| Soporte (pregunta 36 indefinida) | ¿Horario, SLA, presupuesto de nube y escalamiento L2? | Sin SLA comercial en demo |
| Comercial | ¿Precio aceptable, facturación por meses lectivos, propiedad intelectual y piloto? | Hipótesis de sección 4, no tarifa validada |
| Aceptación | ¿PO, PM, SM y jurado qué decisiones aprueban? | PO valida valor; equipo verifica calidad; RIWI evalúa |

Registrar respuestas y modificar versión del backlog en lugar de prometer funcionalidades no acordadas. Aclarar primero IA, capacidad, reglas de evaluación y alcance de roles.
