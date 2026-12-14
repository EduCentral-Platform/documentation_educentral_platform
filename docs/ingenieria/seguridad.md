---
title: "13. Requisitos no funcionales, seguridad y privacidad"
sidebar_label: "Seguridad y privacidad"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 13*

Son objetivos propuestos para la demo; no SLA comercial probado.

| ID | Requisito | Solución / criterio verificable |
|---|---|---|
| RNF01 | Responsive | Flujos críticos utilizables a 360 px, tablet y escritorio; sin scroll horizontal en asistencia |
| RNF02 | Rendimiento | Objetivo p95 ≤1,5 s en consultas comunes y ≤5 s PDF individual, con dataset demo de 500 estudiantes/institución, 10 usuarios concurrentes; medir y documentar ambiente |
| RNF03 | Aislamiento multiinstitucional | RLS habilitado como defensa en profundidad; pruebas de API, exportación y PDF cruzados con dos instituciones; cero accesos indebidos |
| RNF04 | Autenticación | Hash Argon2id, sesiones con expiración y revocación, cookies HttpOnly/Secure/SameSite, CSRF en escrituras y rate limit de login |
| RNF05 | Autorización | Denegación por defecto, RBAC y scope de asignación aplicados en servidor |
| RNF06 | Integridad | FK, UNIQUE, CHECK, transacciones y validación de reglas de dominio |
| RNF07 | Auditoría | Eventos de operaciones sensibles, lectura de fichas protegidas y exportaciones, actor/fecha/entidad/resultado |
| RNF08 | Privacidad | Datos exclusivamente sintéticos en demo; minimización y accesos acotados |
| RNF09 | Seguridad de transporte | HTTPS, configuración segura, secretos fuera de Git, DB sin exposición pública innecesaria |
| RNF10 | Resiliencia | Healthcheck, manejo de errores, backup y prueba de restauración de dataset demo |
| RNF11 | Mantenibilidad | Capas, módulos, pruebas, lockfiles, documentación y revisión PR |
| RNF12 | Accesibilidad | Etiquetas, foco, contraste, mensajes comprensibles y navegación de teclado en flujo principal |
| RNF13 | Portabilidad | Despliegue reproducible, variables de entorno y migraciones documentadas |
| RNF14 | Disponibilidad | URL pública operativa durante sustentación; no SLA 24/7 comercial en esta fase |
| RNF15 | Observabilidad | Logs con request_id y errores sanitizados; seguimiento de incidentes |

## 13.1 Controles adicionales

- Consultas parametrizadas mediante ORM, validación de entradas, escape de salida, protección contra XSS y CSRF, políticas CORS restrictivas si hay más de un origen.
- Generar y almacenar secretos aleatorios; separar ambientes. Evitar almacenar tokens en localStorage. Limitar intentos, expirar sesiones y revocarlas al desactivar membresía o modificar privilegios sensibles.
- Carga de logos: formatos PNG/JPEG, comprobar contenido real, máximo propuesto 2 MB, recodificar y no ejecutar archivos; no aceptar SVG arbitrario. Evitar fórmulas ejecutables en exportaciones CSV que se abran en hojas de cálculo.
- Documentos y respaldos privados; descargas con autorización, no enlaces públicos permanentes. Auditoría append-only a nivel aplicación y privilegios de DB limitados; no afirmar inmutabilidad criptográfica si no se construye.
- Aplicar paginación, límites de tamaño y tiempo de petición; validar concurrencia de cierre/edición de notas mediante transacciones.
- Para pruebas públicas, cuentas demo de mínimo privilegio y datos inventados; entregar credenciales al jurado por canal controlado, no poner contraseñas administrativas en repositorio público.

## 13.2 Privacidad y operación comercial

Por tratar datos escolares, probablemente de menores, antes de piloto real se requiere revisión jurídica colombiana, incluyendo el marco de protección de datos personales (Ley 1581 de 2012 y normas aplicables), finalidad, bases de tratamiento/autorizaciones cuando correspondan, manejo de derechos, obligaciones de responsables/encargados, proveedores, retención, incidentes y eliminación. No se ha realizado auditoría jurídica ni verificación normativa exhaustiva. La institución y el proveedor deberán acordar responsabilidades y medidas contractuales. No comercializar ni reutilizar datos de estudiantes como fuente de ingresos.

Soporte propuesto: L1 institución (configuración y capacitación); L2 proveedor (bugs, recuperación, seguridad y servicio); escalamiento por severidad. En demo el equipo opera la plataforma; en comercial definir horario, canales, niveles de disponibilidad, RPO/RTO y costos antes de ofertar SLA. Para el proyecto, probar restauración y conservar copia segura de la semilla sintética; no depender de respaldos automáticos no verificados.
