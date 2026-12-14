---
title: "Modelo de datos EDU-10"
sidebar_label: "Modelo de datos (EDU-10)"
description: "ER PostgreSQL 3FN, diccionario, claves, restricciones, índices, contratos API y diseño analítico futuro de EDU-10 / HT-005."
---

EDU-10 / HT-005 define el modelo PostgreSQL de EduCentral, el contrato HTTP y los límites transaccionales de FastAPI para el MVP. **Propuesta — pendiente de aprobación.** Descargas del diseño [DDL PostgreSQL](/edu10/modelo-oltp.sql) y [contrato OpenAPI](/edu10/openapi.yaml).

## Diagrama ER

```mermaid
erDiagram
    INSTITUTIONS ||--o{ MEMBERSHIPS : contiene
    USERS ||--o{ MEMBERSHIPS : pertenece
    USERS ||--o{ AUTH_SESSIONS : autentica
    MEMBERSHIPS o|--o{ AUTH_SESSIONS : contexto
    INSTITUTIONS ||--o{ ROLES : define
    ROLES ||--o{ ROLE_PERMISSIONS : concede
    PERMISSIONS ||--o{ ROLE_PERMISSIONS : cataloga
    MEMBERSHIPS ||--o{ MEMBERSHIP_ROLES : recibe
    ROLES ||--o{ MEMBERSHIP_ROLES : asigna
    INSTITUTIONS ||--o{ CAMPUSES : tiene
    CAMPUSES ||--o{ SHIFTS : organiza
    SHIFTS ||--o{ GROUPS : programa
    INSTITUTIONS ||--o{ ACADEMIC_YEARS : organiza
    ACADEMIC_YEARS ||--o{ ACADEMIC_PERIODS : divide
    ACADEMIC_YEARS ||--o{ GROUPS : ofrece
    GRADE_LEVELS ||--o{ GROUPS : clasifica
    GROUPS ||--o{ GROUP_DIRECTORS : supervisa
    MEMBERSHIPS ||--o{ GROUP_DIRECTORS : dirige
    INSTITUTIONS ||--o{ STUDENTS : registra
    STUDENTS ||--o{ ENROLLMENTS : matricula
    GROUPS ||--o{ ENROLLMENTS : recibe
    GROUPS ||--o{ TEACHING_ASSIGNMENTS : incluye
    SUBJECTS ||--o{ TEACHING_ASSIGNMENTS : imparte
    MEMBERSHIPS ||--o{ TEACHING_ASSIGNMENTS : ensena
    TEACHING_ASSIGNMENTS ||--o{ CLASS_SESSIONS : programa
    CLASS_SESSIONS ||--o{ ATTENDANCE_RECORDS : registra
    ENROLLMENTS ||--o{ ATTENDANCE_RECORDS : corresponde
    ACADEMIC_PERIODS ||--o{ GRADING_SCHEMES : configura
    TEACHING_ASSIGNMENTS ||--o{ GRADING_SCHEMES : aplica
    GRADE_SCALES ||--o{ GRADING_SCHEMES : escala
    GRADING_SCHEMES ||--|{ GRADING_COMPONENTS : compone
    GRADING_COMPONENTS ||--o{ GRADE_RECORDS : evalua
    ENROLLMENTS ||--o{ GRADE_RECORDS : obtiene
    ACADEMIC_PERIODS ||--o{ PERIOD_REVISIONS : cierra
    PERIOD_REVISIONS ||--o{ BULLETIN_SNAPSHOTS : congela
    ENROLLMENTS ||--o{ BULLETIN_SNAPSHOTS : documenta
    BULLETIN_SNAPSHOTS ||--o| REPORT_CARDS : emite
    INSTITUTIONS o|--o{ AUDIT_LOG : rastrea
    USERS o|--o{ AUDIT_LOG : actua
    MEMBERSHIPS ||--o{ IDEMPOTENCY_KEYS : reintenta
```

## Diccionario por entidad

Las PK institucionales incluyen `institution_id`. Las FK entre entidades institucionales reutilizan ese identificador y referencian la clave completa. Las relaciones del diagrama omiten el componente institucional y varias referencias a actores, que se detallan a continuación.

La columna Índices enumera los índices explícitos del DDL y los GiST de exclusión. PostgreSQL crea los índices de PK y UNIQUE automáticamente.

