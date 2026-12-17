---
title: "11. Contratos API"
sidebar_label: "Contratos API"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 11*

API REST versionada bajo `/api/v1`; OpenAPI generado por FastAPI y revisado con frontend. La tabla conserva contratos de diseño. Las rutas de roles implementadas se detallan en [EDU-16](#edu-16). La institución se deriva de la sesión activa y se valida en cada solicitud; no confiar en un `institution_id` proporcionado por el navegador.

| Método y ruta | Propósito | Autorización |
|---|---|---|
| GET /auth/csrf | Obtener token previo al ingreso | Público |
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

## EDU-14 · Inicio de sesión desde React {#edu-14}

El formulario está en `/login`. Usa el [contrato EDU-10](/edu10/openapi.yaml) y el cliente HTTP de la aplicación. Todas las rutas de la tabla parten de `/api/v1`.

| Paso | Solicitud | Resultado esperado |
|---|---|---|
| Consultar sesión | `GET /auth/me` | Un 200 recupera el perfil. Un 401 permite iniciar sesión y redirige al login desde el directorio protegido. |
| Preparar el ingreso | `GET /auth/csrf` | Devuelve `csrf_token` y, sin sesión activa, emite la cookie previa. |
| Autenticar | `POST /auth/login` | Envía JSON con `email` y `password`, y el token previo en `X-CSRF-Token`. Un 200 devuelve el perfil y establece la cookie de sesión. |
| Confirmar | `GET /auth/me` | Se comprueba que el navegador conserva la sesión del mismo usuario antes de navegar. |
| Salir | `POST /auth/logout` | Usa el token del perfil en `X-CSRF-Token`. Un 204 revoca la sesión y expira la cookie. El cliente limpia la caché y vuelve al formulario. |

El navegador gestiona la cookie opaca HttpOnly con SameSite=Lax. El cliente usa `credentials: include`. En local se utiliza `educentral_session` y en modo seguro `__Host-session`. La aplicación no guarda la contraseña ni copia la cookie a almacenamiento web.

### Acceso y navegación

La API devuelve `active_institution_id`, `institutions`, `permission_codes` y `effective_grants`. El frontend reutiliza `accessFor` y comprueba que la institución activa pertenezca a las membresías. Para estos dos módulos exige alcance `institution`.

- Con acceso a usuarios (`users.manage`) como único módulo administrativo disponible, abre `/admin/usuarios`.
- Con ambos módulos disponibles, abre `/`, donde se puede entrar al directorio y gestionar roles (`roles.manage`).
- En los demás casos abre el inicio público y muestra solo las acciones autorizadas. La API sigue siendo responsable de autorizar cada operación.

El perfil no identifica los roles asignados ni establece uno preferido. No se selecciona un perfil al ingresar. Si se requieren destinos por rol, producto y backend deben definir la prioridad y cómo comunicarla. Tampoco se elige una institución en ausencia de contexto activo.

### Verificación local

Con la API y datos sintéticos disponibles, ejecuta desde `frontend` con Node 24.

```bash
npm ci
npm run dev
```

Abre http://localhost:5173/login. Vite reenvía `/api` a http://localhost:8000. Para cambiar el destino ejecuta `API_ORIGIN=http://localhost:9000 npm run dev`. Conserva la base predeterminada `VITE_API_BASE_URL=/api/v1` y el mismo origen en el navegador.

1. Abre el directorio sin sesión y verifica la redirección. Prueba una clave incorrecta (401) y corrígela con el teclado.
2. Comprueba la secuencia CSRF, login y confirmación. Recarga y verifica que la sesión persiste.
3. Cierra sesión y comprueba el 204 seguido de un 401 al consultar el perfil.
4. Comprueba también la desconexión, el CSRF inválido (403), los datos inválidos (422), el límite de intentos (429) y los errores del servicio (500) con las pruebas de frontend.

En la revisión de la plataforma `9c5d107`, Chromium confirmó el flujo de autenticación con las cuentas sintéticas de administración y docencia. El directorio devolvió 404 para `GET /users` porque esa versión de FastAPI todavía no registra el recurso.
