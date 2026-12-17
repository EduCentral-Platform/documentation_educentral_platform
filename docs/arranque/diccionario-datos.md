---
title: "Diccionario de datos y modelo OLTP"
sidebar_label: "Diccionario de datos"
description: Diccionario inicial con campo, tipo, restricción, ejemplo y sensibilidad; modelo PostgreSQL OLTP en 3FN, claves, aislamiento multiinstitucional, estados, ciclo de vida y OLAP futuro.
---

*HT-000 (EDU-8) · versión inicial del 14/12/2026 · Sprint 1 · sujeto a revisión cruzada y a ADR-002.*

Este diccionario es el contrato de datos del MVP. Cada entidad se implementa con **Alembic**, se prueba desde una base vacía y se valida contra las reglas de negocio. Los datos de ejemplo son **sintéticos**.

## Principios

- **PostgreSQL OLTP en 3FN**.
- **`snake_case`**, tablas en **plural** y en inglés.
- **UUID v4** como clave primaria.
- **ISO 8601 + UTC** en almacenamiento; `America/Bogota` en pantalla.
- **`NUMERIC`** para notas y pesos; **`NULL`** significa desconocido.
- **Desactivación lógica** con historial; no se borran notas ni asistencia confirmadas.
- **Auditoría append-only** para cambios sensibles.
- **Aislamiento multiinstitucional** por `institution_id` y claves foráneas compuestas.

> Todas las tablas institucionales incluyen `institution_id UUID NOT NULL`, `created_at TIMESTAMPTZ NOT NULL DEFAULT now()` y `updated_at TIMESTAMPTZ NOT NULL DEFAULT now()`. Se omiten de las tablas siguientes para no repetir, salvo donde aportan una regla.

## Entidades núcleo

### `institutions`

| Campo | Tipo | Restricción | Ejemplo | Sensibilidad |
|---|---|---|---|---|
| `id` | UUID | PK | `018f3c...` | — |
| `name` | VARCHAR(160) | NOT NULL | `Colegio San Rafael` | Pública |
| `legal_name` | VARCHAR(200) | NULL | `Colegio San Rafael S.A.S.` | Pública |
| `nit` | VARCHAR(20) | NULL, UNIQUE por país si aplica | `900123456-7` | Negocio |
| `timezone` | VARCHAR(64) | NOT NULL, DEFAULT `America/Bogota` | `America/Bogota` | Pública |
| `primary_color` | VARCHAR(7) | NULL, CHECK `#RRGGBB` | `#1F2937` | Pública |
| `logo_ref` | TEXT | NULL (referencia a objeto privado) | `logos/inst_01.png` | Pública |
| `grade_scale_id` | UUID | FK `grade_scales(id)`, NULL | `018f...` | Pública |
| `status` | VARCHAR(20) | NOT NULL, CHECK (`active`,`inactive`) | `active` | Pública |

### `campuses` (sedes)

| Campo | Tipo | Restricción | Ejemplo | Sensibilidad |
|---|---|---|---|---|
| `id` | UUID | PK | `018f...` | — |
| `institution_id` | UUID | FK `institutions(id)` | `018f...` | — |
| `name` | VARCHAR(120) | NOT NULL | `Sede Norte` | Pública |
| `address` | VARCHAR(200) | NULL | `Calle 10 # 5-20` | Negocio |
| `status` | VARCHAR(20) | NOT NULL, CHECK (`active`,`inactive`) | `active` | Pública |

**UNIQUE:** (`institution_id`, `name`).

### `shifts` (jornadas)

| Campo | Tipo | Restricción | Ejemplo | Sensibilidad |
|---|---|---|---|---|
| `id` | UUID | PK | `018f...` | — |
| `campus_id` | UUID | FK `campuses(id)` | `018f...` | — |
| `name` | VARCHAR(60) | NOT NULL | `Mañana` | Pública |
| `start_time` | TIME | NOT NULL | `06:30` | Pública |
| `end_time` | TIME | NOT NULL, CHECK `end_time > start_time` | `12:30` | Pública |
| `status` | VARCHAR(20) | NOT NULL, CHECK (`active`,`inactive`) | `active` | Pública |

