---
title: "6. Roles, permisos y responsabilidades"
sidebar_label: "Roles y permisos"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 6*

## 6.1 Roles de producto

| Rol | Alcance | MVP |
|---|---|---|
| Operador SaaS | Provisionamiento institucional, sin acceso académico por defecto | Semilla/CLI de operación, no portal completo |
| Rector | Supervisión institucional y aprobación de cambios, según permisos | Sí |
| Administrador institucional | Configuración, usuarios, asignaciones y operación autorizada | Sí |
| Coordinador administrativo | Rol personalizado o plantilla con permisos de corrección y supervisión | Sí, plantilla propuesta |
| Docente | Cursos y materias asignados, asistencia y notas | Sí |
| Director de grupo | Seguimiento de un grupo, sin editar notas de otros docentes | Sí, rol combinado si aplica |
| Orientador escolar | Seguimiento autorizado de casos; información sensible compartimentada | Rol disponible; módulo de casos posterior |
| Soporte institucional | Diagnóstico operativo y capacitación; no datos académicos por defecto | Rol disponible |
| Acudiente | Únicamente estudiantes vinculados | Futuro |
| Estudiante | Sus propios registros | Futuro, no confirmado como rol necesario |

El cliente seleccionó rector, administrador, docente, orientador, acudiente, director de grupo y soporte; mencionó al coordinador administrativo en las autorizaciones. Se incluye como propuesta explícita para resolver esa diferencia. El operador SaaS se añade como necesidad técnica, no como acceso global a expedientes.

> **Simplificación HT-001 (14/12/2026):** para el MVP basta con **un rol administrador institucional**; el «coordinador administrativo» queda como **plantilla de permisos** (corrección y supervisión delegadas) sobre ese rol, no como rol separado. La matriz §6.2 se mantiene como propuesta v1 de mínimo privilegio; la diferenciación fina queda para una fase posterior y no bloquea el desarrollo.

## 6.2 Matriz RBAC (propuesta)

Leyenda: T = alcance institucional autorizado; A = asignación propia; G = grupo asignado; P = permiso específico; — = denegado; F = fase futura. Los permisos se aplican también en API y consultas de base de datos, no solo en interfaz.

| Acción | Rector | Admin | Coord. adm. | Docente | Dir. grupo | Orientador | Soporte |
|---|---|---|---|---|---|---|---|
| Configurar institución | Lectura | T | P | — | — | — | — |
| CRUD roles y usuarios | P | T | — | — | — | — | — |
| CRUD estudiantes y matrícula básica | Lectura | T | P | — | — | — | — |
| Asignaciones académicas | Lectura | T | P | — | — | — | — |
| Consultar estudiantes | T | T | T | A | G | P | — |
| Registrar asistencia y notas abiertas | — | — | — | A | A si docente | — | — |
| Confirmar asistencia | — | — | — | A | A si docente | — | — |
| Corregir registros confirmados | T | P si delegado | T | Solicitar | Solicitar | — | — |
| Cerrar/reabrir periodo | T | — | T | — | — | — | — |
| Consultar dashboard | T | T | T | A | G | P | — |
| Generar boletines | T | T | T | P/A | P/G | — | — |
| Exportar datos académicos | T | T | T | A/P | G/P | P mínimo | — |
| Consultar auditoría | P | P | P | Propia si P | — | — | P técnica |
| Consultar casos sensibles | F/P | — | F/P | — | — | F/P asignado | — |
| Diagnóstico técnico | — | P | — | — | — | — | P |

Las respuestas autorizan exportaciones a docentes, administración, rectoría y orientación; la propuesta las limita a datos necesarios y asignaciones. El cliente menciona acceso confidencial para rector, coordinador y orientador, pero se propone separar notas clínicas/psicológicas de reportes disciplinarios y limitar el acceso por necesidad, finalidad y autorización. Validación jurídica y operativa antes de uso real.

## 6.3 Reglas de autorización

1. Cada sesión pertenece a un usuario autenticado y una institución activa, con membresía verificada por backend.
2. Un usuario puede tener varios roles en una institución; unión de permisos explícitos, siempre limitada por alcance. Sin permiso, se deniega.
3. No basta conocer un ID de estudiante: cada consulta, actualización y exportación verifica pertenencia y asignación.
4. Administradores crean roles dentro de un catálogo de permisos delegables; no pueden asignar permisos de operador SaaS ni elevar su propio privilegio sin autorización.
5. No se puede desactivar al último administrador institucional activo sin reemplazo autorizado.
6. Desactivar un usuario revoca acceso; los registros históricos conservan referencia al actor.
7. Acceso a información de casos sensibles nunca se deriva automáticamente del rol administrativo general.
8. La interfaz oculta acciones no autorizadas, pero el backend sigue siendo la autoridad.

## 6.4 Reglas implementadas de roles y permisos {#reglas-edu-16}

Estas reglas concretan la autorización de roles de EDU-16 (HU-003) desde el 16/12/2026; el contrato HTTP, los esquemas y los códigos de error están en [Contratos API · EDU-16](/docs/ingenieria/api/#edu-16). No sustituyen las reglas generales de §6.3 ni la matriz de §6.2.

| Regla | Comportamiento implementado |
| --- | --- |
| Roles por institución | Cada institución tiene roles base (`is_system=true`, con `system_code`) y roles personalizados (`is_system=false`). El nombre es único por institución sin distinguir mayúsculas; `system_code` también es único por institución. |
| Roles base protegidos | Los roles base identificados por el sistema no se editan ni se desactivan desde la API (`403`). El alta de roles solo crea roles personalizados activos; no hay API para crear roles base ni para mutar el catálogo de permisos. |
| Catálogo delegable | `permissions` es un catálogo global de solo lectura con `code`, `description` y `delegable`. Un permiso no delegable nunca puede concederse a un rol personalizado. |
| Alcances explícitos | Cada concesión es un par `(permission_code, scope)` con alcance `institution`, `assignment`, `group` u `own`. Si el actor posee `(permission_code, "institution")`, puede delegar ese permiso en cualquier alcance; si no, solo puede delegar el mismo par `(permission_code, scope)` que ya posee. |
| Sin escalamiento | Gestionar roles exige `roles.manage` con alcance `institution`. Toda concesión solicitada debe existir, ser delegable y estar cubierta por los permisos efectivos del actor. Para editar o desactivar un rol existente, el actor también debe poder delegar todas las concesiones que el rol ya tenía. |
| Varios roles por membresía | Una membresía puede tener varios roles (`membership_roles`). Los permisos efectivos de la sesión son la unión de las concesiones de sus roles activos en la institución activa; un rol inactivo no aporta permisos. La institución y la membresía deben estar activas para operar. |
| Desactivación lógica | Desactivar un rol cambia su estado a `inactive`; conserva sus `role_permissions` y sus referencias en `membership_roles`, pero deja de conceder permisos efectivos. Un rol inactivo no se puede editar y no hay borrado físico ni reactivación expuesta en este corte. |
| Aislamiento institucional | Todas las lecturas y mutaciones usan la institución activa de la sesión; un rol de otra institución se trata como inexistente (`404`). La UI oculta acciones no autorizadas, pero el backend valida permisos, alcance y pertenencia en cada solicitud. |

La asignación de roles a membresías (HU-004), la reactivación de roles y la auditoría específica de cambios de roles quedan fuera de este corte. La protección del último administrador activo se mantiene como regla general del §6.3 y debe implementarse en la gestión de usuarios.
