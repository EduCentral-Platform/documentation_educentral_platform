# EduCentral · Contexto para un modelo de IA

**Corte documental del 11 de diciembre de 2026.** Proyecto EDU, CODEUP RIWI – Beyond Limits, Ruta Avanzada 2026, C5 BQA. Este archivo se puede entregar por separado a un asistente que vaya a diseñar, implementar o revisar una historia. Resume el contenido de los tres documentos de la versión inicial. El repositorio de documentación contiene el manual. Para afirmar que una funcionalidad existe, hace falta evidencia en el repositorio de la aplicación, en las pruebas o en el despliegue correspondiente.

## Qué problema resuelve

Un colegio puede repartir la asistencia, las notas y los informes entre papel, hojas de cálculo y mensajería. Si una clase carece de registros, rectoría necesita saber si se canceló, si el docente sigue a tiempo o si hay una entrega vencida. EduCentral propone registrar lo esperado y lo confirmado para responder esa pregunta por sede, jornada, grupo y periodo.

El cliente del proyecto académico es simulado. El comprador comercial previsto es la institución educativa colombiana. Docentes y personal administrativo operan el sistema. Rectoría y coordinación consultan indicadores y autorizan cambios. La suscripción B2B por estudiantes activos y módulos, los precios en COP y las estimaciones de ahorro son hipótesis para validar con un piloto. Para la demo se usan dos instituciones sintéticas que permitan comprobar el aislamiento.

## Qué debe cubrir la primera entrega

- El discovery identifica cinco capacidades indispensables: CRUD de roles, asistencia, notas, informes y boletines.
- El MVP incorpora autenticación, usuarios, membresías, permisos, institución y marca, sedes, jornadas, catálogos, matrículas, asignaciones docentes y sesiones esperadas. Sobre esa base se registran asistencia y calificaciones, se detectan pendientes, se cierra el periodo y se emiten CSV autorizados y PDF individuales versionados. El plan incluye auditoría, pruebas y despliegue del producto por HTTPS.
- Los cuatro opcionales son importación CSV de estudiantes (EDU-33), horarios/calendario (EDU-34), asistente de consultas (EDU-35) y boletines en lote (EDU-36).
- El backlog posterior, EDU-39 a EDU-44, cubre convivencia y orientación, certificados, archivo analítico, portal de acudientes, integraciones externas y gestión comercial SaaS. La demo se plantea como web responsive en línea. Aplicaciones nativas, biometría, trabajo offline y entregas de tareas escolares quedan fuera del MVP.

## Recorrido funcional y vocabulario

1. El administrador selecciona la institución activa, configura sede, jornada, grupos, materias, periodos y permisos. Una **institución** delimita los datos de un cliente. Una **sede** pertenece a ese cliente.
2. La **matrícula** vincula a un estudiante con un grupo durante una vigencia. La **asignación docente** vincula al profesor con grupo, materia y vigencia. Las cuentas pueden reunir varios roles. El backend valida membresía, permiso y alcance del recurso en cada operación, incluidas descargas y exportaciones.
3. Una **sesión de clase** identifica asignación, fecha y bloque. El docente guarda el borrador con las matrículas vigentes en esa fecha. La confirmación exige un estado para cada matrícula elegible y admite reintentos sin duplicar filas. Los estados propuestos son presente, ausente, tardanza y ausencia justificada. Un registro pendiente conserva su condición de pendiente. Corregir después de confirmar requiere permiso, motivo y auditoría.
4. La institución configura escala, precisión y componentes. Los pesos deben sumar 100 %. Una nota faltante conserva NULL. La nota final ponderada se calcula con decimales y se redondea al final. Por ejemplo, 4,0 al 40 % y 3,0 al 60 % dan 3,4. Un componente obligatorio sin nota deja el resultado incompleto.
5. Rectoría o coordinación autorizada cierra el periodo cuando la configuración y las notas obligatorias están completas. El cierre bloquea edición. Una reapertura exige motivo y auditoría. El siguiente cierre crea una revisión que conserva los boletines históricos.
6. Un **informe** puede mostrar pendientes en un periodo abierto. El **boletín oficial** es un PDF privado con marca institucional, por matrícula y revisión de periodo cerrado. Reemitir para esa misma combinación debe ser idempotente.