**UNIQUE:** (`institution_id`, `campus_id`, `name`).

### `academic_years` y `academic_periods`

| Campo | Tipo | Restricción | Ejemplo | Sensibilidad |
|---|---|---|---|---|
| `academic_years.id` | UUID | PK | `018f...` | — |
| `academic_years.year` | SMALLINT | NOT NULL, UNIQUE por institución | `2027` | Pública |
| `academic_periods.id` | UUID | PK | `018f...` | — |
| `academic_periods.academic_year_id` | UUID | FK `academic_years(id)` | `018f...` | — |
| `academic_periods.name` | VARCHAR(60) | NOT NULL | `Periodo 1` | Pública |
| `academic_periods.start_date` | DATE | NOT NULL | `2027-01-20` | Pública |
| `academic_periods.end_date` | DATE | NOT NULL, CHECK `end_date >= start_date` | `2027-04-15` | Pública |
| `academic_periods.weight_percent` | NUMERIC(5,2) | NOT NULL, CHECK 0–100 | `25.00` | Pública |
| `academic_periods.status` | VARCHAR(20) | NOT NULL, CHECK (`planned`,`open`,`closed`) | `open` | Pública |

**UNIQUE:** (`institution_id`, `academic_year_id`, `name`). La suma de pesos de los periodos de un año debe ser **100 %**.

### `grade_levels`, `groups` y `subjects`

| Campo | Tipo | Restricción | Ejemplo | Sensibilidad |
|---|---|---|---|---|
| `grade_levels.name` | VARCHAR(60) | NOT NULL | `Sexto` | Pública |
| `grade_levels.order_index` | SMALLINT | NOT NULL | `6` | Pública |
| `groups.name` | VARCHAR(40) | NOT NULL | `6-A` | Pública |
| `groups.grade_level_id` | UUID | FK `grade_levels(id)` | `018f...` | — |
| `groups.campus_id` | UUID | FK `campuses(id)` | `018f...` | — |
| `groups.shift_id` | UUID | FK `shifts(id)` | `018f...` | — |
| `groups.academic_year_id` | UUID | FK `academic_years(id)` | `018f...` | — |
| `subjects.name` | VARCHAR(120) | NOT NULL | `Matemáticas` | Pública |
| `subjects.code` | VARCHAR(40) | NOT NULL | `MAT-01` | Pública |

**UNIQUE:** (`institution_id`, `grade_levels.name`), (`institution_id`, `academic_year_id`, `campus_id`, `shift_id`, `groups.name`), (`institution_id`, `subjects.code`).

### `users`, `roles`, `permissions`, `memberships` y puentes RBAC

| Campo | Tipo | Restricción | Ejemplo | Sensibilidad |
|---|---|---|---|---|
| `users.id` | UUID | PK | `018f...` | — |
| `users.email` | CITEXT | NOT NULL, UNIQUE | `docente@demo.edu` | PII |
| `users.password_hash` | TEXT | NOT NULL (Argon2id) | `$argon2id$...` | **Secreto** |
| `users.full_name` | TEXT | NOT NULL | `Ana Pérez` | PII |
| `users.status` | TEXT | NOT NULL, CHECK (`active`,`inactive`,`locked`) | `active` | PII |
| `roles.institution_id` | UUID | PK compuesta, FK `institutions(id)`; NOT NULL (rol por institución) | `018f...` | — |
| `roles.id` | UUID | PK compuesta | `018f...` | — |
| `roles.name` | CITEXT | NOT NULL, UNIQUE (`institution_id`, `name`) | `docente` | Pública |
| `roles.is_system` | BOOLEAN | NOT NULL, DEFAULT false; CHECK `is_system = (system_code IS NOT NULL)` | `true` | Pública |
| `roles.system_code` | TEXT | NULL, UNIQUE (`institution_id`, `system_code`) | `teacher` | Pública |
| `roles.status` | TEXT | NOT NULL, DEFAULT `active`, CHECK (`active`,`inactive`) | `active` | Pública |
| `permissions.code` | TEXT | PK; catálogo global | `attendance.read` | Pública |
| `permissions.description` | TEXT | NOT NULL | `Consultar registros de asistencia` | Pública |
| `permissions.delegable` | BOOLEAN | NOT NULL, DEFAULT false | `true` | Pública |
| `memberships.institution_id` | UUID | PK compuesta, FK `institutions(id)` | `018f...` | — |
| `memberships.id` | UUID | PK compuesta | `018f...` | — |
| `memberships.user_id` | UUID | FK `users(id)` | `018f...` | PII |
| `memberships.status` | TEXT | NOT NULL, CHECK (`active`,`inactive`) | `active` | PII |
| `role_permissions.institution_id`, `role_permissions.role_id` | UUID | PK compuesta, FK `roles(institution_id, id)` | `018f...` | — |
| `role_permissions.permission_code` | TEXT | PK compuesta, FK `permissions.code` | `attendance.read` | Pública |
| `role_permissions.scope` | TEXT | PK compuesta, CHECK (`institution`,`assignment`,`group`,`own`) | `group` | Pública |
| `membership_roles.institution_id`, `membership_roles.membership_id` | UUID | PK compuesta, FK `memberships(institution_id, id)` | `018f...` | PII |
| `membership_roles.role_id` | UUID | PK compuesta, FK `roles(institution_id, id)` | `018f...` | — |

