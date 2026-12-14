---
title: "16. Preguntas frecuentes y acuerdos de lenguaje"
sidebar_label: "Preguntas y convenciones"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 16*

## Preguntas de consulta rápida

**¿Qué estamos vendiendo realmente?** Un servicio de optimización y control de la operación educativa, con beneficios que se deben medir. No vendemos datos ni solo pantallas CRUD.

**¿Por qué no usamos OLAP desde el principio?** El volumen y plazo del MVP permiten consultas agregadas en PostgreSQL OLTP. Separamos analítica futura cuando existan necesidades verificadas; evitamos duplicación prematura.

**¿Por qué multiinstitucional si solo habrá una demo?** El negocio busca servir a varios colegios. El modelo debe demostrar aislamiento con dos instituciones sintéticas, aunque exista una demo principal.

**¿El rector puede consultar todos los datos?** No por defecto. Tiene permisos institucionales autorizados; orientación y casos sensibles exigen controles adicionales.

**¿El docente puede editar notas de otro curso si también es director de grupo?** No por ese solo rol. Debe tener permiso de edición y asignación docente correspondiente.

**¿Una nota faltante vale cero?** No. Es incompleta. Una nota de cero solo puede existir si está permitida en la escala y se registra explícitamente.

**¿Asistencia del 90 % significa que el docente cumplió el 90 %?** No. La primera describe presencia de estudiantes; el cumplimiento compara sesiones confirmadas frente a esperadas vencidas.

**¿Qué pasa cuando un periodo está cerrado?** Se bloquea edición docente. Rector/coordinador autorizado puede reabrir con motivo auditado; el recierre genera nueva revisión. No se sobrescribe un boletín anterior.

**¿Cuándo generamos el boletín?** Oficialmente después del cierre; un informe operativo puede existir antes. Una vista preliminar, si se agrega, se identifica como borrador.

**¿CRUD significa borrar de la base?** No necesariamente. Se desactiva cuando hay historial o referencias; eliminar datos reales requiere política autorizada.

**¿La IA decide las notas o sanciona estudiantes?** No. Las reglas son deterministas; el asistente solo ayuda a consultar información autorizada, sin escrituras.

**¿Qué diferencia hay entre una migración Alembic y una importación CSV?** Una cambia estructura de la base; otra introduce registros de negocio. Ambas requieren validación, pero resuelven problemas distintos.

**¿Qué se debe documentar en HT-000?** Acuerdos de trabajo, estándares de código/datos, herramientas, nomenclatura, módulos, arquitectura, esquema OLTP, ciclo de vida, API, seguridad, Git y pruebas. El glosario ayuda, pero no es el entregable completo de HT-000.

**¿Los 97 SP de Sprint 2 son 97 horas?** No. La capacidad efectiva estimada de Sprint 2 es 120 horas-persona (4 jornadas, sin el 24 de diciembre), pero la velocidad y la relación tamaño/tiempo todavía no están validadas. Ajustar en Planning; si hay sobrecarga se recorta Should, no Must.

**¿Un prototipo Figma es un MVP?** No. Figma valida diseño y recorridos; el MVP debe ejecutar lógica, persistir datos, respetar permisos y estar desplegado.

**¿Cuándo se puede marcar una tarea como Listo?** Al cumplir criterios de aceptación y DoD acordada; código escrito sin pruebas o PR revisado no basta.

**¿Cuál es la fecha oficial de sustentación?** Confirmada para el **4 de enero de 2027** (decisión del 14/12/2026). La hora exacta está por confirmar con RIWI. El **30 de diciembre** es el cierre interno; el último commit debe quedar al menos dos horas antes del inicio oficial.

## Convenciones de términos (propuestas para HT-000)

| Español | Inglés / código de referencia | Evitar confusión |
|---|---|---|
| Institución | institution / tenant | No usar sede como tenant. |
| Sede | campus | No confundir con jornada. |
| Jornada | shift | No usar sprint para turno escolar. |
| Grado escolar | grade level | Grade también significa calificación. |
| Grupo | academic group | No confundir con grado. |
| Materia | subject | No usar course sin aclarar el significado. |
| Matrícula | enrollment | No equivale a student. |
| Asignación docente | teaching assignment | No equivale a assignee de Jira. |
| Sesión de clase | class session | Distinta de auth session. |
| Calificación | grade record / grade | Distinta de grade level. |
| Boletín | bulletin / report card | Distinto de informe (report). |
| Permiso | permission | Rol agrupa permisos; scope delimita recursos. |
| Cierre de periodo | period close | Distinto de cierre de sprint. |
| Revisión de periodo | period revision | Distinta de code review. |
| Registro de auditoría | audit event | Distinto de log técnico. |
| Estado académico | domain status | Distinto de estado de Jira. |
| Horas-persona | person-hours | Distinto de SP. |
| Tarea técnica | technical task | Distinta de actividad escolar, que no se crea en el MVP. |

Adoptar un término por concepto en código, API, base de datos, interfaz y documentación. Las convenciones concretas de nombres (`snake_case`, `camelCase`, etc.) se deben formalizar en EDU-8; no declarar una convención definitiva sin aprobación. Se propone documentar equivalentes español/inglés para facilitar los PDF técnicos y los pitches bilingües.
