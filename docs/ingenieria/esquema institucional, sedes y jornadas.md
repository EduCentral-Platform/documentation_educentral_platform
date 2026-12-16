# EDU-15 · Esquema institucional, sedes y jornadas

**Entrega DATA sobre main 7ef1d79.** Incluye modelo SQLAlchemy, migración Alembic, carga demo y pruebas. El contrato HTTP es una propuesta para revisión. Esta entrega no crea endpoints ni pantallas. La rama aislada de HU-006 y EDU-19 tiene otra cadena de migraciones. No aplicar este parche directamente sobre ella.

## Instalación reproducible

Desde una copia limpia de EduCentral-Platform/educentral-platform en la revisión indicada, elegir el ZIP o el parche. El ZIP contiene únicamente los siete archivos de EDU-15 y conserva sus rutas. Si hay cambios locales, comprobar primero la compatibilidad con Git.

```bash
git apply --check ../EDU-15.patch
git apply ../EDU-15.patch
cd backend
uv sync --frozen
# Configurar DATABASE_URL para una base de pruebas vacía antes de migrar
uv run alembic upgrade head
uv run alembic current
uv run alembic check
uv run python -m educentral.db.seed
uv run python -m educentral.db.seed
uv run pytest -v tests/test_organization.py
uv run pytest
uv run ruff check
uv run ruff format --check
```

Usar Python 3.12+, uv y PostgreSQL con citext y btree_gist disponibles para la revisión previa. Ejemplo de URL local para un rol con acceso ya configurado: `postgresql+psycopg://edu15_tester@localhost:55432/edu15`. La prueba de RLS requiere un rol NOSUPERUSER NOBYPASSRLS, incluso si es dueño de las tablas. Si PostgreSQL no responde o el rol omite RLS, revisar los casos marcados como omitidos antes de dar el aislamiento por validado. El seed existente crea cuentas demo y puede actualizar sus credenciales. Ejecutarlo solo en desarrollo o QA.

**Reversión en una base desechable.** Desde 0003_edu15 ejecutar `uv run alembic downgrade 0002_identity_and_auth`. Se eliminan la vista y las tablas de jornadas y sedes con sus datos. Instituciones y marca permanecen. Hacer copia antes de revertir. Para reconstruir, volver a migrar y ejecutar el seed.

## Modelo y pertenencia

```mermaid
erDiagram
    institutions ||--o{ campuses : contiene
    institutions ||--o{ shifts : delimita
    campuses ||--o{ shifts : organiza
```

El modelo de identidad de EDU-14 ya contiene la marca de cada institución. Logo y color se leen juntos desde institution_settings. No se duplica la marca por sede. La vista filtra la institución del contexto de transacción y admite cambios dentro de ese ámbito mediante WITH LOCAL CHECK OPTION.

La migración backend/migrations/versions/0003_edu15.py parte de 0002_identity_and_auth. El modelo nuevo está en backend/src/educentral/models/organization.py y se registra en models/__init__.py. Los datos de db/seed_organization.py se integran en db/seed.py. Las pruebas están en backend/tests/test_organization.py. El SQL conceptual de EDU-10 menciona índices sobre columnas inexistentes como permission_id en sedes. Para reproducir esta entrega utilizar Alembic.

## Diccionario

Los campos son obligatorios salvo los indicados como opcionales. Los tipos y las reglas de institución corresponden a las columnas existentes.

