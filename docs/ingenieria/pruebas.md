---
title: "16. Pruebas y aceptación"
sidebar_label: "Pruebas y aceptación"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 16*

## 16.1 Estrategia

Unitarias: cálculo, validaciones, permisos y transiciones. Integración: API + PostgreSQL real de pruebas, restricciones y transacciones. UI: validaciones, estados y navegación. E2E: Playwright o escenario manual repetible del flujo principal. Seguridad: accesos cruzados, roles y exportación; rendimiento: medición con dataset sintético. Evidencias: ID, fecha, ambiente, datos, esperado, observado, estado, captura/log sanitizado, PR de corrección si falla.

### EDU-99 · Pruebas de interfaz con Playwright {#edu99}

El [PR #28](https://github.com/EduCentral-Platform/educentral-platform/pull/28) añade recorridos de navegador con datos sintéticos. El 2026-12-24 pasaron los tres recorridos a 360 y 1280 px. También pasaron los scripts de roles y asistencia. Las respuestas HTTP se interceptaron en el navegador. La persistencia, la auditoría y el aislamiento del servidor requieren pruebas de integración independientes.

#### Repetir los recorridos

Usa dos directorios de trabajo del repositorio de código para mantener los scripts disponibles al cambiar la versión de la aplicación. En el primero selecciona la rama de la tabla, usa Node.js 24 y ejecuta `npm ci` y `npm run dev` desde `frontend/`. Reinicia Vite al cambiar de rama.

En el segundo directorio selecciona `feat/EDU-99-interface-e2e`. Desde su raíz, con Python y Playwright para Python disponibles, ejecuta la orden de cada fila. Usa una URL local. Si Chrome no está instalado, define `EDU_CHROME` con la ruta al ejecutable de Chromium.

```bash
export EDU_URL=http://127.0.0.1:5173
```

| Rama que sirve Vite | Orden desde el directorio de pruebas | Resultado observado |
|---|---|---|
| `main` | `python frontend/e2e/interface.py login` | Rechazo inicial, reintento y acceso al directorio. |
| `main` | `python frontend/e2e/roles.py` | Creación, asignación y desactivación de roles. |
| `main` | `python frontend/e2e/attendance.py` | CP08 a CP10 con lista incompleta, confirmación y corrección. |
| `feat/EDU-56-academic-configuration` | `python frontend/e2e/interface.py catalog` | Rechazo del alta de grado sin nombre. |
| `feat/EDU-81-grades` | `python frontend/e2e/interface.py grades` | Rechazo del valor fuera de escala y guardado de cero desde una celda vacía. |

En cada recorrido de `interface.py` se vuelve a cargar la vista con una segunda institución sin permisos. Se comprueba el rechazo y la ausencia de datos del primer directorio. El dashboard sigue pendiente de prueba por falta de una vista integrada.

#### Evidencias adicionales de los borradores

Estas comprobaciones se realizaron por separado con Chromium y HTTP simulado. Para reproducirlas usa las [rutas y ramas de frontend](/docs/ingenieria/experiencia/#rutas-frontend).

| Caso | Resultado observado | Comprobación pendiente con API real |
|---|---|---|
| CP07 · Sesiones | Alta, filtro de vencidas y cancelación. La opción larga de asignación cabe a 360 px tras `ae1d902`. | Duplicados y vigencia de la asignación. |
| CP15–17 · Periodos | El intento de cierre informó tres pendientes. Después se simuló un cierre válido y una reapertura con motivo. | Bloqueo de edición docente, auditoría y nueva revisión. |
| CP20 · Informes | La solicitud CSV conservó el grupo seleccionado y omitió la paginación. | Contenido, protección contra fórmulas, alcance y auditoría. |
| CP31 · Agenda | Se mantuvo la advertencia de cruce de docente al filtrar por grupo. | Cobertura de horarios y permisos reales. |
| CP33 · Boletines | Se comprobó el progreso y la descarga simulada. Vitest cubrió duplicados, conflictos parciales y pérdida de autorización. | Elegibilidad, contenido del PDF y protección entre instituciones. |

Para consultar los resultados de CI y el bloqueo de Docker, revisa el [seguimiento del corte](/docs/plan/seguimiento/#frontend-20261224). Para preparar capturas, sigue el [recorrido de contingencia](/docs/entrega/sustentacion/#edu117).

## 16.2 Matriz inicial de casos

La tabla describe el resultado esperado. Las verificaciones parciales y los resultados observados se registran debajo.

| ID | HU/Req | Escenario | Resultado esperado |
|---|---|---|---|
| CP01 | HU-001 | Credencial válida e inválida; logout | Sesión válida; errores genéricos; sesión revocada. Ver [verificaciones parciales de la interfaz](/docs/ingenieria/experiencia/#login). |
| CP02 | HU-003 | Crear rol personalizado y asignar dos roles | Permisos delegables efectivos sin escalamiento |
| CP03 | HU-004 | Desactivar usuario / último admin | Usuario sin acceso; último admin protegido. Ver [verificación parcial](#cp03). |
| CP04 | HU-005/006 | CRUD y referencia inválida | Datos válidos persisten, inválidos se rechazan |
| CP05 | HU-007 | CRUD de asignación; docente consulta otro grupo; acceso por ID ajeno | Mutaciones válidas persisten; cursos filtrados y recurso ajeno denegado sin exponer datos. Ver [verificación parcial](#cp05). |
| CP06 | HT-003 | Usuario institución A accede a estudiante B por ID | Denegado, sin lectura ni mutación |
| CP07 | HU-008/009 | Dos sesiones en día y reenvío de lote | Bloques válidos; cero duplicados |
| CP08 | HU-010 | Confirmación con estudiante sin estado | Rechazo; borrador preservado |
| CP09 | HU-010 | Confirmar completo y editar sin permiso | Confirma; edición posterior denegada |
| CP10 | HU-010 | Corrección autorizada con motivo | Cambio válido y evento auditado |
| CP11 | HU-011 | Pesos 40+50 y escala invertida | Rechazo; configuración previa intacta |
| CP12 | HU-012 | Nota fuera de rango y grupo ajeno | Rechazo sin mutación |
| CP13 | HU-013 | 4,0 × 40% + 3,0 × 60% | 3,4 según precisión |
| CP14 | HU-013 | Componente obligatorio faltante | Incompleto, no tratado como cero |
| CP15 | HU-014 | Cierre con faltantes | Permanece abierto y muestra pendientes |
| CP16 | HU-014 | Cierre completo y edición docente | Cierre válido; edición denegada |
| CP17 | HU-014 | Reapertura sin motivo/con motivo; recierre | Rechazo sin motivo; autorizado y auditado; nueva revisión |
| CP18 | HU-015 | Completar una sesión pendiente | Indicador cambia conforme al denominador |
| CP19 | HU-015 | Sin registros esperados | N/D, no porcentaje engañoso |
| CP20 | HU-016 | Exportación por docente | Solo sus asignaciones, auditoría y CSV correcto |
| CP21 | HU-017 | Emitir PDF en periodo cerrado | PDF con logo, datos, notas calculadas y revisión correctos |
| CP22 | HU-017 | Emitir antes de cierre o descargar de otro tenant | Denegado |
| CP23 | HU-017 | Recierre tras corrección | Versión anterior protegida, nueva versión coherente |
| CP24 | RNF04 | CSRF, sesión expirada y login repetido | Escrituras sin token válido rechazadas, expiración y límite |
| CP25 | RNF06 | Dos solicitudes concurrentes de nota/cierre | No hay cambios silenciosos tras cierre ni duplicados |
| CP26 | RNF01/12 | Asistencia a 360 px y teclado | Flujo usable, estados visibles y foco adecuado |
| CP27 | HT-004 | Reinicio cloud y acceso desde otra red | URL operativa, datos persisten |
| CP28 | RNF10 | Restaurar respaldo sintético | Datos y relaciones esperados recuperados |
| CP29 | RNF02 | 500 estudiantes y 10 usuarios concurrentes | Medir p95 y PDF, documentar resultado y desviación |
| CP30 | HU-018 (S) | CSV inválido y reimportación | Errores claros, sin duplicados ni cambios parciales |
| CP31 | HU-019 (S) | Conflicto de horario | Conflicto detectado |
| CP32 | HU-020 (S) | FAQ, métrica, dato ajeno, prompt malicioso y caída | Fuente, scope, rechazo y fallback correcto |
| CP33 | HU-021 (S) | Lote de boletines | Archivos correctos, protegidos y fallos identificados |
| CP34 | Flujo E2E | Login → configuración → estudiante → asistencia → nota → cierre → informe/boletín | Flujo completo persistido y auditado |

### CP02 · Roles y permisos {#cp02}

**Verificación del 2026-12-17.** Contrato y reglas revisados en [Contratos API · EDU-16](/docs/ingenieria/api/#edu-16) y [Roles, permisos y responsabilidades §6.4](/docs/producto/permisos/#reglas-edu-16), alineados con Backend y Frontend. La ejecución se hizo sobre `origin/main` (`9c5d107`) con PostgreSQL 16 y el contenedor de la API de Compose; la migración aplicada quedó en `0003_edu15 (head)`.

| Comprobación | Comando o prueba | Resultado |
| --- | --- | --- |
| Migración y esquema | `docker compose exec -T api alembic current --check-heads` | `0003_edu15 (head)`. |
| Calidad backend | `ruff check .` y `ruff format --check .` | Sin errores; 45 archivos ya formateados. |
| Suite backend | `docker compose exec -T api pytest -o addopts='' -ra -q` | 26 aprobadas, 1 omitida (`test_organization.py`, RLS con rol no superusuario; no pertenece a EDU-16). |
| Pruebas de roles | `pytest -o addopts='' -v tests/test_roles_policy.py tests/test_auth_postgres_integration.py` | 7 aprobadas. |

Cobertura automatizada de EDU-16:

- `test_roles_policy.py`: delegación con el mismo alcance; rechazo (`403`) de alcance más amplio o permiso no delegable; rechazo (`422 UNKNOWN_PERMISSION`) de permiso inexistente; rechazo (`403 ROLE_FORBIDDEN`) al intentar modificar un rol base.
- `test_admin_manages_custom_roles_in_active_institution`: `401` sin sesión en roles y catálogo; catálogo con `attendance.read` delegable y `roles.manage` no delegable; `403` sin CSRF; alta `201` de rol personalizado activo; nombre duplicado `409`; intento de conceder `roles.manage` `403`; `PUT` y desactivación de rol base `403` con el rol sin cambios; edición `200`; rol de otra institución `404` en edición y desactivación; permisos efectivos de dos roles asignados incluyen la unión esperada sin `roles.manage`; desactivación `200` conserva `role_permissions` y `membership_roles`, devuelve `grants` y excluye el rol de los permisos efectivos; segunda desactivación `200`; edición de rol inactivo `409 ROLE_INACTIVE`.

La asignación de dos roles se preparó insertando `membership_roles` en la prueba de integración, porque la ruta de asignación de membresías corresponde a HU-004. El recorrido autenticado en navegador sobre la pantalla de roles sigue pendiente como evidencia E2E de interfaz; la autorización, el aislamiento y la protección de roles base quedaron verificados en backend.

### CP03 · Gestión de usuarios institucionales {#cp03}

**Verificación parcial del frontend · 2026-12-15.** En la rama local `feat/EDU-17-institution-users` pasaron las 29 pruebas de Vitest del frontend, incluidas 15 del módulo de usuarios. También pasaron ESLint, Prettier y la compilación de TypeScript y Vite.

En Chrome se comprobó el [directorio de usuarios](/docs/ingenieria/experiencia/#usuarios) a 320, 390, 800 y 1360 px. El servicio local devolvió 500 al verificar la sesión. La interfaz mantuvo la ruta y ofreció reintentar. Para comprobar los demás escenarios se interceptaron las respuestas en el navegador con datos sintéticos.

| Escenario | Evidencia del frontend |
|---|---|
| Sesión y permisos | Redirección ante 401, acceso restringido ante 403 y ausencia de consultas al directorio sin permiso. |
| Alta y vinculación | Validación de campos, lista vacía y envío de los datos correspondientes a cada modalidad. Vitest comprobó el mensaje para `DUPLICATE`. |
| Roles y estado | Asignación de roles, omisión del catálogo sin permiso, confirmación de desactivación y reactivación. |
| Último administrador | Ante `LAST_ADMIN`, la ficha pide asignar otro administrador y no anuncia una desactivación exitosa. |

**Para cerrar CP03**, repetir con sesiones reales de prueba en dos instituciones. Verificar que la desactivación invalida el acceso a la institución afectada, que no modifica la otra membresía y que el servidor impide retirar al último administrador tanto por desactivación como por cambio de roles. Comprobar la persistencia después de recargar.

### CP05 · Asignaciones docentes {#cp05}

**Verificación parcial del frontend · 2026-12-16.** En `educentral-platform`, rama `feat/EDU-20-teacher-assignments`, commit `167a744`, pasaron `tsc --noEmit`, ESLint, Vitest (34 pruebas), Prettier y el build de Vite. Las pruebas añadidas validan filtros, esquemas de fechas/identificadores, métodos y rutas CRUD según OpenAPI, cookies/CSRF y presentación segura de errores 403/404. La interfaz incluye lista paginada, filtros por grupo/materia/fecha, alta, detalle, cambio de vigencia y desactivación confirmada.

Estas pruebas no demuestran persistencia ni autorización de servidor. El checkout backend revisado no registra rutas `/assignments`; no se pudo ejecutar una integración real ni confirmar disponibilidad de grupos, materias y membresías en servicio. El 2026-12-24, Chromium detectó un error al montar la página que los tests del cliente HTTP no cubrían. El [PR #30](https://github.com/EduCentral-Platform/educentral-platform/pull/30) conserva la validación de fechas con `safeExtend` y prueba el acceso de solo lectura. El formulario mostró un conflicto HTTP 409 simulado a 360 y 1280 px.

| Criterio | Evidencia frontend | Verificación pendiente |
|---|---|---|
| CRUD de asignaciones | Cliente usa `GET/POST /assignments`, `GET/PATCH/DELETE /assignments/{id}` y contratos documentados; formulario actualiza únicamente `end_date`, campo editable del `AssignmentPatch`. | Persistencia, conflictos, validación de referencias y semántica de desactivación en API real. |
| Solo cursos autorizados | La lista presenta las filas que responde la API; la pantalla no finge autorización local. | Backend debe filtrar por permisos/institución; validar docente y acceso con cuentas y sesiones reales. |
| Denegación de ID ajeno | El detalle consulta el endpoint por ID y la UI traduce 403/404 sin presentar payload privado. | Probar con dos instituciones/docentes y confirmar que el servidor deniega lecturas y mutaciones por ID ajeno. |

**Para cerrar CP05**, ejecutar el flujo integrado con API disponible: alta, consulta, cambio de vigencia y desactivación; luego consultar como docente asignado y no asignado, y repetir la consulta directa por ID desde otra institución. Confirmar que el backend filtra cursos autorizados, devuelve denegación sin datos y valida que docente, grupo y materia pertenezcan al contexto permitido. Registrar evidencia sanitizada y el PR revisado.

### EDU-32 · HT-004 · Validación local {#ht-004}

**Ejecución del 2026-12-16.** Los controles de esta sección corresponden al ambiente local. La matriz se apoya en la numeración oficial de este capítulo cuando hay una correspondencia directa.

Se probó una copia limpia de [`7ef1d79`](https://github.com/EduCentral-Platform/educentral-platform/commit/7ef1d79e3c0130200817540b5afbdb5d1248535b). Entorno temporal con PostgreSQL 16, FastAPI y Vite en loopback. Docker Compose se validó por configuración. Los servicios se ejecutaron fuera de contenedores debido a la falta de acceso local al motor Docker.

| Control | Resultado observado |
| --- | --- |
| Instalación reproducible | Pasaron `uv sync --locked` y `npm ci`. |
| Base vacía | Alembic llegó a `0002_identity_and_auth (head)`. |
| Backend | 22 pruebas pytest aprobadas con PostgreSQL 16, sin omitidas. Ruff lint y formato aprobados. |
| Identidad y autorización | La suite cubrió login, rotación de sesión al cambiar de institución, logout, CSRF, aislamiento entre instituciones, rechazo de delegación indebida y desactivación de un rol asignado. |
| Frontend | ESLint, Prettier y compilación aprobados. Pasaron 2 pruebas Vitest existentes. |
| Proxy HTTP | La página devolvió el título EduCentral, el healthcheck respondió 200 y el listado de roles sin sesión respondió 401. |
| Recuperación local | El healthcheck por el proxy pasó de 200 a 503 y volvió a 200 tras reiniciar la base, con los mismos procesos de API y Vite. |
| Datos sintéticos | El recuento se mantuvo en 2 instituciones, 4 usuarios y 6 roles antes y después de la interrupción. |

Extracto sanitizado de la ejecución:

```text
0002_identity_and_auth (head)
22 passed in 2.89s
Instituciones|usuarios sintéticos|roles antes: 2|4|6
Healthcheck por proxy antes: 200
Roles sin sesión por proxy: 401
Healthcheck por proxy con PostgreSQL detenido: 503
Healthcheck por proxy después: 200
Instituciones|usuarios sintéticos|roles después: 2|4|6
```

#### Matriz Must de trabajo

| Caso | Escenario | Resultado esperado | Estado inicial |
| --- | --- | --- | --- |
| CP01 | Iniciar sesión, consultar el perfil y cerrar sesión con una cuenta sintética. | La sesión válida obtiene su perfil y la sesión cerrada pierde acceso. | pytest en main. Falta recorrido autenticado en navegador. |
| Aislamiento de sesión | Cambiar de institución con una cuenta habilitada en ambas y comprobar aislamiento. | La sesión cambia de contexto. La sesión anterior y los recursos de la otra institución quedan fuera de alcance. | pytest de cambio de institución en main. Falta evidencia de navegador y aislamiento en cada flujo Must. |
| CP02 · parcial | Crear y editar un rol, denegar una delegación indebida y desactivar un rol asignado. | Se conserva la referencia y desaparecen sus permisos efectivos. | pytest con PostgreSQL en main. Falta recorrido autenticado en navegador. |
| Contexto académico | Preparar sede, jornada, grupo, periodo, matrícula, asignación y sesión esperada. | Solo aparecen recursos vigentes de la institución activa y dentro del alcance del usuario. | Pendiente de historias Must. |
| Asistencia | Guardar borrador, confirmar y reenviar la misma sesión. | Se distingue borrador de confirmación y queda un registro por sesión y matrícula. | Pendiente de EDU-23 y EDU-24 y de sus dependencias. |
| Pendientes e informes | Consultar sesiones vencidas por sede y jornada y exportar con un usuario autorizado. | Las canceladas quedan fuera del denominador. La exportación respeta permisos y filtros institucionales. | Pendiente de historias Must. |
| Calificaciones | Guardar notas ponderadas y dejar un componente obligatorio sin nota. | Se conserva el faltante y el cálculo redondea al final cuando se completa. | Pendiente de historias Must. |
| Cierre y boletines | Intentar cerrar con notas faltantes, completar, cerrar, emitir PDF y volver a cerrar tras reabrir. | El primer cierre se rechaza. La revisión histórica conserva el PDF previo y las descargas son privadas. | Pendiente de historias Must. |
| CP34 | Ejecutar el recorrido desde inicio de sesión hasta informe y boletín. | Cada perfil actúa dentro de su alcance y el resultado esperado se obtiene por HTTPS. | Pendiente del flujo Must integrado. |
| Recuperación | En un entorno de prueba, interrumpir PostgreSQL y restablecerlo. Verificar una operación con datos sintéticos después de recuperar. | La API informa indisponibilidad, vuelve a responder y conserva los datos confirmados. | Compose verifica 503 y recuperación HTTP. Falta ensayo en cloud y comprobación de datos. |

#### Pendientes para el cierre

- Integrar el login de la SPA y ejecutar Playwright con sesión real. Completar CP34 y adjuntar el resultado de cada caso Must. La prueba del proxy se ejecutó por HTTP con curl.
- Publicar por HTTPS y verificar dos instituciones y cuentas demo en el ambiente desplegado. Registrar los resultados de CI para el mismo SHA.
- Ejecutar CP27 y CP28 en el entorno de pruebas cloud. Registrar persistencia, restauración y tiempo de recuperación. [Plan de despliegue](/docs/ingenieria/operacion/#153-despliegue-cloud).
- Resolver los defectos críticos encontrados y enlazar el PR revisado y la evidencia en EDU-32.

#### Ejecución local con Playwright · 2026-12-17 {#ht-004-playwright-local}

Revisión del producto [`b3c0db7`](https://github.com/EduCentral-Platform/educentral-platform/commit/b3c0db72fa6a08a4259b51d3e46be80e86a3e6eb). Se usaron Playwright 1.66.0, Chrome 156, PostgreSQL 16, FastAPI y Vite en loopback. La base de pytest y la base del navegador se inicializaron por separado con Alembic. El rol de PostgreSQL se configuró con `NOSUPERUSER NOBYPASSRLS` y el navegador usó datos sintéticos sin interceptar respuestas.

| Caso | Resultado observado | Estado |
| --- | --- | --- |
| CP01 · validación del formulario | El formulario muestra los errores de correo y contraseña requeridos. | Aprobado |
| CP01 · acceso con cuenta válida | Al enviar el formulario aparece «El inicio de sesión aún no está disponible». La función de login de la SPA devuelve `unavailable`. | Falló |
| CP02 · gestión de roles | Con una sesión real establecida por API, el administrador crea, edita y desactiva un rol en la SPA. La API devuelve 403 al intentar delegar `roles.manage`. | Aprobado parcial. La asignación por la UI queda pendiente. |
| Sesión multiinstitución / CP24 parcial | La cuenta de prueba tiene dos instituciones. El cambio de contexto vía API funciona, el docente recibe 403 en roles, la UI muestra el rechazo, el logout sin CSRF se rechaza y tras logout válido el perfil devuelve 401. | Aprobado para este escenario |
| CP03 · usuarios sin sesión | La ruta del directorio redirige al formulario de login. | Aprobado parcial |
| CP03 · directorio con sesión de administrador | La SPA solicita `GET /api/v1/users` y recibe 404. | Falló |
| Dependencia de CP05 · pantalla de asignaciones | La ruta falla antes de consultar la API. Zod rechaza `.extend()` sobre un esquema con refinamientos en `AssignmentsPage.tsx:38`. | Falló. El alcance docente de CP05 queda pendiente. |

**Resumen de ejecución.** pytest registró **27 aprobadas, 0 omitidas**, incluida la prueba de RLS de EDU-15. Vitest registró **34 aprobadas**. ESLint, Prettier y la compilación del frontend pasaron. Playwright registró **4 aprobadas y 3 fallidas**. Las pruebas de roles y cambio de institución usaron autenticación por API para aislar el bloqueo del formulario. CP34 sigue pendiente.

**Pendientes para cloud y cierre**

- Integrar el envío real del login, habilitar la API de usuarios y corregir el fallo de carga de asignaciones. Repetir los tres casos fallidos.
- Completar los casos Must pendientes, incluido CP34. Incorporar Playwright a CI y registrar pytest, Playwright y la matriz para el mismo SHA desplegado.
- Acordar proveedor, publicar una URL HTTPS sin túneles y validar las dos instituciones sintéticas desde otra red.
- Ensayar CP27 y CP28 en cloud. Registrar disponibilidad tras reinicio, restauración del respaldo e integridad de los datos. El ensayo local del 2026-12-16 conserva su propia evidencia.
- Registrar los defectos críticos y sus revalidaciones, adjuntar la revisión del PR y enlazar la evidencia en EDU-32.

## 16.3 Criterios de aceptación de la release

- Todas las historias Must aprobadas o cambio de alcance explícitamente acordado, respetando requerimientos RIWI.
- Cero defectos críticos/altos abiertos que afecten seguridad o flujo principal; los restantes documentados con prioridad.
- Pruebas negativas de permisos y aislamiento aprobadas; PDF/informes coherentes con DB.
- URL pública funcional con datos sintéticos y credenciales controladas; instalación reproducible.
- Documentación, prototipos, evidencia Scrum/Git/IA, pruebas y ambos pitches listos.
- Registrar aprobación del PO y revisión SM/equipo; no confundir aceptación interna con aprobación del jurado.

Plantilla de defecto: BUG-ID | HU/CP | entorno | pasos | esperado | observado | severidad | responsable | estado | PR/evidencia. Severidad crítica: fuga de datos, corrupción o flujo principal bloqueado; alta: función Must inutilizable; media/baja: degradación o defecto menor.