**UNIQUE:** (`memberships.institution_id`, `memberships.user_id`), (`roles.institution_id`, `roles.name`), (`roles.institution_id`, `roles.system_code`). Un usuario puede pertenecer a **varias instituciones** vía membresías; los roles, concesiones y asignaciones son siempre de la institución activa. `role_permissions` y `membership_roles` usan claves primarias compuestas. `roles.scope` del borrador inicial no se implementó: el alcance se guarda por concesión en `role_permissions.scope`. Al desactivar un rol se conservan `role_permissions` y `membership_roles`, pero el rol deja de aportar permisos efectivos.

### `students` y `enrollments`

| Campo | Tipo | Restricción | Ejemplo | Sensibilidad |
|---|---|---|---|---|
| `students.id` | UUID | PK | `018f...` | — |
| `students.external_id` | VARCHAR(60) | NOT NULL | `EST-2027-0001` | PII |
| `students.first_name` | VARCHAR(80) | NOT NULL | `María` | PII |
| `students.last_name` | VARCHAR(80) | NOT NULL | `Gómez` | PII |
| `students.birth_date` | DATE | NULL | `2014-05-12` | PII |
| `students.status` | VARCHAR(20) | NOT NULL, CHECK (`active`,`inactive`,`graduated`) | `active` | PII |
| `enrollments.id` | UUID | PK | `018f...` | — |
| `enrollments.student_id` | UUID | FK `students(id)` | `018f...` | PII |
| `enrollments.group_id` | UUID | FK `groups(id)` | `018f...` | PII |
| `enrollments.academic_year_id` | UUID | FK `academic_years(id)` | `018f...` | — |
| `enrollments.start_date` | DATE | NOT NULL | `2027-01-20` | PII |
| `enrollments.end_date` | DATE | NULL, CHECK `end_date >= start_date` | `NULL` | PII |
| `enrollments.status` | VARCHAR(20) | NOT NULL, CHECK (`active`,`withdrawn`,`completed`) | `active` | PII |

**UNIQUE:** (`institution_id`, `students.external_id`) y (`student_id`, `group_id`, `academic_year_id`). Los cambios de grupo a mitad de periodo se soportan por **vigencia**; los registros confirmados no cambian.

### `teaching_assignments` y `class_sessions`