| Entidad | PK | FK principales | UNIQUE | Índices | Sensibilidad |
|---|---|---|---|---|---|
| `institutions` | `id` | — | `slug`; `nit` | — | Institucional |
| `users` | `id` | — | `email` | — | Personal y credenciales |
| `permissions` | `code` | — | — | — | Configuración |
| `memberships` | `(institution_id, id)` | `institution_id` → `institutions`; `user_id` → `users` | `(institution_id, user_id)` | `memberships_user_idx` | Personal |
| `roles` | `(institution_id, id)` | `institution_id` → `institutions` | `(institution_id, name)`; `(institution_id, system_code)` | — | Configuración |
| `role_permissions` | `(institution_id, role_id, permission_code, scope)` | `(institution_id, role_id)` → `roles`; `permission_code` → `permissions` | — | `role_permissions_code_idx` | Configuración |
| `membership_roles` | `(institution_id, membership_id, role_id)` | `(institution_id, membership_id)` → `memberships`; `(institution_id, role_id)` → `roles` | — | `membership_roles_role_idx` | Configuración |
| `auth_sessions` | `token_hash` | `(active_institution_id, user_id)` → `memberships`; `user_id` → `users` | — | `auth_sessions_live_user_idx`; `auth_sessions_expiry_idx` | Credenciales derivadas |
| `campuses` | `(institution_id, id)` | `institution_id` → `institutions` | `(institution_id, name)` | — | Institucional |
| `shifts` | `(institution_id, id)` | `(institution_id, campus_id)` → `campuses` | `(institution_id, campus_id, name)` | — | Institucional |
| `academic_years` | `(institution_id, id)` | `institution_id` → `institutions` | `(institution_id, year)` | GiST de exclusión | Institucional |
| `academic_periods` | `(institution_id, id)` | `(institution_id, academic_year_id)` → `academic_years` | `(institution_id, academic_year_id, name)` | GiST de exclusión | Institucional |
| `grade_levels` | `(institution_id, id)` | `institution_id` → `institutions` | `(institution_id, name)` | — | Institucional |
| `groups` | `(institution_id, id)` | `(institution_id, academic_year_id)` → `academic_years`; `(institution_id, shift_id)` → `shifts`; `(institution_id, grade_level_id)` → `grade_levels` | `(institution_id, academic_year_id, shift_id, name)` | `groups_shift_idx`; `groups_grade_level_idx` | Institucional |
| `subjects` | `(institution_id, id)` | `institution_id` → `institutions` | `(institution_id, code)` | — | Institucional |
| `students` | `(institution_id, id)` | `institution_id` → `institutions` | `(institution_id, external_id)` | — | Personal de estudiantes |
| `enrollments` | `(institution_id, id)` | `(institution_id, student_id)` → `students`; `(institution_id, group_id)` → `groups` | `(institution_id, student_id, group_id, start_date)` | `enrollments_group_date_idx`; `enrollments_student_idx`; GiST de exclusión | Personal y académica |
| `teaching_assignments` | `(institution_id, id)` | `(institution_id, teacher_membership_id)` → `memberships`; `(institution_id, group_id)` → `groups`; `(institution_id, subject_id)` → `subjects` | `(institution_id, group_id, subject_id, start_date)` | `teaching_assignments_teacher_idx`; `teaching_assignments_subject_idx`; GiST de exclusión | Personal laboral |
| `group_directors` | `(institution_id, group_id, membership_id, start_date)` | `(institution_id, group_id)` → `groups`; `(institution_id, membership_id)` → `memberships` | — | `group_directors_membership_idx`; GiST de exclusión | Personal laboral |
| `class_sessions` | `(institution_id, id)` | `(institution_id, assignment_id)` → `teaching_assignments`; `(institution_id, confirmed_by)` → `memberships` | `(institution_id, assignment_id, session_date, block)` | `class_sessions_due_idx`; `class_sessions_date_idx` | Académica |
| `attendance_records` | `(institution_id, id)` | `(institution_id, session_id)` → `class_sessions`; `(institution_id, enrollment_id)` → `enrollments`; `(institution_id, updated_by)` → `memberships` | `(institution_id, session_id, enrollment_id)` | `attendance_records_enrollment_idx` | Personal y asistencia |
| `grade_scales` | `(institution_id, id)` | `institution_id` → `institutions` | — | — | Configuración académica |
| `grading_schemes` | `(institution_id, id)` | `(institution_id, period_id)` → `academic_periods`; `(institution_id, assignment_id)` → `teaching_assignments`; `(institution_id, scale_id)` → `grade_scales` | `(institution_id, period_id, assignment_id)` | `grading_schemes_assignment_idx`; `grading_schemes_scale_idx` | Académica |
| `grading_components` | `(institution_id, id)` | `(institution_id, scheme_id)` → `grading_schemes` | `(institution_id, scheme_id, name)`; `(institution_id, scheme_id, position)` | — | Académica |
| `grade_records` | `(institution_id, id)` | `(institution_id, component_id)` → `grading_components`; `(institution_id, enrollment_id)` → `enrollments`; `(institution_id, updated_by)` → `memberships` | `(institution_id, component_id, enrollment_id)` | `grade_records_enrollment_idx` | Personal y calificaciones |
| `period_revisions` | `(institution_id, id)` | `(institution_id, period_id)` → `academic_periods`; `(institution_id, closed_by)` → `memberships` | `(institution_id, period_id, revision)` | — | Historial académico |
| `bulletin_snapshots` | `(institution_id, revision_id, enrollment_id)` | `(institution_id, revision_id)` → `period_revisions`; `(institution_id, enrollment_id)` → `enrollments` | — | `bulletin_snapshots_enrollment_idx` | Personal y expediente |
| `report_cards` | `(institution_id, id)` | `(institution_id, revision_id, enrollment_id)` → `bulletin_snapshots`; `(institution_id, issued_by)` → `memberships` | `(institution_id, revision_id, enrollment_id)` | — | Personal y expediente |
| `audit_log` | `id` | `(institution_id, actor_user_id)` → `memberships`; `institution_id` → `institutions`; `actor_user_id` → `users` | — | `audit_log_tenant_time_idx`; `audit_log_request_idx` | Restringida |
| `idempotency_keys` | `(institution_id, actor_membership_id, operation, key)` | `(institution_id, actor_membership_id)` → `memberships` | — | — | Restringida |