**Roles y permisos (EDU-16, implementado).** Cada institución tiene roles base protegidos (`is_system=true`, con `system_code`) y roles personalizados. El catálogo global de permisos es de solo lectura (`code`, `description`, `delegable`). Una concesión es `(permission_code, scope)` con alcance `institution`, `assignment`, `group` u `own`; una membresía puede reunir varios roles y sus permisos efectivos son la unión de las concesiones de los roles activos en la institución activa. Gestionar roles exige `roles.manage` con alcance `institution` y `X-CSRF-Token` en las mutaciones; solo se delegan permisos delegables que el actor ya posee en el mismo alcance o en `institution`, y editar o desactivar un rol exige poder delegar todas sus concesiones actuales. Los roles base no se editan ni desactivan (`403`); desactivar un rol personalizado conserva sus permisos y asignaciones, pero deja de conceder permisos efectivos. El contrato está en [Contratos API](/docs/ingenieria/api/#edu-16) y las reglas en [Roles, permisos y responsabilidades](/docs/producto/permisos/#reglas-edu-16).

**Indicadores de referencia.** Asistencia estudiantil = (presentes + tardanzas) / registros confirmados elegibles. Cumplimiento del registro = sesiones vencidas confirmadas / sesiones esperadas vencidas no canceladas. Con ocho sesiones confirmadas de diez exigibles, el cumplimiento es 80 %. Las dos pendientes requieren seguimiento al responsable. En ambos indicadores, un denominador vacío se representa como N/D. El tratamiento de tardanzas, justificadas y vencimientos está pendiente de validación institucional.

## Diseño de ingeniería propuesto

| Área | Referencia de diseño |
|---|---|
| Interfaz | SPA responsive con React, TypeScript y Vite. Tailwind y TanStack Query propuestos. |
| Aplicación | Monolito modular por capas. Routers FastAPI y validación Pydantic, servicios de aplicación, reglas de dominio y repositorios SQLAlchemy. Contrato REST JSON bajo `/api/v1`, documentado con OpenAPI. |
| Datos | PostgreSQL OLTP, relaciones normalizadas en 3FN y migraciones Alembic. Las claves institucionales preservan el aislamiento y las restricciones únicas protegen sesión/matrícula, componente/matrícula y revisión/matrícula. La analítica del MVP usa agregaciones SQL. |
| Identidad y auditoría | Sesión opaca revocable en servidor, cookie segura y control CSRF propuestos. RBAC aplica permisos delegables más alcance. Los cambios sensibles y exportaciones registran actor, entidad y resultado. |
| Salidas | CSV filtrado por permisos y PDF en servidor con ReportLab. Conservar el historial y comprobar autorización en cada descarga. |
| Calidad y operación | pytest para dominio/API, Vitest para interfaz y Playwright para flujos completos. Docker Compose y GitHub Actions son propuestas para entornos y CI. El proveedor cloud del producto queda por acordar. Vercel es el destino del portal documental. |

Las decisiones ADR-001 a ADR-008 del maestro figuran por aprobar. Los nombres de tablas y rutas son contratos propuestos. Un ADR aprobado, una migración o un contrato vigente en el repositorio de implementación pueden concretarlos. Usar datos sintéticos en ejemplos, pruebas, prompts y demos.

## Plan de ejecución y evidencias

El roadmap del 11 de diciembre concreta la estimación preliminar del maestro. Planifica seis perfiles, 12 jornadas efectivas de seis horas en America/Bogota (sin 24 ni 31 de diciembre), 432 horas-persona brutas y 360 de foco estimadas. S1 prioriza EDU-8 (estándares); EDU-10 cubre modelo, contratos y arquitectura. Los identificadores EDU corresponden a Jira. HU identifica historias funcionales, HT tareas técnicas, EN entregables y CP casos de prueba.

| Sprint propuesto | Objetivo y hito interno | Carga obligatoria |
|---|---|---|
| S1, 11–17 dic. | Revisar estándares, alcance, contratos y prototipo. H1 el 17. | 5 actividades, 23 SP |
| S2, 18–23 dic. | Integrar el flujo del MVP, probarlo y desplegarlo por HTTPS. H2 el 23 (el 24 no se trabaja). | 21 actividades, 97 SP (incluye EDU-35 Must) |
| S3, 25–30 dic. | Trabajo efectivo desde el 28. Documentación, evidencias y defensa. H3 el 30 (el 31 no se trabaja). | 2 entregables, 8 SP |

Los 28 elementos obligatorios suman 128 SP (incluida EDU-35, asistente IA Must). Los 3 opcionales suman 15 SP (EDU-33, EDU-34, EDU-36). Los 6 futuros carecen de estimación inicial. Los SP expresan tamaño relativo. No se trabaja el 24 ni el 31 de diciembre. La sustentación quedó confirmada para el 4 de enero de 2027; la hora exacta sigue por confirmar. La decisión de capacidad (HT-007) protege los Must y recorta Should si Sprint 2 se sobrecarga. La congelación de commits se calcula con la hora oficial de RIWI.

M1 representa PM/PO y QA funcional, M2 Scrum Master/DevOps y backend, M3 backend/arquitectura y seguridad, M4 frontend/UX, M5 full stack e integración, M6 datos/BD y QA. Son perfiles propuestos. Jira mantiene responsables, estados y sprints. El maestro sugería GitHub Projects antes de que el roadmap documentara Jira y Confluence para seguimiento.

Para dar una historia por terminada se requieren criterios de aceptación, revisión, pruebas y evidencia. El maestro propone CP01–CP34. Entre los recorridos críticos están el aislamiento entre instituciones, el alcance docente, el reenvío de asistencia, el cierre con faltantes y la preservación del PDF anterior tras reabrir. CP34 recorre desde login hasta informe/boletín. El cierre académico prevé PDF técnicos separados en español e inglés, prototipo, evidencias Scrum/Git/QA e IA, demo cloud y dos pitches (comercial en inglés y técnico en español).

## Cómo responder con este contexto

- Para una historia concreta, identifica su clave y criterio, describe la regla de dominio, sus dependencias y una prueba observable. Por ejemplo, EDU-23 / HU-009 cubre guardar asistencia. EDU-24 / HU-010 cubre confirmarla. Un reenvío del mismo lote debe conservar un registro por sesión y matrícula.
- Cita documento, sección y clave Jira cuando exista. Usa el enunciado oficial de RIWI para requisitos académicos, Jira para ejecución, y los ADR y contratos aprobados para implementación. El PDF de RIWI está referenciado por el maestro y no forma parte de este módulo. Si falta una fuente vigente, identifica qué decisión queda abierta.
- Mantén separados el RAG interno del equipo y el posible asistente dentro del producto. RIWI debe aclarar la obligatoriedad de IA en el producto. Si resulta exigida, PO y equipo deben repriorizar EDU-35. Se mantienen abiertas además las políticas de escala, plazos de asistencia, cierre, delegación de permisos, retención y condiciones del piloto.

## Dónde profundizar

| Fuente analizada | Consulta recomendada |
|---|---|
| EduCentral_Documento_Maestro_v1.0.md (10 dic.) | §§2 y 5–8 para requisitos y aceptación, §§9–13 para arquitectura, datos, API y seguridad, §§16–18 para pruebas, decisiones y entrega. En el portal: Producto, Ingeniería y Entrega y decisiones. |
| EduCentral_Glosario_Tecnico_y_de_Negocio_v1.0.md (11 dic.) | §§3–4 para entidades y roles, §14 para denominadores y ejemplos, §15 para la correspondencia entre Jira y vocabulario, §16 para convenciones español/inglés. En el portal: Glosario. |
| EduCentral_Roadmap_RAG_v1.0.md (v1.0-rag, 11 dic.) | §§1–6 para capacidad, perfiles y jornadas. Anexo A para claves EDU/HU/HT/EN. Anexo B para tecnologías propuestas. Anexo C para uso interno con IA. En el portal: Plan de trabajo. |

El índice de actividades del roadmap permite localizar cada historia por su clave EDU. El portal reúne el seguimiento público en Plan de trabajo y el estado de las fuentes oficiales en Documentación oficial.
