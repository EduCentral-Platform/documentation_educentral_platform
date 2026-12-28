---
title: "10. Modelo de datos y ciclo de vida"
sidebar_label: "Modelo de datos"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 10*

> **Diseño técnico EDU-10 (HT-005):** el modelo físico completo —diagrama ER, diccionario por entidad con PK/FK/UNIQUE/índices, restricciones, contratos API y archivo analítico futuro— está en [Modelo de datos EDU-10](/docs/ingenieria/modelo-datos-edu10/), con el DDL y el OpenAPI descargables. Sus decisiones nuevas (RLS, escala, PDF en BD y nombres de tablas) están marcadas como **propuestas pendientes de aprobación del PO**.

## 10.1 Entidades principales (modelo lógico)

Todas las entidades institucionales tienen `institution_id` salvo catálogos globales e identidad de cuenta. Las relaciones incluyen claves foráneas y, cuando aplique, referencias compuestas por institución e ID para impedir cruces entre tenants. Se usa **UUID v4** para identificadores públicos y **RLS habilitado** como defensa en profundidad; el UUID no sustituye autorización. Fechas con zona horaria coherente (almacenar UTC, mostrar America/Bogota).

| Entidad | Atributos relevantes | Restricciones principales |
|---|---|---|
| institutions | id, name, slug, logo_ref, status | slug único |
| campuses | id, institution_id, name | nombre único por institución |
| shifts | id, institution_id, name | nombre único por institución |
| users | id, email, password_hash, name, status | email único normalizado |
| memberships | id, institution_id, user_id, status | único institución/usuario |
| roles | id, institution_id, name, is_system, system_code, status | nombre único por institución; `system_code` único por institución; `is_system` coherente con `system_code` |
| permissions | code, description, delegable | `code` PK; catálogo global de solo lectura vía API |
| role_permissions | institution_id, role_id, permission_code, scope | único rol/permiso/alcance; alcance `institution`, `assignment`, `group` u `own`; conserva filas al desactivar el rol |
| membership_roles | institution_id, membership_id, role_id | único membresía/rol; referencias compuestas por institución |
| auth_sessions | token_hash, user_id, active_institution_id, csrf_hash, expires_at, revoked_at | hash de token y CSRF de 32 bytes; expiración posterior a creación; revocación |
| students | id, institution_id, external_id, names, status | identificador externo único por institución |
| grades_levels | id, institution_id, name | nombre único por institución |
| academic_groups | id, institution_id, campus_id, shift_id, grade_level_id, name, academic_year | único por sede/jornada/grado/año/nombre |
| subjects | id, institution_id, name | nombre único por institución |
| periods | id, institution_id, academic_year, name, start_at, end_at, status, revision | fechas válidas y transición controlada |
| enrollments | id, institution_id, student_id, group_id, valid_from, valid_to, status | vigencia sin solapamientos incompatibles; historial |
| teaching_assignments | id, institution_id, membership_id, group_id, subject_id, valid_from, valid_to | evitar asignaciones incompatibles; comprobar rol |
| group_directors | institution_id, group_id, membership_id, valid_from, valid_to | vínculo vigente y autorizado |
| class_sessions | id, institution_id, assignment_id, date, block, deadline_at, status | único asignación/fecha/bloque |
| attendance_records | id, institution_id, session_id, enrollment_id, status, updated_by | único sesión/matrícula |
| grading_schemes | id, institution_id, period_id, assignment_id, min_grade, max_grade, pass_grade, decimals | único periodo/asignación; escala válida |
| grading_components | id, institution_id, scheme_id, name, weight, deadline_at | pesos positivos; suma validada en transacción |
| grade_records | id, institution_id, component_id, enrollment_id, value, updated_by | único componente/matrícula; decimal |
| period_revisions | id, institution_id, period_id, revision, closed_at, closed_by | único periodo/revisión |
| bulletin_issues | id, institution_id, period_revision_id, enrollment_id, issued_by, issued_at, file_ref, checksum | único revisión/matrícula para emisión idempotente |
| audit_events | id, institution_id, actor_membership_id, action, entity_type, entity_id, at, request_id, result, metadata_min | append-only lógico, sin secretos |
| import_jobs (S) | id, institution_id, actor_id, checksum, status, counts | idempotencia y reporte de errores |

No almacenar nombres de docentes o estudiantes repetidos en tablas de asistencia o calificaciones. Usar relaciones y agregaciones; conservar versiones documentales y snapshots estrictamente necesarios como excepciones justificadas. Las dependencias funcionales deben revisarse con el ER físico para demostrar 3FN cuando aplique; esta tabla es diseño lógico, no certificación de normalización del esquema aún no construido.