| Campo | Tipo | Restricción | Ejemplo | Sensibilidad |
|---|---|---|---|---|
| `teaching_assignments.id` | UUID | PK | `018f...` | — |
| `teaching_assignments.teacher_membership_id` | UUID | FK `memberships(id)` | `018f...` | PII |
| `teaching_assignments.group_id` | UUID | FK `groups(id)` | `018f...` | — |
| `teaching_assignments.subject_id` | UUID | FK `subjects(id)` | `018f...` | — |
| `teaching_assignments.academic_year_id` | UUID | FK `academic_years(id)` | `018f...` | — |
| `teaching_assignments.start_date` | DATE | NOT NULL | `2027-01-20` | — |
| `teaching_assignments.end_date` | DATE | NULL | `NULL` | — |
| `teaching_assignments.status` | VARCHAR(20) | NOT NULL, CHECK (`active`,`inactive`) | `active` | — |
| `class_sessions.id` | UUID | PK | `018f...` | — |
| `class_sessions.assignment_id` | UUID | FK `teaching_assignments(id)` | `018f...` | — |
| `class_sessions.session_date` | DATE | NOT NULL | `2027-02-03` | — |
| `class_sessions.block` | SMALLINT | NOT NULL, CHECK `block > 0` | `2` | — |
| `class_sessions.status` | VARCHAR(20) | NOT NULL, CHECK (`scheduled`,`cancelled`,`completed`) | `scheduled` | — |
| `class_sessions.deadline_at` | TIMESTAMPTZ | NULL | `2027-02-03T23:59:59-05:00` | — |
| `class_sessions.cancelled_reason` | TEXT | NULL | `Suspensión por paro` | Negocio |

**UNIQUE:** (`assignment_id`, `session_date`, `block`). Se admiten varias sesiones de la misma materia por día por **bloque**. Una sesión cancelada **se excluye** del cumplimiento.

### `attendance_records`

| Campo | Tipo | Restricción | Ejemplo | Sensibilidad |
|---|---|---|---|---|
| `id` | UUID | PK | `018f...` | — |
| `session_id` | UUID | FK `class_sessions(id)` | `018f...` | — |
| `enrollment_id` | UUID | FK `enrollments(id)` | `018f...` | PII |
| `status` | VARCHAR(20) | NOT NULL, CHECK (`present`,`absent`,`late`,`justified`) | `present` | Académico |
| `note` | TEXT | NULL | `Llegó 10 min tarde` | Académico |
| `confirmed_at` | TIMESTAMPTZ | NULL | `2027-02-03T13:05:00Z` | Auditoría |
| `confirmed_by` | UUID | FK `users(id)`, NULL | `018f...` | Auditoría |

**UNIQUE:** (`session_id`, `enrollment_id`). «Sin registro» no es «ausente». Confirmar exige estado para **todos** los elegibles; reintentar el mismo lote no duplica filas.

### `grade_scales`, `grading_components` y `grade_records`

| Campo | Tipo | Restricción | Ejemplo | Sensibilidad |
|---|---|---|---|---|
| `grade_scales.id` | UUID | PK | `018f...` | — |
| `grade_scales.type` | VARCHAR(20) | NOT NULL, CHECK (`numeric`,`letter`) | `numeric` | Pública |
| `grade_scales.min_value` | NUMERIC(5,2) | NULL si `letter` | `1.00` | Pública |
| `grade_scales.max_value` | NUMERIC(5,2) | NULL si `letter` | `5.00` | Pública |
| `grade_scales.threshold` | NUMERIC(5,2) | NULL si `letter` | `3.00` | Pública |
| `grade_scales.precision` | SMALLINT | NOT NULL, DEFAULT 1 | `1` | Pública |
| `grading_components.id` | UUID | PK | `018f...` | — |
| `grading_components.assignment_id` | UUID | FK `teaching_assignments(id)` | `018f...` | — |
| `grading_components.name` | VARCHAR(80) | NOT NULL | `Examen final` | Pública |
| `grading_components.weight` | NUMERIC(5,2) | NOT NULL, CHECK 0 < weight ≤ 100 | `40.00` | Pública |
| `grading_components.position` | SMALLINT | NOT NULL | `3` | Pública |
| `grade_records.id` | UUID | PK | `018f...` | — |
| `grade_records.component_id` | UUID | FK `grading_components(id)` | `018f...` | — |
| `grade_records.enrollment_id` | UUID | FK `enrollments(id)` | `018f...` | PII |
| `grade_records.value` | NUMERIC(4,2) | NULL | `4.20` | Académico |
| `grade_records.label` | VARCHAR(8) | NULL | `B` | Académico |
| `grade_records.updated_by` | UUID | FK `users(id)` | `018f...` | Auditoría |

