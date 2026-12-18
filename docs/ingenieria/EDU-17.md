# EDU-17 · Usuarios, membresías y asignación de roles

**Camila Marrugo · Datos · EduCentral**

[Subtarea en Jira](https://danielbd2802.atlassian.net/browse/EDU-17) · [Mi aporte af213bb](https://github.com/EduCentral-Platform/educentral-platform/commit/af213bb) · [PR compartido #17](https://github.com/EduCentral-Platform/educentral-platform/pull/17)

## Qué hice y por qué

Extendí el modelo de identidad que ya existía desde EDU-14. Una persona puede trabajar en distintas instituciones con responsabilidades diferentes. Si se guarda un único rol en la cuenta global, cambiarlo en un colegio afectaría también a los demás. Por eso mantuve tres conceptos separados.

- **Usuario.** Identifica a la persona y conserva su correo y credenciales.
- **Membresía.** Vincula a esa persona con una institución y determina si sigue activa allí.
- **Asignación.** Relaciona la membresía con uno o varios roles de esa misma institución.

Por ejemplo, una docente puede ser administradora en un colegio y docente en otro. Si deja el primero, se inactiva únicamente esa membresía. Su cuenta y su acceso al segundo colegio siguen disponibles. Si alguien intenta retirarle la única administración activa del primero, la base rechaza la operación hasta que exista un reemplazo.

## Qué cambié en el repositorio

Mi commit incluye seis archivos de backend. Los cambios visuales de EDU-16 pertenecen a otros commits del PR compartido. El PR #17 seguía abierto al revisar GitHub. Los tres controles de CI de af213bb pasaron, incluidos Backend, Frontend y Compose.

| Archivo dentro de backend | Intervención |
|---|---|
| migrations/versions/0004_edu17.py | Incorporé la restricción de correo, la vista de consulta, el historial y los mecanismos de protección en PostgreSQL. |
| src/educentral/models/identity.py | Añadí la comprobación de longitud y espacios al modelo User. La unicidad global con CITEXT ya existía. |
| src/educentral/models/membership_history.py | Definí MembershipEvent y AdminGuard para representar los eventos y el control del último administrador. |
| src/educentral/models/__init__.py | Registré estos modelos para que SQLAlchemy y Alembic conozcan las tablas. |
| src/educentral/db/provision_team.py | Implementé una herramienta de consola para validar y registrar al equipo mediante un archivo privado. |
| tests/test_membership_data.py | Escribí pruebas de restricciones, aislamiento, sesiones, historial y carga del equipo. |

## Cómo se protege una baja

1. El servicio establece la institución activa y, si está disponible, el usuario que ejecuta el cambio.
2. PostgreSQL comprueba si la acción puede dejar a una institución sin administrador efectivo. La fila de control de esa institución ordena las operaciones simultáneas. Sin ese bloqueo, dos personas podrían observar que queda otra administradora y desactivar ambas cuentas a la vez.
3. Si se pierde el último administrador, la operación falla. La transacción revierte los cambios, incluidos los eventos o las revocaciones que se hubieran ejecutado.
4. Si la baja es válida, se conserva la membresía, se registra el nuevo estado y se revocan las sesiones afectadas. Al reactivarla se conserva su identidad y se exige iniciar otra sesión.

## Modelo y diccionario

```mermaid
erDiagram
    users ||--o{ memberships : participa
    institutions ||--o{ memberships : contiene
    institutions ||--o{ roles : define
    memberships ||--o{ membership_roles : recibe
    roles ||--o{ membership_roles : asignado
    memberships ||--o{ membership_events : registra
    institutions ||--o| institution_admin_guards : protege
```

| Entidad | Campos y restricciones |
| --- | --- |
| users | id UUID PK. email CITEXT UNIQUE global sin distinción de mayúsculas, 3–254 caracteres sin espacios. La API valida la sintaxis completa. full_name y password_hash obligatorios. status admite active, inactive y locked. |
| memberships | PK (institution_id, id), ambos UUID. FK a institutions y user_id a users. UNIQUE (institution_id, user_id). status active o inactive. Identidad y pertenencia inmutables. Una baja conserva el registro y sus roles. |
| roles | PK (institution_id, id). Nombre y system_code únicos dentro de la institución cuando corresponda. status active o inactive. Solo system_code=admin identifica al administrador del sistema institucional. No inferirlo del nombre visible. |
| membership_roles | PK (institution_id, membership_id, role_id). Dos FK compuestas a memberships y roles. Admite múltiples roles y evita duplicados y referencias cruzadas. created_at conserva la fecha de asignación mientras exista la relación. |
| membership_events | id UUID PK. FK (institution_id, membership_id) al objetivo. status es el estado resultante. occurred_at TIMESTAMPTZ del servidor, db_actor es el usuario de conexión. actor_user_id UUID opcional referencia (institution_id, user_id) del ejecutor. Índice de consulta por institución, membresía y fecha. |
| institution_admin_guards | institution_id UUID PK y FK a institutions. initialized booleano indica si ya hubo un administrador activo. Una fila por institución protegida serializa los cambios concurrentes. Tabla interna sin exposición HTTP. |
| institution_members | Vista limitada al contexto activo. Expone id de membresía, user_id global, full_name, email, status institucional y role_ids UUID[] ordenado, incluso vacío. No devuelve hashes ni tokens. |

La tabla de eventos conserva transiciones de membresía desde la migración. No reconstruye bajas anteriores, cambios globales de cuenta ni la historia completa de cada rol. La baja física de membresías está bloqueada. Los eventos rechazan actualización y eliminación. Un intento fallido revierte los eventos y cualquier revocación asociada.

## Reglas de negocio

1. Buscar por correo global tras recortar espacios. Si la cuenta existe, validar el comprobante de vinculación sin sobrescribir su contraseña. Si la membresía ya existe e ingresó en baja, reactivarla con su mismo id.
2. Contar como administrador únicamente si la cuenta, la membresía y el rol de sistema admin están activos en la misma institución. El alta inicial puede comenzar sin administrador. La migración detecta administradores existentes y protege la institución desde el primero. Las instituciones previas sin administrador requieren aprovisionamiento, no se conceden privilegios automáticamente.
3. Crear o activar al reemplazo antes de retirar al anterior. Los disparadores validan la baja, el bloqueo global, la retirada o reasignación del rol y el cambio de estado o código del rol. La cuenta global se valida en todas sus instituciones. Si falla la regla, PostgreSQL devuelve SQLSTATE 23514, restricción last_admin. Hacer rollback y responder 409 LAST_ADMIN.
4. Cambiar roles con diferencias de conjuntos en una transacción. Conservar los que siguen asignados, insertar los nuevos y retirar los sobrantes. Evitar borrar todos y recrearlos. El servicio debe verificar estado activo, delegación autorizada y permisos. Las FK garantizan pertenencia, no autorización.
5. La baja de membresía revoca las sesiones abiertas en esa institución. Un bloqueo o baja global revoca todas las sesiones de la cuenta. Reactivar no restaura sesiones. La API sigue obligada a validar la sesión en cada solicitud.

## Consulta y trazabilidad

Usar la institución de la sesión autenticada, nunca un identificador libre del navegador. En una misma transacción llamar a set_tenant_context y establecer app.actor_user_id mediante set_config parametrizado con el UUID global de la persona autenticada. El actor debe pertenecer a esa institución. Si falta en una intervención SQL, se conserva db_actor y actor_user_id queda nulo. Para operaciones humanas de la API exigir ambos identificadores antes de escribir.

```sql
BEGIN;
SELECT set_config('app.institution_id', CAST(:institution_id AS text), true);
SELECT id, user_id, full_name, email, status, role_ids
FROM institution_members ORDER BY full_name, id LIMIT 50 OFFSET 0;
SELECT membership_id, status, actor_user_id, db_actor, occurred_at
FROM membership_events
WHERE institution_id = current_setting('app.institution_id')::uuid
ORDER BY occurred_at DESC, id DESC;
ROLLBACK;
```

Usar el UUID de institución de la sesión como parámetro institution_id. La vista no devuelve filas sin contexto. Usar un rol de aplicación sin propiedad de las tablas, superusuario, BYPASSRLS, TRUNCATE ni DDL. Reservar la escritura de guardas y eventos a los disparadores. Las funciones privilegiadas fijan search_path y usan nombres de tabla calificados. La protección de la vista no sustituye la autorización sobre las tablas base de identidad que utiliza el login.

## Contrato para revisión de Backend y Frontend

Rutas relativas a /api/v1. Requerir users.manage de alcance institution y X-CSRF-Token en escrituras. Reutilizar el contrato de frontend/src/features/users/users.api.ts y users.types.ts. El parámetro id de /users identifica una membresía. El estado de la cuenta global no se modifica con DELETE /users/{id}.

| Ruta | Entrada y respuesta esperadas |
| --- | --- |
| GET /users | limit y offset. 200 con items, limit, offset y total del mismo ámbito. |
| GET /users/{id} | 200 con una ficha. Devolver 404 si no pertenece a la institución. |
| POST /users | Alta con email, full_name de 1–160 caracteres e initial_password de 12–256. Vinculación con email y link_token de 32–512. Propuesta de 201 con ficha. Nunca devolver secretos. |
| PATCH /users/{id} | Enviar status active para reactivar. 200 con ficha. |
| DELETE /users/{id} | Baja lógica. 204 sin cuerpo. Si ya estaba inactiva no generar otro evento. |
| PUT /users/{id}/roles | role_ids con 0–100 UUID distintos. 200 con ficha actualizada. |
| GET /roles | Catálogo de EDU-16. Usar id, name y status. Confirmar permiso necesario para el selector. |

Ejemplo de ficha sintética con asignaciones pendientes.

```json
{
  "id": "11111111-0000-4000-8000-000000000101",
  "user_id": "11111111-0000-4000-8000-000000000102",
  "full_name": "Persona de prueba",
  "email": "prueba@example.org",
  "status": "active",
  "role_ids": []
}
```

| Caso | Respuesta propuesta |
| --- | --- |
| Sin sesión, permiso o CSRF | 401 o 403 según autenticación y autorización. |
| Recurso ausente o de otra institución | 404 NOT_FOUND sin filtrar datos de terceros. |
| Duplicado confirmado, SQLSTATE 23505 | 409 DUPLICATE. |
| Restricción last_admin | 409 LAST_ADMIN. Pedir reemplazo antes de repetir. |
| Estado, correo o lista de roles inválidos | 422. Un rol inactivo no debe ofrecerse para una asignación nueva. |

**Andrés.** Revisar permisos, transacciones, validación de link_token, contexto de actor, catálogo de roles y traducción de errores. Confirmar cómo aprovisionar el primer administrador. Reintentar la transacción completa ante fallos transitorios de serialización cuando proceda.

**Alfredo.** Confirmar id frente a user_id, etiquetas Activa e Inactiva, selección múltiple, filtros y mensajes DUPLICATE y LAST_ADMIN. Limpiar el estado al cambiar de institución. El rol mostrado no sustituye el permiso del servidor.

**Coordinación pendiente.** Registrar aquí la fecha, el enlace a la conversación y las decisiones de ambos responsables. La entrega técnica no implica que el equipo haya aceptado el contrato.


## Registro privado del equipo

Preparé la herramienta para una distribución de dos administradores y cuatro docentes. El catálogo incluye Alumno sin asignarlo automáticamente. Los correos y la institución se completan en privado. No se confirmó la creación de cuentas reales ni la entrega de credenciales. El rol Alumno por sí solo tampoco crea una ficha académica.

El validador compara los buzones sin distinguir mayúsculas. Para Gmail también ignora puntos y sufijos con signo + dentro de la ficha para evitar que dos integrantes compartan un buzón. Esa comprobación adicional pertenece al comando de carga. La base de datos aplica sus propias restricciones de correo.

1. Confirmar con cada integrante su correo y preparar un archivo privado equipo.json. Contiene institution_id, la lista members con full_name, email y roles y, solo para creación, new_institution con name y slug. Guardar el archivo fuera del repositorio. No subirlos a Jira, GitHub ni al PR. No escribir contraseñas en el JSON.
2. Desde backend y con DATABASE_URL apuntando a la base autorizada, aplicar la migración, validar la ficha y confirmar el alta. Ajustar la ruta según la carpeta de descarga.

```bash
uv run alembic upgrade head
uv run python -m educentral.db.provision_team "$HOME/Descargas/equipo.json"
uv run python -m educentral.db.provision_team "$HOME/Descargas/equipo.json" --apply
```

La validación sin --apply comprueba el formato y los duplicados sin acceder a la base. No acredita propiedad del buzón. Confirmar las direcciones por un canal de confianza. Usar el mismo JSON para repetir la operación. En una institución nueva se crean dos administradores y cuatro docentes. Alumno queda disponible sin asignaciones. Los permisos de roles de sistema existentes deben coincidir con el catálogo.

La terminal pide una contraseña individual por cuenta nueva, de 12 a 256 caracteres, con confirmación oculta. El servidor almacena un hash Argon2id. Solo un operador autorizado con acceso a la base debe ejecutar este comando. La creación de usuarios, membresías y asignaciones se confirma en una sola transacción. El programa no envía mensajes ni cambia las contraseñas existentes. Si el correo ya existe sin una membresía compatible, interrumpe la operación para que se verifique la vinculación. Repetir la carga añade los roles que faltan sin retirar los anteriores. Retirar roles exige el flujo controlado de gestión de permisos.

| Código | Rol | Permisos en la institución |
| --- | --- | --- |
| admin | Administrador | Gestión institucional, usuarios, roles y permisos de asistencia del catálogo base. |
| teacher | Docente | Lectura institucional. Lectura y escritura de asistencia restringidas al alcance assignment. |
| student | Alumno | Lectura institucional. Sin permisos de gestión ni asistencia. |

Las cuentas se crean con estado active. El rol Docente no asigna automáticamente clases y el rol Alumno no crea una matrícula. La ficha se mantiene fuera del repositorio.


## Cómo reproducir mi entrega

Usar una copia separada del commit af213bb con Python 3.12, uv y DATABASE_URL configurada para una base PostgreSQL descartable. El rol de migración debe poder modificar el esquema. Para probar las políticas de aislamiento usar una cuenta sin privilegios de superusuario ni BYPASSRLS.

```bash
cd backend
uv sync --frozen
uv run alembic upgrade head
uv run alembic current --check-heads
uv run alembic check
uv run pytest -v tests/test_membership_data.py
uv run ruff check .
uv run ruff format --check .
```

EDU-17 no altera seed.py ni requiere cargar usuarios de muestra. Las pruebas específicas crean datos temporales y revierten la transacción. Las pruebas generales de autenticación del repositorio sí invocan el seed de desarrollo. Ejecutarlas únicamente en otra base desechable.

En una base previa, comprobar antes de migrar que no existan correos de menos de 3 o más de 254 caracteres ni con espacios. Corregir conflictos de identidad con autorización. La migración no elimina cuentas ni modifica contraseñas.

```sql
SELECT id FROM users
WHERE char_length(email::text) NOT BETWEEN 3 AND 254 OR email::text ~ '[[:space:]]';
```

Para probar reversión en una base desechable ejecutar `uv run alembic downgrade 0003_edu15` y luego `uv run alembic upgrade head`. El downgrade elimina el historial nuevo, su protección, la vista, las funciones y el control de administradores. No reabre sesiones ni restaura estados. Respaldar los eventos antes de revertir.

## Evidencia

- PostgreSQL 17.12 con rol sin superusuario ni BYPASSRLS. Se probó una base con datos de 0003_edu15 y otra vacía. Revisión final 0004_edu17. Se verificó downgrade y nueva actualización sin diferencias en alembic check.
- En tests/test_membership_data.py pasaron once casos, incluida la carga de seis integrantes dos veces sin duplicación. Se comprobaron correo duplicado con cambio de mayúsculas, espacios, membresías duplicadas, roles repetidos o ajenos, seis vías de pérdida del último administrador, reactivación, aislamiento del historial y revocación de sesiones.
- Suite de backend completa con 38 pruebas aprobadas y sin omisiones. Ruff y formato correctos. Los tres controles remotos de este commit también finalizaron correctamente.
- En una prueba adicional con dos conexiones simultáneas y dos administradores de una institución sintética, una baja confirmó y otra falló con last_admin. Quedaron una cuenta administradora efectiva y un evento confirmado.

### Repetir la comprobación concurrente

En una base desechable, asignar el rol activo admin a dos cuentas activas con membresías activas en la misma institución y sin otros administradores. Abrir dos sesiones SQL con aislamiento READ COMMITTED. En ambas iniciar BEGIN y fijar el mismo app.institution_id con SET LOCAL. Sustituir los parámetros de la siguiente sentencia por UUID distintos de las dos membresías.

```sql
UPDATE memberships SET status='inactive'
WHERE institution_id=current_setting('app.institution_id')::uuid
  AND id=CAST(:membership_id AS uuid);
```

Ejecutar primero en A y dejar la transacción abierta. Ejecutar en B, que espera el bloqueo. Confirmar A con COMMIT. B debe recibir LAST_ADMIN y ejecutar ROLLBACK. Revisar la vista y el historial en una nueva transacción con el contexto institucional establecido.

## Pendiente antes de integrar en main

La migración 0004_edu17 y la revisión 0004_hu006 ya integrada parten de 0003_edu15. Los identificadores son distintos, pero al reunir ambas ramas aparecerían dos revisiones finales de Alembic. Coordinar con Backend cómo unirlas según las bases ya desplegadas. Verificar con `uv run alembic heads` y probar la actualización desde una base vacía y desde la versión actual de main. El CI de la rama por sí solo no prueba esa combinación.

## Resumen para la sustentación

Mi aporte consistió en proteger la relación de cada cuenta con cada institución. Reutilicé la identidad global, reforcé las validaciones de correo y dejé trazabilidad de las bajas. La decisión más importante fue que la base de datos impida perder al último administrador, incluso si dos solicitudes llegan al mismo tiempo. Probé esa situación con dos conexiones y comprobé que solo una baja se confirmara.