En EDU-16 los roles son por institución: no existe `roles.scope` ni roles globales con `institution_id` nulo. El catálogo `permissions` se identifica por `code` y es global; `role_permissions` guarda `(permission_code, scope)` con alcance `institution`, `assignment`, `group` u `own`; `membership_roles` conserva las asignaciones. La desactivación de un rol es lógica: mantiene `role_permissions` y `membership_roles`, y la consulta de permisos efectivos excluye los roles inactivos. La asignación de roles a membresías corresponde a HU-004 (EDU-17).

En HU-005 (EDU-18) se materializó el catálogo académico canónico de EDU-10 con claves primarias compuestas `(institution_id, id)`: `academic_years`, `academic_periods`, `grade_levels`, `groups` y `subjects`. Todas tienen RLS forzado y referencias compuestas por institución. Los años no se solapan por institución y su rango cubre los periodos; los periodos aplican exclusión GiST por año solo entre registros no inactivos, con `weight_percent` numérico entre 0 y 100 de máximo dos decimales y `version` positiva. Los grupos referencian año, jornada y grado y conservan unicidad por institución, año, jornada y nombre. La migración `0006_edu18` trasladó los grupos provisionales de `student_groups` a `groups` con UUID sintético determinista para las referencias legadas (`1900`, sede, jornada y grado legados) y cambió las claves foráneas de `enrollments` y `enrollment_history` sin perder grupos inactivos ni historial. El detalle está en [HU-005](/docs/ingenieria/HU-005/) y [Contratos API · EDU-18](/docs/ingenieria/api/#edu-18).

## 10.2 Diagrama ER simplificado (núcleo)

```mermaid
erDiagram
    INSTITUTIONS ||--o{ MEMBERSHIPS : contiene
    USERS ||--o{ MEMBERSHIPS : pertenece
    INSTITUTIONS ||--o{ ROLES : configura
    MEMBERSHIPS ||--o{ MEMBERSHIP_ROLES : recibe
    ROLES ||--o{ MEMBERSHIP_ROLES : asigna
    ROLES ||--o{ ROLE_PERMISSIONS : otorga
    PERMISSIONS ||--o{ ROLE_PERMISSIONS : define
    INSTITUTIONS ||--o{ ACADEMIC_GROUPS : organiza
    INSTITUTIONS ||--o{ STUDENTS : registra
    STUDENTS ||--o{ ENROLLMENTS : tiene
    ACADEMIC_GROUPS ||--o{ ENROLLMENTS : agrupa
    MEMBERSHIPS ||--o{ TEACHING_ASSIGNMENTS : imparte
    ACADEMIC_GROUPS ||--o{ TEACHING_ASSIGNMENTS : recibe
    SUBJECTS ||--o{ TEACHING_ASSIGNMENTS : corresponde
    TEACHING_ASSIGNMENTS ||--o{ CLASS_SESSIONS : programa
    CLASS_SESSIONS ||--o{ ATTENDANCE_RECORDS : contiene
    ENROLLMENTS ||--o{ ATTENDANCE_RECORDS : registra
    PERIODS ||--o{ GRADING_SCHEMES : define
    TEACHING_ASSIGNMENTS ||--o{ GRADING_SCHEMES : usa
    GRADING_SCHEMES ||--o{ GRADING_COMPONENTS : contiene
    GRADING_COMPONENTS ||--o{ GRADE_RECORDS : recibe
    ENROLLMENTS ||--o{ GRADE_RECORDS : obtiene
    PERIODS ||--o{ PERIOD_REVISIONS : versiona
    PERIOD_REVISIONS ||--o{ BULLETIN_ISSUES : emite
    ENROLLMENTS ||--o{ BULLETIN_ISSUES : recibe
```

Las tablas de sede, jornada, nivel, auditoría y sesión de autenticación se omiten del diagrama por legibilidad; están incluidas en el diccionario. Entregable final: diagrama ER completo con PK, FK, cardinalidades y restricciones de las migraciones ejecutadas.

## 10.3 Ciclo de vida y analítica

1. Captura: entrada manual o importación autorizada; validación y deduplicación.
2. Operación: PostgreSQL transaccional como fuente de verdad.
3. Consumo: consultas SQL agregadas para dashboard e informes; no duplicar base por prematuridad.
4. Retiro/graduación: matrícula inactiva, historial consultable según permiso y finalidad.
5. Archivo: aplicar política de retención aprobada; copia protegida si procede.
6. Analítica futura: ETL incremental a esquema o base separada, identificadores desidentificados, métricas por periodo y sede, controles de acceso, conciliación de conteos y borrado/retención conforme a política.
7. Eliminación: solo cuando autorizada y compatible con obligaciones de conservación; incluye copias, archivos y proveedores según procedimiento.

No existe plazo legal específico verificado en este documento; no asumir eliminación automática al grado. El MVP no crea un almacén analítico separado.