| Tabla | Campo | Tipo | Regla |
| --- | --- | --- | --- |
| Todas | id | UUID | PK generada con gen_random_uuid(). |
| Todas | name | TEXT | Nombre visible. En sedes y jornadas, 1 a 120 caracteres sin espacios exteriores. |
| Todas | status | TEXT | active por defecto o inactive. |
| Todas | created_at, updated_at | TIMESTAMPTZ | now() inicial. Los modelos de sede y jornada actualizan updated_at mediante SQLAlchemy. En SQL directo asignarlo explícitamente. |
| institutions | slug | TEXT | Único global por igualdad exacta. Normalizar a minúsculas en la API. |
| institutions | legal_name | TEXT opcional | Razón social. |
| institutions | nit | TEXT opcional | Único global para valores no nulos. |
| institutions | timezone | TEXT | America/Bogota por defecto. Validar zona IANA en Backend. |
| institutions | primary_color | TEXT opcional | Color hexadecimal #RRGGBB validado con CHECK. |
| institutions | logo_ref | TEXT opcional | Referencia al recurso de marca. Backend debe validar pertenencia del archivo antes de asignarlo. |
| institutions | version | INTEGER | Mayor que cero, inicialmente 1. El contrato propone incremento explícito al editar. |
| campuses, shifts | institution_id | UUID | FK a institutions.id, ON DELETE RESTRICT. |
| campuses | address | TEXT opcional | Hasta 250 caracteres con algún carácter distinto de espacio. Usar null si se desconoce. |
| shifts | campus_id | UUID | FK compuesta con institution_id a la sede de la misma institución. |
| shifts | start_time, end_time | TIME sin zona | Hora local de la institución. Inicio menor que fin y fin anterior a 24:00. |

### Claves, índices y reglas

- Las dos tablas nuevas tienen UNIQUE (institution_id, id), además de la PK. La FK de shifts (institution_id, campus_id) apunta a campuses (institution_id, id) con ON DELETE RESTRICT. Un UUID de sede válido de otra institución no basta.
- uq_campuses_name exige unicidad de (institution_id, lower(name)). uq_shifts_name usa (institution_id, campus_id, lower(name)). La comparación depende de la configuración regional de PostgreSQL. Las bajas conservan el nombre reservado. Se admite repetir una jornada en sedes distintas.
- ix_campuses_catalog cubre (institution_id, status, name). ix_shifts_catalog cubre (institution_id, campus_id, status, start_time). Se eligieron para los filtros y el orden de los catálogos.
- El modelo no impide solapamientos entre jornadas con nombres distintos. La regla propuesta para la UI es ofrecer solo jornadas activas de sedes activas. La base no propaga bajas. Acordar el tratamiento de horarios nocturnos y bajas con dependencias antes de habilitarlos.

## Aislamiento y consulta de referencia

Backend debe derivar institution_id de la sesión autenticada, verificar membresía y permiso y ejecutar set_tenant_context(db, tenant) dentro de cada transacción antes de consultar. La configuración es local a la transacción. No reutilizar instancias ORM entre instituciones ni aceptar el contexto enviado en un cuerpo JSON. La API debe filtrar además por institución.

campuses y shifts usan RLS forzado, con USING y WITH CHECK. Sin contexto no se ven registros. El login necesita consultar varias instituciones, por lo que la tabla original institutions conserva su acceso anterior. Para configuración, usar la vista institution_settings y limitar los permisos directos sobre la tabla base. La vista no bloquea por sí sola las consultas directas de roles privilegiados. No otorgar al cliente acceso SQL ni capacidad para escoger el contexto.

```sql
BEGIN;
SET LOCAL app.institution_id = '11111111-1111-4111-8111-111111111111';
SELECT i.slug, i.primary_color, c.id AS campus_id, c.name AS campus,
       s.name AS shift, s.start_time, s.end_time
FROM institution_settings i
JOIN campuses c ON c.institution_id = i.id
JOIN shifts s ON (s.institution_id,s.campus_id) = (i.id,c.id)
WHERE i.status = 'active' AND c.status = 'active' AND s.status = 'active'
ORDER BY c.name, s.start_time;
ROLLBACK;
```

Repetir con el UUID de Sur. El resultado esperado es dos filas por consulta, sin datos de la otra institución.

## Contrato propuesto para Andrés y Alfredo

Prefijo sugerido `/api/v1`. La sesión define la institución. Las lecturas requieren institution.read y las escrituras institution.manage con alcance institucional y cabecera X-CSRF-Token. Todas las rutas siguientes quedan sujetas a acuerdo.