### Identidad y trazabilidad

- `institutions` es el tenant. `users` es la identidad global y `memberships` la vincula con cada institución autorizada.
- `membership_roles` y `role_permissions` definen concesiones por membresía, rol, permiso y alcance. `permissions` cataloga qué se puede delegar.
- `auth_sessions` almacena hashes de sesión y CSRF, vencimiento y contexto activo. El contexto puede estar vacío después del inicio de sesión.
- `audit_log` registra actor, acción, entidad, resultado y `request_id`. La referencia a la entidad auditada es polimórfica.
- `idempotency_keys` guarda la huella de la solicitud y el recibo HTTP mínimo por institución, membresía, operación y clave.

### Vínculos académicos y hechos

- `groups` deriva su sede de `shifts`. `enrollments` deriva su año del grupo. Así se evitan copias transitivas de catálogos.
- `enrollments`, `teaching_assignments` y `group_directors` conservan sus intervalos civiles. Un traslado se representa como tramos separados.
- `class_sessions` conserva la confirmación una sola vez por sesión. `attendance_records` conserva el estado individual de cada matrícula.
- `grading_schemes` vincula una asignación con un periodo y una escala. `grading_components` separa los pesos y `grade_records` guarda el valor por matrícula y componente.
- `period_revisions` identifica cada cierre. `bulletin_snapshots` preserva el contenido oficial y `report_cards` registra la emisión con su checksum.

### Fechas y datos sensibles

- Los instantes usan `timestamptz` y se serializan en ISO 8601. Las fechas civiles usan `date`, con extremos incluidos y zona institucional configurable.
- La nota faltante se representa como `NULL`. Los pesos, los valores numéricos y su precisión se validan antes de escribir.
- La auditoría conserva metadatos mínimos. Los informes privados se descargan únicamente con autorización sobre el contenido y se excluyen de conjuntos analíticos.

## Restricciones y reglas de aplicación

