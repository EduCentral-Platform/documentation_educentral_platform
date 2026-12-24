---
title: "12. UX, IA y automatización"
sidebar_label: "UX y automatización"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 12*

## 12.1 Pantallas a diseñar en Figma

| Pantalla | Usuario | Estado/flujo mínimo |
|---|---|---|
| Acceso | Todos | Login, error, sesión expirada |
| Dashboard | Rector/admin | KPIs, filtros, pendientes, vacío y N/D |
| Institución | Admin | Marca, sedes y jornadas |
| Usuarios y roles | Admin | Tabla, búsqueda, formulario, asignación y desactivación |
| Estudiantes | Admin/docente | Lista por alcance, ficha, matrícula |
| Configuración académica | Admin | Grados, grupos, materias, periodos, escala |
| Asignaciones y sesiones | Admin | Vínculo docente-grupo-materia, sesiones esperadas |
| Mi operación | Docente | Cursos asignados y pendientes |
| Asistencia | Docente | Lista móvil, estados, borrador y confirmación |
| Calificaciones | Docente | Tabla editable, validaciones y cálculo |
| Cierre de periodo | Rector/coordinador | Pendientes, confirmación, reapertura con motivo |
| Informes y boletines | Roles autorizados | Filtros, vista previa, descarga, estados de error |
| Auditoría | Rol autorizado | Filtros de eventos y detalles mínimos |
| Asistente (S) | Roles autorizados | Pregunta, respuesta, fuente y aviso de alcance |

Los wireframes prioritarios son login, dashboard, configuración, asistencia, notas, cierre y boletín. El [módulo de EDU-11](/docs/ingenieria/prototipo-ui-ux/) reúne el prototipo navegable y su guía de revisión.

Diseño: sidebar en escritorio y navegación compacta en móvil; jerarquía clara, formularios cortos, iconos con texto, componentes reutilizables, contraste suficiente, teclado y foco visible, mensajes de éxito/error, no depender solo del color. Branding institucional limitado a logo, nombre y color principal validado, sin duplicar el diseño por colegio.

### Landing pública {#landing}

**EDU-14 · HU-001 · 2026-12-24** — La portada pública de la SPA adapta el HTML institucional adjunto a React, TypeScript y Tailwind CSS en la rama `feat/EDU-14-landing-publica`.

La vista se sirve en `/` y conserva las secciones del diseño: cabecera fija con marca, navegación por anclas (`#roles`, `#cumplimiento`, `#contacto`) y acceso a `/login`; hero con tarjeta de vista previa sintética; módulos de asistencia, calificaciones, informes y asistente; perfiles de rectoría, administración y docencia; llamado a la acción final y footer. Usa tokens locales de Tailwind v4, las fuentes Inter locales y SVG inline para el logotipo e iconos, sin CDNs, Material Symbols ni fuentes remotas.

La paleta replica la del inicio de sesión y las vistas administrativas: fondo blanco, tinta `#111111`, azul institucional `#090E3F`, grises `#535353`, `#828282` y `#D9D9D9`, y `#A4322B` para errores. En `/login`, el logotipo y el botón «Volver a la landing» regresan a `/` con el mismo tratamiento oscuro y el acento azul del login.

#### Rutas, permisos y datos

| Situación | Comportamiento |
|---|---|
| Sesión anónima | «Iniciar sesión», «Abrir panel de rectoría», «Iniciar recorrido» y los enlaces «Explorar» conducen a `/login`. |
| Sesión activa | La cabecera ofrece «Cerrar sesión». El panel y el footer enlazan a la primera ruta administrativa autorizada: `/admin/roles`, `/admin/usuarios` o `/admin/asignaciones`. |
| Permisos condicionales | En la vista previa aparecen «Roles y permisos» con `roles.manage`, «Gestionar usuarios» con `users.manage` y «Gestionar asignaciones» con `assignments.read` o `assignments.manage`, siempre con alcance institucional. Sin permiso no se muestra el enlace. |
| Anclas internas | El footer enlaza a `#asistencia`, `#calificaciones`, `#informes` y `#asistente`, secciones existentes de la portada. |
| Navegación desde login | El logotipo y el botón «Volver a la landing» conducen a `/`; el botón sigue la paleta oscura del login con acento `#090E3F`. |
| Datos y salud | Las cifras de la tarjeta son sintéticas y el porcentaje usa `formatPercent`; el estado del servicio se consulta con `GET /api/v1/health` y se muestra como texto de apoyo. |