| Método y ruta | Entrada y respuesta propuestas |
| --- | --- |
| GET /institution | Objeto de configuración con campos de institutions del diccionario. |
| PATCH /institution | Campos editables name, legal_name, nit, timezone, primary_color y logo_ref. Exigir version actual, incrementar y devolver objeto actualizado. |
| GET /campuses?status=active | Objeto con items ordenados por name. Cada sede expone id, name, address y status. |
| POST /campuses y PATCH /campuses/{id} | Alta con name y address opcional. Edición parcial y baja mediante status. |
| GET /shifts?campus_id={uuid}&status=active | Objeto con items ordenados por start_time. Filtrar por sede de la sesión. |
| POST /shifts y PATCH /shifts/{id} | Alta con campus_id, name, start_time y end_time. Edición parcial de nombre, horario o status. |

Ejemplo de entrada para crear una jornada en Norte, en hora local.

```json
{"campus_id":"878df9a0-29c2-54f1-bb76-ee508b4895ad","name":"Vespertina","start_time":"18:30:00","end_time":"21:00:00"}
```

Ejemplo de respuesta del catálogo de sedes de Norte.

```json
{"items":[{"id":"878df9a0-29c2-54f1-bb76-ee508b4895ad","name":"Principal","address":"Calle 10 # 20-30","status":"active"}]}
```

- **Backend.** Responder 200 en lecturas y ediciones, 201 en altas, 401 sin sesión, 403 sin permiso, 404 para recursos inexistentes o ajenos, 409 por duplicidad, dependencia o versión obsoleta y 422 por validación. Reutilizar el formato de errores del proyecto. Validar nombres, zona, color, estado de la sede y horas antes de insertar. No revelar identificadores de otras instituciones.
- **Frontend.** Presentar active como Activa e inactive como Inactiva. Usar UUID como valor y nombre como etiqueta. Al cambiar de institución limpiar marca, sede, jornada y caché anterior. Al cambiar de sede quitar la jornada elegida y recargar su catálogo. Mostrar HH:mm, enviar HH:mm:ss sin conversión UTC. Mostrar marca predeterminada si faltan color o logo.
- **Acuerdos pendientes.** Andrés debe confirmar rutas, permisos, reglas para desactivación, control de versión y acceso a marca. Alfredo debe confirmar nombres de campos, formato horario, estados, filtros y valores nulos. Registrar fecha, decisión y enlace a la conversación aquí. No se ha solicitado ni recibido su aprobación.

## Evidencia de ejecución

PostgreSQL 17.12, rol edu15_tester con rolsuper=false y rolbypassrls=false. Se ejecutaron dos cargas consecutivas, reversión a 0002_identity_and_auth, nueva actualización a 0003_edu15 y otras dos cargas. La reversión mantuvo ambas instituciones. Alembic check no detectó diferencias entre ORM y esquema.

| Institución demo | UUID institucional | Color | UUID de sede Principal |
| --- | --- | --- | --- |
| Colegio Demo Norte | 11111111-1111-4111-8111-111111111111 | #0F4C81 | 878df9a0-29c2-54f1-bb76-ee508b4895ad |
| Colegio Demo Sur | 22222222-2222-4222-8222-222222222222 | #1B6B5A | 96815175-c82b-5528-bfdc-5c01d5b8b1d3 |

Cada sede tiene Mañana de 07:00 a 12:00 y Tarde de 13:00 a 18:00. Los UUID de sede y jornada se derivan de sus padres mediante UUIDv5. La carga repetida omite los UUID existentes y conserva los datos editados.

| Prueba | Resultado observado |
| --- | --- |
| test_catalogs_and_brand | Dos instituciones con los mismos nombres de catálogo, marcas independientes y sin duplicados. Color inválido y slug duplicado rechazados. |
| test_integrity | FK cruzada y borrado de sede referenciada rechazados con 23503. Nombre duplicado con 23505. Nombre vacío, estado y horario inválidos con 23514. Misma jornada permitida en otra sede. |
| test_forced_row_security | Acceso a filas ajenas bloqueado, escrituras rechazadas con 42501 y cero filas sin contexto. |
| Suite completa | 25 pruebas de backend aprobadas, sin omisiones. Ruff y formato correctos. |