| Caso | PostgreSQL | Servicio transaccional |
|---|---|---|
| Aislamiento | FK compuestas, PK/UNIQUE por tenant, roles tenant-locales. | Repositorio recibe contexto de autorización obligatorio, filtra origen, destino y relaciones. Preferir respuestas 404 para ID ajeno o fuera del alcance. |
| Matrícula y asignación | `EXCLUDE USING gist` sobre vigencia. Final obligatorio para una fila retirada, completada o inactiva. | Vigencia dentro del año del grupo y referencias activas al crear. Traslado cierra el tramo anterior. El cambio conserva el historial confirmado y se rechaza si invalidaría datos existentes. Los listados históricos usan fechas, incluso si hoy el estado es inactivo. |
| Periodo y sesión | Orden de fechas, periodos no superpuestos por año, sesión única, estado/confirmación coherentes. | Sesión debe caer en asignación vigente y periodo abierto del año del grupo. Programar fecha/bloque nuevo si la identidad de la sesión cambia y la anterior se debe cancelar. Configurar límites y congelar fechas al tener dependencias. Al abrir, exigir suma de pesos de periodos vigentes del año igual a 100 %. |
| Asistencia | Una fila por sesión/matrícula. Estado válido. | Elegibilidad por grupo y fecha de sesión. Borrador parcial; confirmar exige igualdad entre lista elegible y registros válidos y al menos una matrícula. Fijar población confirmada mediante las filas persistidas. Corrección modifica estados/notas de esa lista con motivo y auditoría, en periodo abierto. |
| Nota | Una por componente/matrícula. Decimal con máximo dos dígitos fraccionarios, sin conversión implícita destructiva. | Esquema y asignación del mismo año que el periodo, vigencias compatibles. Alumno elegible por intersección matrícula/asignación/periodo. Validar escala y precisión de captura. Pesos suman 100 % y existe al menos un componente obligatorio. Proteger configuración desde primera fila de nota. |
| Cierre | Un número por periodo; snapshot, revisión, boletín y escala inmutables por trigger. | Detectar asignaciones con alumnos elegibles sin esquema y notas obligatorias pendientes. Reapertura y nuevo cierre generan una nueva revisión y conservan las anteriores. |
| Roles y auditoría | Claves de puentes, append-only para auditoría. | Catálogo delegable, última administración activa, revocación de sesiones, auditoría de cambios y accesos sensibles con request_id. |

### Límites de la integridad física

Una FK compuesta comprueba pertenencia institucional. La API comprueba además que la cuenta y la membresía estén activas, que el permiso cubra la operación y que cada referencia caiga dentro del alcance autorizado.

La suma de pesos, las matrículas elegibles, el cruce de vigencias y las transiciones que afectan varias tablas se validan en la unidad de trabajo. Las restricciones físicas sirven también como última comprobación cuando dos peticiones compiten por la misma clave.

### Vigencias y estados

- Al trasladar una matrícula se cierra el tramo anterior y se abre el siguiente en una transacción.
- Los cambios que invalidarían hechos confirmados se rechazan. Borradores obsoletos se reconcilian con auditoría y nueva versión.
- Las sesiones canceladas quedan fuera del cálculo de cumplimiento. Una matrícula sin asistencia registrada conserva estado faltante.
- Una corrección de asistencia confirmada exige permiso, motivo y un periodo editable. El cierre y la reapertura conservan sus referencias históricas.
- Los disparadores bloquean la actualización y eliminación de revisiones, snapshots, emisiones y auditoría. El usuario de la aplicación requiere privilegios distintos de los del migrador.

## Contratos API

La especificación [OpenAPI 3.1](/edu10/openapi.yaml) cubre 57 rutas y 102 operaciones. La API usa `/api/v1`, excepto el diagnóstico `GET /health` en la raíz. Los campos JSON usan `snake_case`.

### Sesión y autorización

- Cookie opaca `__Host-session` con `Secure`, `HttpOnly` y `SameSite`. El contexto institucional se resuelve del lado servidor.
- `GET /auth/csrf` entrega el token de inicio. Las escrituras exigen `X-CSRF-Token`. Cambiar de institución rota la sesión y el token.
- Cada operación declara `x-permission` y `x-scope`. Los permisos cubren institución, asignación, grupo o acceso propio según la concesión.
- Las descargas y exportaciones aplican los mismos filtros que las consultas. La exportación CSV requiere permiso específico y auditoría.
- El asistente aplica permisos sobre las fuentes y transmite al proveedor documentación revisada o agregados autorizados y minimizados.

