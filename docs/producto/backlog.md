---
title: "8. Product Backlog"
sidebar_label: "Backlog y aceptación"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 8*

La planificación del 11 de diciembre concreta seis perfiles y el seguimiento en Jira. Consulta el [calendario propuesto](/docs/plan/capacidad/) y el [índice de actividades](/docs/plan/actividades/) para relacionar estas propuestas con los sprints.

**Versión:** 1.0, orden propuesto por valor y dependencias. Todas las historias y habilitadores están en estado `Propuesto / To Do`; no se ha asignado personal nominal ni se afirma que estén completados. SP son estimaciones relativas iniciales (Fibonacci 1, 2, 3, 5, 8), no horas; el equipo debe estimar y dividir historias de 8 SP si no caben en un sprint. M/S/C/W según sección 5. S1 = semana 1, S2 = semana 2, S3 = semana 3 de cierre; el plan de desarrollo concentrado es S2. Inicio de esqueleto técnico en S1 solo si RIWI lo permite.

## 8.1 Backlog ordenado y criterios de aceptación

Cada fila de HU contiene una historia de usuario con rol, necesidad y beneficio, además de criterios verificables. Los habilitadores técnicos (HT) y entregables (EN) también forman parte del Product Backlog; se desglosan en Sprint Planning.

