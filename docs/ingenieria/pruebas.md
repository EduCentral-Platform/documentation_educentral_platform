---
title: "16. Pruebas y aceptación"
sidebar_label: "Pruebas y aceptación"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 16*

## 16.1 Estrategia

Unitarias: cálculo, validaciones, permisos y transiciones. Integración: API + PostgreSQL real de pruebas, restricciones y transacciones. UI: validaciones, estados y navegación. E2E: Playwright o escenario manual repetible del flujo principal. Seguridad: accesos cruzados, roles y exportación; rendimiento: medición con dataset sintético. Evidencias: ID, fecha, ambiente, datos, esperado, observado, estado, captura/log sanitizado, PR de corrección si falla.

## 16.2 Matriz inicial de casos

Todos los casos están **pendientes de ejecución**. Agregar resultado observado al ejecutar.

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

Estas pruebas no demuestran persistencia ni autorización de servidor. El checkout backend revisado no registra rutas `/assignments`; no se pudo ejecutar una integración real ni confirmar disponibilidad de grupos, materias y membresías en servicio. Jira mantiene EDU-60 (datos), EDU-61 (backend) y EDU-62 (frontend) en **Por hacer**.

| Criterio | Evidencia frontend | Verificación pendiente |
|---|---|---|
| CRUD de asignaciones | Cliente usa `GET/POST /assignments`, `GET/PATCH/DELETE /assignments/{id}` y contratos documentados; formulario actualiza únicamente `end_date`, campo editable del `AssignmentPatch`. | Persistencia, conflictos, validación de referencias y semántica de desactivación en API real. |
| Solo cursos autorizados | La lista presenta las filas que responde la API; la pantalla no finge autorización local. | Backend debe filtrar por permisos/institución; validar docente y acceso con cuentas y sesiones reales. |
| Denegación de ID ajeno | El detalle consulta el endpoint por ID y la UI traduce 403/404 sin presentar payload privado. | Probar con dos instituciones/docentes y confirmar que el servidor deniega lecturas y mutaciones por ID ajeno. |

**Para cerrar CP05**, ejecutar el flujo integrado con API disponible: alta, consulta, cambio de vigencia y desactivación; luego consultar como docente asignado y no asignado, y repetir la consulta directa por ID desde otra institución. Confirmar que el backend filtra cursos autorizados, devuelve denegación sin datos y valida que docente, grupo y materia pertenezcan al contexto permitido. Registrar evidencia sanitizada y el PR revisado.

## 16.3 Criterios de aceptación de la release

- Todas las historias Must aprobadas o cambio de alcance explícitamente acordado, respetando requerimientos RIWI.
- Cero defectos críticos/altos abiertos que afecten seguridad o flujo principal; los restantes documentados con prioridad.
- Pruebas negativas de permisos y aislamiento aprobadas; PDF/informes coherentes con DB.
- URL pública funcional con datos sintéticos y credenciales controladas; instalación reproducible.
- Documentación, prototipos, evidencia Scrum/Git/IA, pruebas y ambos pitches listos.
- Registrar aprobación del PO y revisión SM/equipo; no confundir aceptación interna con aprobación del jurado.

Plantilla de defecto: BUG-ID | HU/CP | entorno | pasos | esperado | observado | severidad | responsable | estado | PR/evidencia. Severidad crítica: fuga de datos, corrupción o flujo principal bloqueado; alta: función Must inutilizable; media/baja: degradación o defecto menor.
