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

### Interfaz de inicio de sesión {#login}

**EDU-14 · HU-001 · 2026-12-15** — Interfaz implementada. La autenticación sigue pendiente.

La pantalla adapta el formulario y el panel ilustrado a escritorio, tableta y móvil. Conserva los colores, las dimensiones y la distribución del prototipo de EDU-11 e incorpora el logotipo, la ilustración SVG y las fuentes Inter originales.

React Hook Form y Zod comprueban que ambos campos estén completos y que el correo institucional tenga un formato válido. El formulario permite navegar con el teclado, asocia cada mensaje de error con su campo y bloquea envíos repetidos durante la carga.

#### Cómo probar la pantalla

Desde la raíz del repositorio `educentral-platform`, con Node.js y npm instalados, ejecuta lo siguiente.

```bash
cd frontend
npm install
npm run dev
```

Abre [la aplicación local](http://localhost:5173). Envía el formulario vacío para comprobar los mensajes de ambos campos. Después usa un correo sintético como `prueba@example.com` y una contraseña ficticia. El resultado esperado es «El inicio de sesión aún no está disponible».

FastAPI solo expone el endpoint de salud. El formulario no transmite ni almacena credenciales y no simula accesos. Quedan pendientes la autenticación real, la creación y revocación de sesiones, la redirección por rol y el tratamiento de cuentas con varios roles. Los [contratos de API](/docs/ingenieria/api/) siguen en propuesta.

#### Archivos principales

Rutas relativas a `frontend/src/` en el repositorio de código.

| file_path | responsibility |
|---|---|
| `App.tsx` | Estructura principal y panel ilustrado |
| `features/auth/LoginForm.tsx` | Formulario, mensajes y estado de envío |
| `features/auth/login.ts` | Validaciones y servicio de autenticación pendiente de integración |
| `features/auth/login.test.ts` | Pruebas unitarias de validación y servicio no disponible |
| `index.css` | Estilos y adaptación a distintos tamaños de pantalla |

#### Verificaciones de la interfaz

En el entorno local, desde `frontend/`, se ejecutaron `npm test` (Vitest, 8 de 8 pruebas aprobadas), `npm run lint` (ESLint sin errores), `npm run format:check` (Prettier conforme) y `npm run build` (TypeScript y compilación de producción correctos).

En la revisión manual reportada se verificaron la adaptación de 320 a 1440 px, la navegación por teclado y el bloqueo de envíos duplicados. El [caso CP01](/docs/ingenieria/pruebas/) sigue pendiente porque requiere iniciar y cerrar una sesión real.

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
