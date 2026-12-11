---
title: "4. Roles, permisos y usuarios institucionales"
sidebar_label: "Roles y permisos"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 4*

| Término | Definición y aplicación en EduCentral |
|---|---|
| **Rector / directivo** | Supervisa operación, consulta indicadores y aprueba correcciones o cierres según permiso. No tiene acceso ilimitado por su cargo. |
| **Administrador institucional** | Configura institución, usuarios, roles delegables, catálogos y asignaciones. No debe poder elevar privilegios sin autorización. |
| **Coordinador administrativo** | Plantilla de rol propuesta para supervisión y corrección, diferenciación por validar con el PO. |
| **Docente** | Usuario que registra asistencia y resultados de las asignaciones bajo su responsabilidad. |
| **Orientador escolar** | Rol disponible para acceso específicamente autorizado; el módulo de expedientes sensibles es futuro. |
| **Soporte institucional** | Capacitación y diagnóstico técnico, sin acceso general por defecto a expedientes escolares. |
| **Operador SaaS** | Perfil técnico del proveedor para provisionar instituciones; no superusuario académico por defecto. |
| **Rol** | Agrupación de permisos asociada a una responsabilidad. Una cuenta puede tener varios roles por institución. |
| **Permiso** | Autorización explícita para ejecutar una acción, por ejemplo `attendance:confirm` (nomenclatura ilustrativa, catálogo final por aprobar). |
| **RBAC (Role-Based Access Control)** | Control de acceso basado en roles. Se combina con alcance por institución y asignación. |
| **Matriz RBAC** | Tabla de roles frente a acciones y alcance. Es el contrato funcional de autorización. |
| **Scope (alcance de acceso)** | Conjunto de recursos sobre los que se puede actuar: institución, grupo o asignación vigente. Tener el permiso no autoriza cualquier recurso. |
| **Membresía (membership)** | Vínculo de una cuenta con una institución, dentro del cual se asignan roles y estado. |
| **Rol personalizado** | Grupo de permisos configurado por un administrador a partir de un catálogo delegable; no permite inventar privilegios del proveedor. |
| **Usuario inactivo** | Cuenta o membresía desactivada, sin acceso efectivo. El historial conserva referencias válidas al usuario. |
| **Último administrador** | Última membresía administrativa activa; no puede desactivarse sin reemplazo autorizado. |
| **Mínimo privilegio** | Conceder únicamente el acceso requerido para cumplir una función. |
| **Denegación por defecto** | Toda operación sin permiso explícito y alcance válido se rechaza. |

**Ejemplo:** un docente con permiso de consultar notas del grupo 8°A no puede consultar 8°B cambiando el ID de una URL. El frontend oculta funciones no permitidas, pero el backend verifica siempre. El acceso a casos de orientación exige autorización específica y minimización, incluso para directivos.