### Paginación y errores

Paginación por `offset` y `limit` de **50** por defecto y **100** como máximo, con orden determinista y filtrado previo a la paginación. Los errores siguen el formato `{code, message, details, request_id}`.

| Estado | Uso |
|---|---|
| 401 | Sesión ausente o credencial inválida. |
| 403 | Operación denegada por permiso, contexto o CSRF. |
| 404 | Recurso inexistente o fuera del conjunto visible. |
| 409 | Conflicto de unicidad, estado, versión, vigencia o idempotencia. |
| 422 | Entrada inválida o regla de negocio incumplida. |
| 429 | Límite temporal de solicitudes. |
| 500 | Error interno con identificador de correlación. |
| 503 | Indisponibilidad temporal del asistente. |

Los detalles de error que incluyen identificadores o resultados se devuelven después de validar el alcance. Los registros técnicos usan `request_id` para correlacionar resultados sin reproducir credenciales.

## Arquitectura y transacciones

Monolito modular FastAPI y SPA del mismo origen. La arquitectura se apoya en ADR-001. El diseño del esquema y sus enmiendas se revisa bajo ADR-002.

### Capas

| Capa | Responsabilidad |
|---|---|
| Router FastAPI | HTTP, sesión, inyección de dependencias, validación y mapeo de errores. |
| Aplicación | Casos de uso, autorización de recursos y unidad de trabajo. |
| Dominio | Vigencias, transiciones, elegibilidad, cálculo y cierre. |
| Persistencia | Repositorios SQLAlchemy, PostgreSQL y migraciones Alembic en la implementación. |
| Adaptadores | Render privado de PDF, marca versionada y asistente EDU-35. |

Las reglas académicas se prueban fuera de HTTP. Los repositorios reciben explícitamente el contexto institucional y participan en la transacción del caso de uso.

### Unidad de trabajo y concurrencia

- Iniciar las escrituras con `READ COMMITTED` y un bloqueo de la fila de la institución antes de validar datos compartidos. Las operaciones globales toman los bloqueos de instituciones en orden determinista.
- Comparar `expected_version` bajo el bloqueo cuando se edita un agregado versionado. Captura y cierre comparten el mismo orden de bloqueos.
- Confirmar cambios, auditoría de éxito y recibo idempotente juntos. Si la escritura revierte, registrar rechazos sensibles en una transacción separada con contexto verificado.
- En lecturas de varios pasos, usar una instantánea coherente. En agregados, filtrar por los permisos antes de calcular los indicadores.
- Evaluar contención y rendimiento en las pruebas de concurrencia del Sprint 2.

### Casos de uso y reintentos

| Flujo | Operación atómica |
|---|---|
| Borrador y confirmación | Validar el lote completo, actualizar las filas, incrementar versión y guardar el recibo. Confirmar exige cobertura de la lista elegible. |
| Corrección de asistencia | Revalidar permiso, estado y versión, actualizar solo la población confirmada y auditar el motivo. |
| Registro de notas | Validar escala, vigencia y condición editable antes de guardar. Conservar faltantes como `NULL`. |
| Cierre y reapertura | Rechazar cierre incompleto, fijar revisión y snapshots en la misma transacción. Auditar reapertura y conservar revisiones previas. |
| Emisión de boletín | Renderizar desde snapshot inmutable, luego revalidar acceso y revisión bajo bloqueo. Persistir emisión y auditoría juntas. |

`Idempotency-Key` protege captura, confirmación y corrección de asistencia, cierre y reapertura. Una clave repetida con la misma huella devuelve el recibo tras comprobar autorización. Una huella distinta devuelve 409. La emisión de boletín usa la clave natural revisión y matrícula.

## Indicadores del MVP

| Indicador | Cálculo dentro del alcance |
|---|---|
| Asistencia estudiantil | Presente + tardanza / registros elegibles confirmados. Mostrar justificadas aparte e incluirlas provisionalmente en el denominador. |
| Cumplimiento de asistencia | Sesiones confirmadas entre sesiones esperadas vencidas no canceladas, por `deadline_at <= as_of`. Una sesión sin plazo se informa separadamente. Ocho de diez → 80 %. |
| Cumplimiento de notas | Pares matrícula/componente exigibles por cobertura y vencimiento con nota válida / pares exigibles. Las notas opcionales solo cuentan cuando el PO las configure como exigibles para este indicador. |
| Cobertura de boletines | PDF emitidos para la revisión vigente / snapshots elegibles de periodos cerrados filtrados. |