| Orden / ID | Épica | Historia o resultado | Criterios de aceptación mínimos | Prio | SP | Dependencias | Ventana |
|---|---|---|---|:---:|---:|---|---|
| 01 HT-001 | Planeación | Como equipo, acordar alcance y reglas para construir el MVP correcto. | Problema, visión, MVP, roles, mockups base, tablero y ADR inicial revisados por PO; ambigüedad IA consultada. | M | 5 | — | S1 |
| 02 HT-002 | Fundamentos | Como equipo, disponer de repositorio y entornos reproducibles. | Repo, ramas, CI básico, variables de ejemplo, DB/migración inicial y healthcheck funcionando; secretos fuera de Git. | M | 5 | HT-001 | S1/S2 |
| 03 HU-001 | Identidad | Como usuario, iniciar sesión para acceder a mis funciones. | Credenciales válidas ingresan; inválidas devuelven error genérico; cuenta inactiva bloqueada; logout invalida sesión. | M | 5 | HT-002 | S2 |
| 04 HU-002 | Institución | Como administrador, configurar institución, sedes, jornadas y logo para adaptar el sistema. | Guarda nombre, logo validado, sede y jornada; cambios solo autorizados; dos instituciones demo aisladas. | M | 5 | HU-001 | S2 |
| 05 HU-003 | Roles | Como administrador, crear, editar, listar y desactivar roles para delegar funciones. | Roles base y personalizados; catálogo de permisos; asignación múltiple; no escalar privilegios; roles usados no se eliminan físicamente. | M | 5 | HU-001, HU-002 | S2 |
| 06 HU-004 | Usuarios | Como administrador, gestionar docentes y administrativos para habilitar su trabajo. | CRUD, correo único según identidad, roles por institución, desactivación efectiva; no desactivar último admin sin reemplazo. | M | 5 | HU-003 | S2 |
| 07 HU-005 | Academia | Como administrador, configurar grados, grupos, materias y periodos para organizar clases. | CRUD de catálogos; grupo asociado a sede/jornada; fechas válidas; evitar eliminar registros referenciados. | M | 5 | HU-002 | S2 |
| 08 HU-006 | Estudiantes | Como administrador, gestionar estudiantes y matrículas para mantener listas vigentes. | Crear, consultar, editar y desactivar; matrícula con grupo y vigencia; identificador único por institución; historial preservado. | M | 5 | HU-005 | S2 |
| 09 HU-007 | Asignaciones | Como administrador, asignar docentes a grupos/materias para delimitar acceso. | Crear/listar/editar/desactivar asignación; docente visualiza solo cursos autorizados; acceso directo a ID ajeno denegado. | M | 5 | HU-004, HU-005 | S2 |
| 10 HT-003 | Seguridad | Como institución, aislar datos y registrar operaciones para mantener control. | Filtros de institución y asignación en API/repositorios; prueba cruzada; auditoría básica de creación, cambio y acceso protegido. | M | 5 | HU-001–HU-007 (transversal) | S2 |
| 11 HU-008 | Asistencia | Como administrador, definir sesiones esperadas para saber qué registros faltan. | Crear sesión por asignación, fecha y bloque; no duplicados; cancelar con motivo; sesiones vencidas consultables. | M | 3 | HU-007 | S2 |
| 12 HU-009 | Asistencia | Como docente, registrar asistencia desde web móvil para evitar transcripciones. | Lista vigente; cuatro estados; guardar borrador; validación de alcance y sesión; reenvío no duplica registros. | M | 5 | HU-006, HU-008 | S2 |
| 13 HU-010 | Asistencia | Como docente, confirmar asistencia para certificar que completé el registro. | Bloquea confirmación incompleta; confirmada queda protegida; corrección autorizada con motivo y auditoría. | M | 3 | HU-009, HT-003 | S2 |
| 14 HU-011 | Calificaciones | Como administrador, configurar escala y pesos para aplicar el sistema de evaluación. | Rango, umbral y precisión válidos; pesos suman 100%; impedir cambios inconsistentes tras registro. | M | 5 | HU-005, HU-007 | S2 |
| 15 HU-012 | Calificaciones | Como docente, registrar resultados para mantener notas actualizadas. | Lista asignada; rangos válidos; faltantes distintos de cero; clave única por componente/matrícula; periodo abierto obligatorio. | M | 5 | HU-006, HU-011 | S2 |
| 16 HU-013 | Calificaciones | Como directivo, calcular resultados y ver faltantes para asegurar calidad. | Ejemplo ponderado 3,4 correcto; incompletos señalados; precisión consistente; cálculo reproducible. | M | 3 | HU-012 | S2 |
| 17 HU-014 | Periodos | Como rector/coordinador, cerrar y reabrir periodos para controlar correcciones. | Cierre bloqueado por faltantes; docente no edita cerrado; reapertura requiere motivo y permiso; revisión incrementada al recerrar. | M | 5 | HU-013, HT-003 | S2 |
| 18 HU-015 | Dashboard | Como rector, consultar indicadores y pendientes para detectar cuellos de botella. | Filtros de alcance; cálculo real con denominadores; pendientes por asignación; sin datos muestra N/D; actualizar tras registros. | M | 5 | HU-010, HU-013 | S2 |
| 19 HU-016 | Informes | Como usuario autorizado, generar y exportar un informe para tomar decisiones. | Vista filtrada de asistencia/notas/cumplimiento y CSV consistente; exportación autorizada y auditada; sin datos ajenos. | M | 3 | HU-015, HT-003 | S2 |
| 20 HU-017 | Boletines | Como administrador, emitir boletín personalizado para reducir trabajo manual. | PDF individual válido con marca y datos del periodo cerrado; nota y asistencia coinciden; versión guardada y descarga protegida. | M | 5 | HU-002, HU-010, HU-014 | S2 |
| 21 HT-004 | Validación | Como equipo, desplegar y probar el flujo completo para demostrar estabilidad. | URL cloud HTTPS; CI y matriz de pruebas Must; dos instituciones y cuentas demo; bugs críticos resueltos; recuperación ensayada. | M | 5 | HT-002, historias M | S2/S3 |
| 22 HU-018 | Migración | Como administrador, importar CSV para agilizar el alta inicial. | Plantilla; vista previa; errores por fila; duplicados/conflictos detectados; importación atómica. | S | 5 | HU-006 | S2 si capacidad |
| 23 HU-019 | Agenda | Como administrador, consultar horarios y calendario para organizar fechas. | Horario semanal simple y fechas de periodo visibles; detectar conflicto de docente/grupo; sin optimizador. | S | 5 | HU-005, HU-008 | S2 si capacidad |
| 24 HU-020 | IA | Como usuario autorizado, consultar ayuda o métricas agregadas para resolver dudas rápidamente. | Responde desde documentación o métricas permitidas; cita referencia; reconoce falta de datos; sin PII ni ejecución de acciones; fallback manual. | M | 5 | HU-015, HT-003 | S2 |
| 25 HU-021 | Boletines | Como administrador, generar boletines de un grupo para reducir tiempo. | Solo periodo cerrado; selección de grupo; ZIP protegido o lote limitado; fallos parciales reportados. | S | 5 | HU-017 | Posterior si no cabe |
| 26 EN-001 | Entregables | Como equipo, entregar documentación y evidencia para sustentar decisiones. | README, ADR, ER, mockups, actas, casos, evidencias, PDF ES/EN separados; documentación de IA. | M | 5 | HT-001, HT-004 | S1–S3 |
| 27 EN-002 | Sustentación | Como equipo, defender valor y técnica ante el jurado. | Pitch comercial EN ≤10 min y técnico ES ≤20 min incluyendo Q&A; participación y ensayo; congelación y demo verificadas. | M | 3 | EN-001, HT-004 | S3 |
| 28 HU-022 | Convivencia | Como orientador autorizado, gestionar casos con seguimiento confidencial. | Acceso por caso y finalidad; auditoría; sin notas clínicas expuestas; validación jurídica. | W | — | Seguridad ampliada | Comercial |
| 29 HU-023 | Certificados | Como administrador, emitir certificados verificables. | Plantilla aprobada, folio y autorización; historial de emisión. | W | — | HU-017 | Comercial |
| 30 HU-024 | Históricos | Como administrador, migrar y archivar datos históricos de forma segura. | Conciliación; retención aprobada; base analítica desidentificada; sin pérdida del expediente autorizado. | W | — | HU-018, política | Comercial |
| 31 HU-025 | Portales | Como acudiente, consultar información de mi estudiante vinculado. | Vínculo verificado, acceso solo propio, permisos y privacidad. | W | — | Identidad ampliada | Comercial |
| 32 HU-026 | Integraciones | Como administrador, interoperar con herramientas existentes. | API o formato autorizado, mapeo y reintentos, sin duplicados, auditoría. | W | — | Validar proveedor | Comercial |
| 33 HU-027 | SaaS | Como operador, gestionar suscripciones e instituciones. | Provisionamiento, límites por plan, facturación y soporte; aislamiento comprobado. | W | — | Validación comercial | Comercial |