**UNIQUE:** (`grading_components.assignment_id`, `grading_components.name`) y (`grade_records.component_id`, `grade_records.enrollment_id`). Los pesos de los componentes de una asignación deben sumar **100 %**. Una nota faltante queda `NULL`; nunca se asume cero. La escala puede ser numérica (por ejemplo 1,0–5,0 o 1–100) o cualitativa (A–F) según la institución.

### `period_closures`, `report_card_revisions` y `report_cards`

| Campo | Tipo | Restricción | Ejemplo | Sensibilidad |
|---|---|---|---|---|
| `period_closures.id` | UUID | PK | `018f...` | — |
| `period_closures.academic_period_id` | UUID | FK `academic_periods(id)` | `018f...` | — |
| `period_closures.status` | VARCHAR(20) | NOT NULL, CHECK (`open`,`closed`,`reopened`) | `closed` | Auditoría |
| `period_closures.version` | INTEGER | NOT NULL, CHECK `version > 0` | `1` | Auditoría |
| `period_closures.closed_by` | UUID | FK `users(id)`, NULL | `018f...` | Auditoría |
| `period_closures.closed_at` | TIMESTAMPTZ | NULL | `2027-04-16T15:00:00Z` | Auditoría |
| `period_closures.reason` | TEXT | NULL | `Reapertura por corrección` | Auditoría |
| `report_card_revisions.id` | UUID | PK | `018f...` | — |
| `report_card_revisions.version` | INTEGER | NOT NULL | `1` | Auditoría |
| `report_card_revisions.status` | VARCHAR(20) | NOT NULL, CHECK (`draft`,`published`,`void`) | `published` | Auditoría |
| `report_cards.id` | UUID | PK | `018f...` | — |
| `report_cards.revision_id` | UUID | FK `report_card_revisions(id)` | `018f...` | — |
| `report_cards.enrollment_id` | UUID | FK `enrollments(id)` | `018f...` | PII |
| `report_cards.file_ref` | TEXT | NOT NULL (objeto privado) | `reports/2027/...pdf` | PII |
| `report_cards.checksum` | CHAR(64) | NOT NULL | `9f2c...` | Auditoría |
| `report_cards.generated_at` | TIMESTAMPTZ | NOT NULL | `2027-04-16T15:10:00Z` | Auditoría |

**UNIQUE:** (`institution_id`, `academic_period_id`, `version`) en cierres y revisiones; (`revision_id`, `enrollment_id`) en boletines. El cierre es **por institución y periodo**. La reapertura exige motivo y auditoría. Reemitir un boletín para la misma combinación debe ser **idempotente** y conservar la revisión anterior.

### `audit_log`

| Campo | Tipo | Restricción | Ejemplo | Sensibilidad |
|---|---|---|---|---|
| `id` | UUID | PK | `018f...` | — |
| `institution_id` | UUID | NULL (acciones globales) | `018f...` | Auditoría |
| `actor_user_id` | UUID | FK `users(id)`, NULL | `018f...` | Auditoría |
| `action` | VARCHAR(80) | NOT NULL | `attendance.confirm` | Auditoría |
| `entity` | VARCHAR(80) | NOT NULL | `attendance_records` | Auditoría |
| `entity_id` | UUID | NULL | `018f...` | Auditoría |
| `result` | VARCHAR(20) | NOT NULL, CHECK (`success`,`denied`,`error`) | `success` | Auditoría |
| `request_id` | VARCHAR(64) | NOT NULL | `req_01HZX...` | Auditoría |
| `metadata` | JSONB | NULL, **sin secretos** | `{"count":32}` | Auditoría |
| `created_at` | TIMESTAMPTZ | NOT NULL, DEFAULT now() | `2027-02-03T13:05:00Z` | Auditoría |

La tabla es **append-only** a nivel de aplicación: no se actualiza ni se elimina.