Usar `percent: null` para denominador cero, `as_of` para fecha de cálculo y mostrar N/D en la interfaz. Aplicar filtros por institución, sede, jornada, grupo y periodo antes de agregar. Un cumplimiento operativo se calcula a partir de sesiones efectivamente programadas. El historial oficial sale del snapshot de cierre. Los informes operativos pueden mostrar pendientes en periodos abiertos.

## Archivo analítico futuro

**HT-009 / EDU-41** propone Snowflake para una etapa posterior. Los informes del MVP usan agregaciones SQL en PostgreSQL, que conserva la autoridad transaccional y los documentos oficiales.

### Grano del conjunto previsto

| Elemento | Grano |
|---|---|
| Dimensiones | Institución, calendario, periodo, sede, jornada, grupo y materia. Historial de catálogos con vigencias cuando afecte comparabilidad. |
| Sesión esperada | Una sesión con confirmación, cancelación y plazo para conservar el denominador. |
| Asistencia | Un registro confirmado por sesión y matrícula seudonimizada. |
| Calificación | Una matrícula seudonimizada por componente y periodo. Mantener por separado los resultados oficiales por revisión. |
| Emisión | Un boletín por matrícula seudonimizada y revisión, sin PDF ni ruta. |

### Carga y protección de datos

- Hacer un backfill consistente por institución y fecha de corte y continuar por CDC con posición de commit.
- Cargar de forma idempotente por clave de origen. Publicar el avance tras reconciliar conteos y numeradores y denominadores por institución y periodo.
- Excluir nombres, identificadores externos, fechas de nacimiento, notas libres, credenciales y expedientes.
- Seudonimizar con claves separadas por institución. Antes de transferir datos reales, revisar región, retención, costos, permisos y obligaciones aplicables.

## Decisiones pendientes

### RLS y ADR-002

**Propuesta — pendiente de aprobación del PO.** Enmendar ADR-002 para sustituir la decisión registrada el 2026-12-14 de «RLS habilitado» por «RLS en evaluación, con activación sujeta a un diseño de roles, contexto transaccional y pruebas». El DDL descargable corresponde únicamente a esa propuesta y contiene cero políticas RLS. Las FK compuestas preservan pertenencia y la aplicación aplica alcance. El equipo mantiene vigente la decisión registrada hasta que el PO apruebe la enmienda; si la rechaza, se debe entregar DDL con políticas por `app.institution_id` y repetir la verificación antes del cierre.

Criterio para reconsiderar la activación en un ADR posterior. Demostrar aislamiento con el rol de aplicación, solicitudes concurrentes y conexiones reutilizadas, incluidas operaciones globales explícitamente autorizadas.

### Ratificaciones de producto

- **Escala numérica — Propuesta — pendiente de aprobación del PO.** Usar escala numérica en el MVP. La escala A–F del diccionario actual requiere una decisión explícita de alcance.
- **Componentes opcionales — Propuesta — pendiente de aprobación del PO.** Reponderar por el peso efectivamente calificado cuando falte un opcional y estén completos los obligatorios.
- **Traslado de grupo — Propuesta — pendiente de aprobación del PO.** Definir si la emisión oficial se consolida por estudiante tras un traslado. El prototipo del esquema conserva datos y emisiones por matrícula, como paso previo a esta ratificación.
- **Asistencia y cierre — Propuesta — pendiente de aprobación del PO.** Tratar los pendientes de asistencia como indicador separado del cierre del periodo. Confirmar si el cierre debe bloquearse por ese motivo.

### Almacenamiento de PDF

**Propuesta — pendiente de aprobación del PO.** Conservar el PDF como `bytea` con tope de 5 MiB por emisión. Validar volumen, restauración y tiempos de respaldo antes de ratificar la decisión.

### Nombres de tablas y diccionario

**Propuesta — pendiente de aprobación del PO.** Adoptar `period_revisions`, `bulletin_snapshots` y `grading_schemes` mediante enmienda. Si se aprueba, actualizar en un PR posterior el diccionario de HT-000 como única fuente de verdad.
