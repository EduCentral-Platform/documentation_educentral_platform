---
title: "11. Contratos API"
sidebar_label: "Contratos API"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 11*

API REST versionada bajo `/api/v1`; OpenAPI generado por FastAPI y revisado con frontend. La tabla conserva contratos de diseño. Las rutas de roles implementadas se detallan en [EDU-16](#edu-16). La institución se deriva de la sesión activa y se valida en cada solicitud; no confiar en un `institution_id` proporcionado por el navegador.

| Método y ruta | Propósito | Autorización |
|---|---|---|
| POST /auth/login | Autenticar y crear sesión | Público, limitado por tasa |
| POST /auth/logout | Revocar sesión | Autenticado |
| GET /auth/me | Perfil, institución y permisos efectivos | Autenticado |
| POST /auth/switch-institution | Cambiar contexto de institución | Membresía válida |
| GET, PATCH /institution | Consultar/configurar marca y datos | Permiso institucional |
| POST /institution/logo | Cargar logo PNG/JPEG validado | Admin |
| GET, POST /campuses ; /shifts | Listar/crear sedes y jornadas | Admin/lectura autorizada |
| GET, PATCH, DELETE /campuses/{id} ; /shifts/{id} | Consultar, editar, desactivar | Admin |
| Roles y permisos | Consultar el [contrato implementado de EDU-16](#edu-16) | Gestión roles |
| GET, POST /users | Listar/crear usuarios o membresías | Gestión usuarios |
| GET, PATCH, DELETE /users/{id} | Consultar, editar, desactivar membresía | Gestión usuarios |
| PUT /users/{id}/roles | Asignación múltiple de roles | Gestión usuarios |
| GET, POST /students | Listar/crear estudiantes | Alcance y permiso |
| GET, PATCH, DELETE /students/{id} | Consultar, editar, desactivar | Alcance y permiso |
| GET, POST /enrollments | Listar/crear matrículas | Administración |
| PATCH /enrollments/{id} | Actualizar vigencia/estado | Administración |
| GET, POST /grade-levels ; /groups ; /subjects ; /periods | Catálogos y periodos | Administración |
| GET, PATCH, DELETE /grade-levels/{id} ; /groups/{id} ; /subjects/{id} ; /periods/{id} | CRUD controlado de catálogos | Administración |
| GET, POST /assignments | Listar/crear asignaciones docentes | `assignments.read` (filtrado por alcance) / `assignments.manage` |
| GET, PATCH, DELETE /assignments/{id} | Consultar, actualizar vigencia o desactivar asignación | `assignments.read` / `assignments.manage` |
| GET, POST /class-sessions | Listar/programar sesiones | Alcance y permiso |
| PATCH /class-sessions/{id} | Modificar/cancelar sesión no confirmada | Administración |
| GET /class-sessions/{id}/attendance | Lista vigente y registros | Docente asignado/lectura autorizada |
| PUT /class-sessions/{id}/attendance | Guardar lote de asistencia | Docente asignado, sesión editable |
| POST /class-sessions/{id}/confirm | Confirmar asistencia | Docente asignado |
| POST /class-sessions/{id}/corrections | Corregir con motivo | Rector/coordinador autorizado |
| GET, POST /grading-schemes | Consultar/configurar escala y componentes | Alcance y permiso |
| PATCH /grading-schemes/{id} | Modificar configuración editable | Administración |
| GET, PUT /grading-schemes/{id}/grades | Consultar/guardar notas por lote | Docente asignado o lectura autorizada |
| GET /grading-schemes/{id}/results | Calcular resultados y faltantes | Alcance y permiso |
| POST /periods/{id}/close | Cerrar si cumple reglas | Rector/coordinador |
| POST /periods/{id}/reopen | Reabrir con motivo | Rector/coordinador |
| GET /dashboard/overview | Métricas y pendientes filtrados | Alcance y permiso |
| GET /reports/academic | Informe con filtros y paginación | Alcance y permiso |
| GET /reports/academic/export | CSV autorizado | Exportación + alcance |
| POST /bulletins | Emitir PDF individual idempotente | Permiso y periodo cerrado |
| GET /bulletins/{id}/download | Descargar documento | Permiso y alcance |
| GET /audit-events | Consultar auditoría filtrada | Auditoría autorizada |
| POST /imports/students/preview | Validar CSV (S) | Gestión estudiantes |
| POST /imports/{id}/confirm | Confirmar importación (S) | Gestión estudiantes |
| POST /assistant/query | Consultar IA (M, EDU-35) | Autenticado y scope |
| GET /health | Estado mínimo para despliegue | Público, sin datos internos sensibles |

### Asignaciones docentes {#asignaciones-docentes}

El contrato detallado está en [OpenAPI EDU-10](/edu10/openapi.yaml), sección `assignments`. Es una referencia contractual; no implica que las rutas estén implementadas o disponibles en el backend.

| Método y ruta | Permiso | Entrada y resultado relevante |
|---|---|---|
| `GET /assignments` | `assignments.read` | Paginación `limit`/`offset`; filtros opcionales `group_id`, `subject_id`, `at` (fecha). El servicio filtra filas según alcance autorizado. |
| `POST /assignments` | `assignments.manage` | `teacher_membership_id`, `group_id`, `subject_id`, `start_date` y `end_date` opcional/null; responde `201 Assignment`. Requiere CSRF. |
| `GET /assignments/{id}` | `assignments.read` | Devuelve `Assignment` solo si el recurso está autorizado; el servicio deniega referencias no visibles. |
| `PATCH /assignments/{id}` | `assignments.manage` | `AssignmentPatch` solo permite cambiar `end_date` (fecha o null); responde `200 Assignment`. Requiere CSRF. |
| `DELETE /assignments/{id}` | `assignments.manage` | Desactiva lógicamente la asignación; responde `204`. Requiere CSRF. |

`Assignment` contiene `id`, `teacher_membership_id`, `group_id`, `subject_id`, `start_date`, `end_date` y `status` (`active`/`inactive`). La institución se determina por la sesión, no por un `institution_id` enviado por el cliente. Las referencias deben validarse en el servidor y pertenecer al alcance institucional permitido.

La UI necesita además `GET /groups` y `GET /subjects` con `catalog.read`, y usa `GET /users` para mostrar membresías, contrato que requiere `users.manage`. El contrato actual no especifica un endpoint dedicado para enumerar docentes; por ello el servidor debe validar `teacher_membership_id` al crear. Si el permiso de catálogo o usuarios falta, el frontend no habilita el formulario de alta. No considerar la selección visual ni la ruta del frontend como autorización.

Los errores esperados incluyen `401` sin sesión, `403` sin permiso, `404` para recurso no visible/inexistente, `409` para conflicto de asignación y `422` para entrada inválida; el frontend presenta mensajes seguros y conserva los datos del formulario cuando una mutación falla. La autorización, la consulta filtrada por asignación/dirección vigente y la denegación de acceso por ID ajeno son responsabilidad del backend.

DELETE representa desactivación lógica cuando existen referencias o historial; en periodos cerrados y datos confirmados se rechaza eliminación. Listados con paginación y límites (propuesta: 50 por defecto, 100 máximo), filtros permitidos y orden estable. Respuestas estándar: 200/201/204 según acción, 401 sin sesión, 403 sin permiso, 404 para recurso no visible, 409 conflicto de estado o duplicado, 422 entrada inválida, 429 límite y 500 error interno sin traza expuesta.

Ejemplo de petición `PUT /class-sessions/{id}/attendance`:

```json
{
  "records": [
    {"enrollment_id": "9f20c1b7-2235-4aa2-a698-c09968dfc070", "status": "present"},
    {"enrollment_id": "0c54cb49-28ba-4b16-b7d3-84a180951bb0", "status": "absent"}
  ]
}
```

Ejemplo de error de negocio:

```json
{
  "code": "PERIOD_INCOMPLETE",
  "message": "El periodo tiene calificaciones obligatorias pendientes.",
  "details": {"pending_count": 3},
  "request_id": "req-demo-01"
}
```

Para notas y asistencia usar transacciones y restricciones únicas; ante ediciones concurrentes, agregar comprobación de versión o bloqueo transaccional para evitar pérdida de actualizaciones. Nunca registrar contraseñas o tokens en logs.


## EDU-16 · Roles y permisos {#edu-16}

Contrato implementado en el [PR #8](https://github.com/EduCentral-Platform/educentral-platform/pull/8) y vigente en `main`. Las reglas de negocio están en [Roles, permisos y responsabilidades §6.4](/docs/producto/permisos/#reglas-edu-16). OpenAPI se genera en `/openapi.json` y se consulta en `/docs`, bajo la etiqueta `roles`.

Todas las rutas exigen sesión válida y membresía activa en la institución activa. La API obtiene la institución de la sesión y exige `roles.manage` con alcance `institution`; las mutaciones requieren la cookie de sesión y el `X-CSRF-Token` correspondiente al `csrf_token` devuelto por `GET /api/v1/auth/me` (también se entrega al iniciar sesión o cambiar de institución). El cliente no envía `institution_id`.

| Petición | Respuesta | Uso |
| --- | --- | --- |
| `GET /api/v1/roles` | `200` `RoleView[]` | Lista roles base y personalizados de la institución activa, activos e inactivos, con sus concesiones. |
| `GET /api/v1/permissions` | `200` `PermissionView[]` | Consulta el catálogo global de permisos (`code`, `description`, `delegable`). Es de solo lectura. |
| `POST /api/v1/roles` | `201` `RoleView` | Crea un rol personalizado activo en la institución activa. Cuerpo `RoleInput`. |
| `PUT /api/v1/roles/{role_id}` | `200` `RoleView` | Reemplaza nombre y concesiones de un rol personalizado activo. Cuerpo `RoleInput`. |
| `POST /api/v1/roles/{role_id}/deactivate` | `200` `RoleView` | Desactiva lógicamente un rol personalizado. Sin cuerpo. |

### Esquemas y ejemplo {#edu-16-esquemas}

- `Grant`: `permission_code` (código del catálogo) y `scope` (`institution`, `assignment`, `group` u `own`).
- `RoleInput`: `name` recortado, entre 1 y 120 caracteres, y `grants` como lista de `Grant`.
- `RoleView`: `id`, `name`, `grants`, `is_system` y `status` (`active` o `inactive`).
- `PermissionView`: `code`, `description` y `delegable`.

Ejemplo sintético de alta (`POST /api/v1/roles`) o edición (`PUT /api/v1/roles/{role_id}`):

```json
{
  "name": "Consulta de asistencia",
  "grants": [{ "permission_code": "attendance.read", "scope": "group" }]
}
```

Respuesta `201` o `200`:

```json
{
  "id": "7b0c9c7f-4b2a-4e84-a5e9-0d6a4e8f1c21",
  "name": "Consulta de asistencia",
  "grants": [{ "permission_code": "attendance.read", "scope": "group" }],
  "is_system": false,
  "status": "active"
}
```

Reglas contractuales:

- Solo se conceden permisos existentes, `delegable=true` y cubiertos por los permisos efectivos del actor: mismo par `(permission_code, scope)` o `(permission_code, "institution")`. No se puede delegar un permiso no delegable ni ampliar el alcance.
- Editar o desactivar un rol exige además que el actor pueda delegar todas las concesiones que el rol ya tiene. Los roles base (`is_system=true`) no se editan ni desactivan por API (`403`).
- El nombre es único por institución sin distinguir mayúsculas. `POST /roles` siempre crea un rol personalizado activo; no existe endpoint para crear roles base ni para mutar el catálogo de permisos.
- Desactivar un rol conserva `role_permissions` y `membership_roles`; el rol deja de aportar permisos efectivos. Un rol inactivo no se puede editar (`409 ROLE_INACTIVE`) y desactivarlo de nuevo responde `200`. No hay borrado físico ni reactivación expuestos en este corte.
- La asignación de roles a una membresía corresponde a HU-004 (EDU-17) y no forma parte de estas rutas; el catálogo de `GET /permissions` es el contrato que consume esa interfaz.

| Estado | Código | Situación |
| --- | --- | --- |
| `401` | `AUTH_REQUIRED` | Sesión ausente, inválida, expirada o revocada; membresía o institución activa ya no válida. |
| `403` | `CSRF_INVALID` | Falta `X-CSRF-Token` o no coincide en una mutación. |
| `403` | `ROLE_FORBIDDEN` | Falta `roles.manage` institucional, rol base protegido, permiso no delegable o intento de ampliar alcance / modificar un rol con concesiones fuera del alcance delegable del actor. |
| `404` | `ROLE_NOT_FOUND` | Rol inexistente o perteneciente a otra institución. |
| `409` | `ROLE_CONFLICT` | Nombre duplicado en la institución activa (restricción única PostgreSQL `23505`). |
| `409` | `ROLE_INACTIVE` | Intento de editar un rol inactivo. |
| `422` | `UNKNOWN_PERMISSION` | `permission_code` no existe en el catálogo. |
| `422` | `INVALID_INPUT` | Cuerpo o `scope` inválido, `name` fuera de rango, `role_id` no UUID o campo faltante. |
| `500` | `INTERNAL_ERROR` | Error interno sin traza expuesta; incluye `request_id`. |

Los errores usan el sobre estándar `{code, message, details, request_id}`. Pendientes fuera de este corte: reactivación de roles, auditoría específica de cambios de roles y asignación de roles a membresías (HU-004). La evidencia automatizada está en [CP02](/docs/ingenieria/pruebas/#cp02).