## Claves y restricciones UNIQUE

| Regla | Tabla | Restricción |
|---|---|---|
| Una asistencia por sesión y matrícula | `attendance_records` | UNIQUE (`session_id`, `enrollment_id`) |
| Un componente por asignación y nombre | `grading_components` | UNIQUE (`assignment_id`, `name`) |
| Una nota por componente y matrícula | `grade_records` | UNIQUE (`component_id`, `enrollment_id`) |
| Una revisión por periodo y versión | `report_card_revisions` | UNIQUE (`institution_id`, `academic_period_id`, `version`) |
| Un boletín por revisión y matrícula | `report_cards` | UNIQUE (`revision_id`, `enrollment_id`) |
| Una sesión por asignación, fecha y bloque | `class_sessions` | UNIQUE (`assignment_id`, `session_date`, `block`) |
| Matrícula única por estudiante, grupo y año | `enrollments` | UNIQUE (`student_id`, `group_id`, `academic_year_id`) |

## Aislamiento multiinstitucional

- Toda tabla institucional lleva `institution_id NOT NULL`.
- Las claves foráneas son **compuestas** con `institution_id`, de modo que un registro no pueda apuntar a un padre de otra institución.
- El `institution_id` de cada operación se **deriva de la sesión**, nunca del navegador.
- Se ejecutan **pruebas negativas A contra B** para cada endpoint, descarga y PDF.
- **RLS (Row Level Security):** **habilitado** como defensa en profundidad; **no sustituye** la autorización de aplicación.

## Estados

| Entidad | Estados |
|---|---|
| Institución / sede / jornada | `active`, `inactive` |
| Usuario | `active`, `inactive`, `locked` |
| Membresía | `active`, `inactive` |
| Estudiante | `active`, `inactive`, `graduated` |
| Matrícula | `active`, `withdrawn`, `completed` |
| Asignación docente | `active`, `inactive` |
| Sesión de clase | `scheduled`, `cancelled`, `completed` |
| Asistencia | `present`, `absent`, `late`, `justified` |
| Periodo | `planned`, `open`, `closed` |
| Cierre | `open`, `closed`, `reopened` |
| Revisión de boletín | `draft`, `published`, `void` |

Se implementan como texto con `CHECK` o enum de PostgreSQL. El texto con `CHECK` facilita migraciones y evita bloquear valores futuros.

## Ciclo de vida del dato

1. **Captura:** formularios y cargas controladas; datos sintéticos en demo.
2. **Validación:** reglas de dominio, tipos, restricciones y permisos.
3. **Operación:** consulta, corrección auditada y cierre.
4. **Consumo:** dashboard, informes CSV y boletines PDF.
5. **Archivo:** revisiones de boletines y registros históricos.
6. **Eliminación autorizada:** desactivación lógica; nunca borrado físico de notas o asistencia confirmadas.

## OLAP y ETL futuro

- **Snowflake** se documenta como almacén analítico futuro (**HT-009 / EDU-41**); **no** forma parte del MVP.
- El ETL se diseña después de estabilizar el OLTP.
- La analítica del MVP usa **agregaciones SQL** sobre PostgreSQL.
- Cualquier adopción de Snowflake requiere **ADR** y validación de costos.

## Migraciones, seed y almacenamiento

- **Alembic**, una migración por release, probada desde una **base vacía**.
- **Seed sintético e idempotente**, con comando explícito.
- Los PDF de boletines se guardan en **objeto privado** o en base con tamaño limitado; **nunca** en disco efímero.
- **Concurrencia:** transacciones y control de versión en notas, asistencia y cierre.
- **Índices:** se diseñan según las consultas reales del dashboard y los listados.
- **Retención:** no hay plazo legal verificado; **no** se borra automáticamente.

## Referencias

- [Estándares y acuerdos de trabajo](/docs/arranque/estandares/)
- [ADR-002 · Base de datos](/docs/arranque/adr-002-base-datos/)
- [Modelo de datos y ciclo de vida](/docs/ingenieria/datos/)
- [Seguridad y privacidad](/docs/ingenieria/seguridad/)
