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
| GET, POST /assignments | Listar/crear asignaciones | Alcance y permiso |
| PATCH, DELETE /assignments/{id} | Editar/desactivar asignaciones | Administración |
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

Contrato implementado por el [PR #8](https://github.com/EduCentral-Platform/educentral-platform/pull/8). OpenAPI se genera en `/openapi.json` y se consulta en `/docs`, bajo la etiqueta `roles`.

| Petición | Respuesta |
| --- | --- |
| `GET /api/v1/roles` | `200` con roles base y personalizados, activos e inactivos. |
| `GET /api/v1/permissions` | `200` con código, descripción y atributo `delegable`. |
| `POST /api/v1/roles` | `201` con el rol creado. |
| `PUT /api/v1/roles/{role_id}` | `200` con nombre y permisos reemplazados. |
| `POST /api/v1/roles/{role_id}/deactivate` | `200` con estado `inactive`. La solicitud no requiere cuerpo. |

La API obtiene la institución activa de la sesión y requiere `roles.manage` con alcance institucional. Las mutaciones usan la cookie de sesión y el `csrf_token` de `GET /api/v1/auth/me` en la cabecera `X-CSRF-Token`.

Ejemplo sintético para crear o editar un rol:

```json
{
  "name": "Consulta de asistencia",
  "grants": [{ "permission_code": "attendance.read", "scope": "group" }]
}
```

La respuesta agrega `id`, `status` e `is_system`. Los alcances son `institution`, `assignment`, `group` y `own`. Solo se conceden permisos delegables dentro del alcance efectivo del administrador. Los roles base están protegidos. Desactivar un rol conserva sus asignaciones y retira sus permisos efectivos. La asignación a membresías se coordina con HU-002.

| Estado | Situación |
| --- | --- |
| `401` | Sesión inválida o ausente. |
| `403` | Permiso insuficiente, rol base protegido, delegación prohibida o CSRF inválido. |
| `404` | Rol fuera de la institución activa o inexistente. |
| `409` | Nombre duplicado o edición de un rol inactivo. |
| `422` | Datos inválidos o permiso desconocido. |

El catálogo global se consulta en la implementación actual. Queda pendiente confirmar con Datos si se requieren mutaciones globales, y acordar las reglas de reactivación y auditoría. [Evidencia local de autorización y desactivación](/docs/ingenieria/pruebas/#ht-004).