#### Archivos principales

Rutas relativas a la raíz del repositorio de código.

| Archivo | Responsabilidad |
|---|---|
| `frontend/src/features/home/HomePage.tsx` | Secciones, iconos SVG, estado de sesión, accesos condicionales y CTA de la landing |
| `frontend/src/index.css` | Tokens de color de Tailwind v4, fuentes Inter locales y estilos de apoyo de la portada |
| `frontend/src/router.tsx` | Ruta pública `/` sin el layout oscuro y ruta comodín para 404 |
| `frontend/src/features/home/HomePage.test.tsx` | Pruebas de secciones, CTA anónimos, permisos condicionales y panel autorizado |
| `frontend/src/features/login/LoginPage.tsx` | Marca enlazada a la landing y botón «Volver a la landing» en el login |
| `frontend/src/features/login/LoginPage.test.tsx` | Prueba de los enlaces de regreso del logotipo y del botón temático |
| `frontend/src/features/login/login.css` | Estilos del login y del botón de regreso a la landing |
| `backend/migrations/versions/0005_merge_edu17_hu006.py` | Migración de unión de las cabezas `0004_edu17` y `0004_hu006` para que Alembic tenga una sola cabeza |

#### Validación local

En la rama `feat/EDU-14-landing-publica`, el frontend y el arranque completo pasaron:

| Comprobación | Resultado |
|---|---|
| Calidad frontend | `npm run lint`, `npm run format:check` y `npm run build` sin errores. |
| Vitest | 68 pruebas aprobadas, incluidas 3 de `HomePage.test.tsx` y 1 de `LoginPage.test.tsx`. |
| Docker Compose | `make docker-up` (`docker compose up --build --wait --wait-timeout 180`) dejó `db`, `api` y `web` healthy. |
| Alembic | La base existente en `0004_hu006` avanzó a `0005_merge_edu17_hu006 (head) (mergepoint)`; `alembic current --check-heads` y `alembic heads` devuelven una sola cabeza. |
| Backend en Compose | Ruff check y formato sin errores; pytest con 39 aprobadas y 2 omitidas por condiciones de integración local. |
| Proxy y salud | `GET /api/v1/health` a través de `http://127.0.0.1:5173` devolvió `{"status":"ok","service":"educentral-api","version":"0.1.0"}`. |

### Interfaz de inicio de sesión {#login}

**EDU-14 · HU-001 · 2026-12-15** — La interfaz está disponible en `/login`. La integración con la autenticación sigue pendiente.

El logotipo de la cabecera y el botón «Volver a la landing» conducen a `/`.