*HU-020 es **Must** por decisión del cuestionario del 14/12/2026 (la IA dentro del producto es obligatoria). Totales recalculados en HT-001: **128 SP obligatorios** (123 + 5 de EDU-35) y **15 SP opcionales** (EDU-33, EDU-34, EDU-36), frente a una capacidad efectiva estimada de 360 horas-persona en 12 jornadas; si el Planning 2 confirma sobrecarga, se recorta Should según la matriz de riesgos. Las historias futuras no tienen estimación hasta refinement. El orden de EN no significa esperar al final para documentar.*

## 8.2 Ejemplos de criterios Given–When–Then

### HU-009 — Registro de asistencia

```gherkin
Scenario: Docente registra asistencia del grupo asignado
  Given una sesión abierta y un docente asignado
  And una matrícula vigente en esa sesión
  When el docente marca al estudiante como presente y guarda
  Then el sistema conserva un único registro de asistencia
  And el borrador se muestra al volver a consultar

Scenario: Docente intenta registrar asistencia ajena
  Given un docente sin asignación al grupo solicitado
  When intenta registrar asistencia mediante la API
  Then el acceso es denegado
  And no se crea ni modifica ningún registro
```

### HU-014 — Cierre y reapertura

```gherkin
Scenario: Impedir cierre incompleto
  Given un periodo abierto con una nota obligatoria faltante
  When el rector intenta cerrar el periodo
  Then se informa el pendiente y el periodo permanece abierto

Scenario: Impedir edición posterior al cierre
  Given un periodo cerrado
  When un docente asignado intenta cambiar una nota
  Then la operación es rechazada y la nota no cambia

Scenario: Reapertura autorizada
  Given un periodo cerrado y un rector autorizado
  When solicita reapertura con un motivo válido
  Then el periodo queda abierto y se registra actor, fecha y motivo
```

### HU-017 — Boletín

```gherkin
Scenario: Generar boletín oficial
  Given un periodo cerrado con resultados completos
  And una institución con marca configurada
  When un administrador autorizado solicita el boletín de una matrícula
  Then recibe un PDF con datos de la institución y resultados calculados
  And la emisión queda versionada y auditada
```

## 8.3 Definition of Ready (DoR) propuesta

Una historia está preparada cuando su valor, actor, alcance, criterios comprobables, dependencias, datos de prueba y diseño/API necesarios están acordados; se estima y cabe dentro del sprint o se divide. Los requisitos ambiguos se etiquetan `Needs refinement`, no se implementan por suposición silenciosa.

## 8.4 Definition of Done (DoD)

- Criterios de aceptación satisfechos y verificados por PO/equipo.
- Backend y frontend integrados si aplica; persistencia y validaciones reales.
- Permisos, aislamiento y manejo de errores verificados; no secretos ni PII real.
- Pruebas pertinentes pasando; evidencia registrada; sin defectos bloqueantes.
- PR revisado por otra persona, integrado a main; CI verde.
- Documentación/API, migración y datos demo actualizados cuando corresponda.
- Incremento desplegable y probado en ambiente compartido. No llamar Done a código local sin integrar.