El [commit 558f3e2](https://github.com/EduCentral-Platform/educentral-platform/commit/558f3e2) de `feat/EDU-14-login-ui` incorpora el login sobre `feat/EDU-12-frontend-base`. React Router conserva la portada en `/` y carga el login por separado. Por debajo de 800 px, el panel ilustrado se oculta y el formulario ocupa una sola columna.

La pantalla adapta el formulario y el panel ilustrado a escritorio, tableta y móvil. Conserva los colores, las dimensiones y la distribución del prototipo de EDU-11 e incorpora el logotipo, la ilustración SVG y las fuentes Inter originales.

React Hook Form y Zod comprueban que ambos campos estén completos y que el correo institucional tenga un formato válido. La contraseña requiere al menos ocho caracteres. El formulario permite navegar con el teclado, asocia cada mensaje de error con su campo y bloquea envíos repetidos durante la carga.

#### Cómo probar la pantalla

Desde la raíz del repositorio `educentral-platform`, en la rama `feat/EDU-14-login-ui` y con Node.js 24 y npm instalados, ejecuta lo siguiente.

```bash
cd frontend
npm ci
npm run dev
```

Abre [el login local](http://localhost:5173/login) o selecciona «Iniciar sesión» desde la portada. Usa solo datos ficticios.

| Acción | Resultado esperado |
|---|---|
| Enviar ambos campos vacíos | Aparece un mensaje por campo y el foco pasa al correo. |
| Escribir un correo sin dominio y una contraseña de siete caracteres | Se indican los errores de formato y longitud mínima. |
| Usar `prueba@example.com` y una contraseña ficticia de ocho caracteres o más | Aparece «El inicio de sesión aún no está disponible» y se mantiene la ruta `/login`. |

Durante una solicitud, el botón muestra «Ingresando…». La interfaz también contempla el rechazo de credenciales con el mensaje «Datos incorrectos. Revisa el correo y la contraseña.» y el botón «Corregir datos».

En esta rama, el backend solo expone el endpoint de salud. El formulario no transmite ni almacena credenciales y no simula accesos. Quedan pendientes la autenticación real, la creación y revocación de sesiones, la redirección por rol y el tratamiento de cuentas con varios roles. Los [contratos de API](/docs/ingenieria/api/) siguen en propuesta.

#### Archivos principales

Rutas relativas a `frontend/src/` en el repositorio de código.

| file_path | responsibility |
|---|---|
| `router.tsx` | Ruta independiente y carga diferida de `/login` |
| `features/login/LoginPage.tsx` | Marca, formulario y panel ilustrado |
| `features/login/LoginForm.tsx` | Formulario, mensajes y estado de envío |
| `features/login/login.ts` | Validaciones y servicio de autenticación pendiente de integración |
| `features/login/login.test.ts` | Pruebas unitarias de validación y servicio no disponible |
| `features/login/login.types.ts` | Tipos de credenciales, errores, resultados y propiedades del formulario |
| `features/login/login.css` | Estilos y adaptación a distintos tamaños de pantalla |

#### Verificaciones de la interfaz

En el entorno local, desde `frontend/`, se ejecutaron `npm test` (Vitest, 14 de 14 pruebas del frontend aprobadas, incluidas las 7 del login), `npm run lint` (ESLint sin errores), `npm run format:check` (Prettier conforme) y `npm run build` (TypeScript y compilación de producción correctos).

En Chrome se verificaron el acceso desde la portada, la recarga de `/login`, los mensajes de validación y la distribución sin desbordamiento horizontal a 320, 390, 800 y 1360 px. En la revisión previa del formulario también se comprobaron la navegación por teclado y el bloqueo de envíos duplicados. El [caso CP01](/docs/ingenieria/pruebas/) sigue pendiente porque requiere iniciar y cerrar una sesión real.

### Gestión de usuarios institucionales {#usuarios}

**EDU-17 · HU-004 · 2026-12-15** — Interfaz implementada en la rama local `feat/EDU-17-institution-users`. La integración con los servicios de usuarios y roles y la revisión del código siguen pendientes.

En **Inicio**, selecciona **Gestionar usuarios**. El enlace aparece cuando la sesión concede `users.manage` con alcance institucional. También puedes abrir [el directorio local](http://localhost:5173/admin/usuarios) con el frontend en ejecución. La ruta directa comprueba el mismo permiso antes de consultar usuarios.

#### Acceso y sesión

La cabecera muestra el nombre de la persona autenticada y el panel identifica la institución activa. La vista administrativa no incluye el botón «Iniciar sesión».

| Situación | Comportamiento esperado |
|---|---|
| Se está consultando la sesión | Se muestra «Verificando acceso…» y no se habilitan acciones. |
| Sesión sin institución activa | Se informa que falta una membresía activa. |
| La API responde 401 | Se redirige a `/login`, incluso si la sesión expira durante una operación. |
| Falta el permiso institucional o la consulta responde 403 | Se muestra «Acceso restringido». La persona permanece en la vista. |
| Falla la conexión o el servidor al verificar el acceso | Se ofrece **Reintentar** sin asumir que la sesión terminó. |

#### Administrar una membresía

1. Comprueba la institución activa. El directorio muestra hasta 50 personas por página, con nombre, correo, cantidad de roles y estado de la membresía.
2. En **Agregar usuario**, elige **Crear una cuenta** para registrar nombre completo, correo y contraseña inicial de 12 a 256 caracteres. Para **Vincular una cuenta existente**, utiliza el correo y el comprobante de un solo uso emitido para esa cuenta e institución.
3. Abre la ficha desde la fila de la persona. Selecciona los roles y pulsa **Guardar roles**. Consultar el catálogo requiere además `roles.manage` con alcance institucional. Si faltan roles ya asignados en el catálogo, la interfaz bloquea el reemplazo para evitar perder asignaciones.
4. Para retirar el acceso, selecciona **Desactivar membresía** y confirma la institución y la persona. Una membresía inactiva ofrece **Reactivar membresía**. Estas acciones afectan al vínculo institucional y conservan la identidad global.

La vista adapta las pantallas de Administración, Roles y permisos y Configuración del [prototipo HT-006](/docs/ingenieria/prototipo-ui-ux/). El directorio y los diálogos de alta, ficha y confirmación amplían el prototipo. Mantienen visible el contexto institucional y permiten volver a la misma página del listado. En móvil, las filas se reorganizan para conservar el correo y el estado sin desplazamiento horizontal.

#### Contrato y límites de la integración

El módulo `frontend/src/features/users/` usa el cliente compartido y el [contrato OpenAPI de EDU-10](/edu10/openapi.yaml), todavía en revisión. Las rutas siguientes usan el prefijo `/api/v1`. La sesión determina la institución. Las escrituras incluyen `X-CSRF-Token`.

| Operación | Contrato de referencia |
|---|---|
| Sesión, institución y permisos efectivos | `GET /auth/me` |
| Listado paginado y alta o vinculación | `GET /users`, `POST /users` |
| Consulta, reactivación y desactivación | `GET`, `PATCH` y `DELETE /users/{id}` con el identificador de membresía |
| Catálogo y reemplazo de roles | `GET /roles`, `PUT /users/{id}/roles` |

La edición se limita al estado y los roles. El contrato actual no contempla cambios de nombre o correo, búsqueda por texto ni filtros adicionales. Falta integrar el catálogo de HU-003 y validar con el backend la unicidad del correo, el aislamiento institucional, la revocación de sesiones y la protección del último administrador. Consulta la [evidencia parcial de CP03](/docs/ingenieria/pruebas/#cp03).

### Asignación de docentes {#asignaciones}

**EDU-20 · HU-007 · 2026-12-16** — La interfaz React/TypeScript y el cliente API están implementados en `feat/EDU-20-teacher-assignments`, commit `167a744`. EDU-20 continúa **En curso** en Jira. EDU-17 está **Lista**; EDU-18, EDU-60 (datos), EDU-61 (backend) y EDU-62 (frontend) figuran **Por hacer**. La integración real queda pendiente: el backend del checkout revisado no registra rutas de asignaciones.

La página se abre en `/admin/asignaciones` y el enlace desde Inicio aparece con `assignments.read` o `assignments.manage` de alcance institucional. La lectura lista únicamente las filas que devuelve el servidor. La interfaz muestra filtros de grupo, materia y fecha, paginación y estados de carga, error, vacío y éxito; el formulario permite crear y consultar asignaciones, actualizar la fecha final (único campo modificable definido por `AssignmentPatch`) y desactivar con confirmación. Sigue el estilo de HT-006: Inter, paleta institucional, filas administrativas y controles responsivos.

La gestión requiere `assignments.manage`; los catálogos de grupos/materias usan `catalog.read`, y el selector de membresías depende de `GET /users`, que el contrato restringe a `users.manage`. Si falta alguno, se informa que el formulario no está disponible. El selector muestra membresías activas; el servidor debe validar que la membresía elegida corresponde a un docente y que grupo, materia e institución son compatibles. La UI no determina por sí sola la elegibilidad ni constituye una barrera de seguridad.

Las escrituras usan cookies de sesión y `X-CSRF-Token`. Respuestas `401`, `403`, `404`, `409` y `422` se traducen a mensajes visibles sin exponer detalles internos. Una consulta directa de una asignación no visible debe ser denegada por el servidor (`403`/`404`); la pantalla informa el rechazo y no presenta datos del recurso. El aislamiento, el filtro de cursos autorizados y la denegación de IDs ajenos requieren implementación y pruebas backend/E2E.

El detalle de rutas y payloads está en [Contratos API](/docs/ingenieria/api/#asignaciones-docentes); las verificaciones frontend y el estado de CP05 están en [Pruebas y aceptación](/docs/ingenieria/pruebas/#cp05). El contrato OpenAPI de `static/edu10/openapi.yaml` es referencia, no evidencia de que el servicio esté desplegado.

## 12.2 Automatización funcional (respuesta a discovery 28)

| Disparador | Acción automatizada | Control |
|---|---|---|
| Abrir sesión de clase | Cargar estudiantes vigentes | Scope docente y fecha |
| Guardar nota | Validar rango y actualizar cálculo | Configuración y periodo abierto |
| Consultar dashboard | Calcular métricas y pendientes | SQL agregado por alcance |
| Solicitar cierre | Validar completitud y bloquear cambios | Transacción, autorización y auditoría |
| Solicitar boletín | Generar PDF con plantilla institucional | Periodo cerrado y versión |
| Modificar dato sensible | Registrar evento de auditoría | Sin guardar secretos ni contenido innecesario |
| Confirmar importación (S) | Validar y aplicar registros | Vista previa, atomicidad y deduplicación |

No es necesario usar IA para cálculos deterministas. Las calificaciones, permisos y estados deben resolverse con reglas verificables.

## 12.3 Asistente IA (HU-020)

La guía de implementación del asistente público Eddi está en [Ingeniería → Chat Eddi](/docs/ingenieria/asistente-eddie/). Esa guía describe el asistente del manual y no implica acceso a los expedientes de la plataforma educativa.

**Alcance propuesto:** asistente de consultas rápidas sobre manual de uso, definiciones de indicadores y métricas agregadas autorizadas. Ejemplos: «¿Cómo confirmo la asistencia?», «¿Qué significa cumplimiento de notas?», «¿Cuántas sesiones pendientes tiene mi grupo?». No es un chatbot de atención a menores ni un sistema de evaluación psicológica.

Implementación mínima:

1. Preparar FAQ y documentación versionada; seleccionar fragmentos relevantes con búsqueda simple.
2. Para métricas, el backend ejecuta funciones parametrizadas y autorizadas; el modelo no ejecuta SQL libre ni consulta la DB directamente.
3. Construir contexto mínimo sin nombres, documentos, expedientes ni notas individuales. Evitar agregaciones de grupos pequeños que permitan identificar personas; usar umbrales aprobados.
4. Invocar proveedor LLM desde servidor, clave en secretos, límite de tokens, timeout y cuota por usuario.
5. Responder con referencia a sección de manual o indicador y periodo; si no hay datos, reconocerlo. No inventar resultados.
6. Validar salida, tratar preguntas/contexto como datos no confiables, no permitir que el modelo ejecute escrituras ni amplíe permisos.
7. Proporcionar fallback de FAQ/dashboard claramente identificado si el proveedor no está disponible.

Pruebas IA: pregunta de manual; métrica conocida; dato fuera de alcance; solicitud de nombres o información sensible; instrucción para ignorar permisos; proveedor caído. Si no se valida la funcionalidad IA, no presentarla como terminada. Documentar uso de IA para desarrollo en todo caso, según RIWI.

Plantilla de registro de uso de IA durante desarrollo: fecha | integrante | herramienta | tarea | aporte generado | revisión/corrección humana | evidencia (issue/PR). Nunca pegar secretos, credenciales o datos reales en herramientas de IA sin autorización y garantías.
