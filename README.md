# EduCentral · Documentación del proyecto

Manual de desarrollo en español construido con Docusaurus. Reúne el documento maestro v1.0 (10 de diciembre de 2026), el glosario técnico y de negocio v1.0 y el roadmap v1.0-rag (11 de diciembre de 2026). El contenido se puede compilar desde este repositorio de forma independiente.

## Empezar

- Para entender el producto, lee el [alcance del MVP](docs/producto/mvp.md) y las [reglas académicas](docs/producto/reglas.md).
- Para trabajar una historia, localiza su clave EDU en el [índice de actividades](docs/plan/actividades.md), revisa su [vocabulario](docs/glosario/jira.md) y consulta los [criterios de aceptación](docs/producto/backlog.md).
- Para preparar a otro modelo, entrégale [contexto-ia.md](static/contexto-ia.md). Ese único archivo incluye alcance, reglas, arquitectura propuesta, sprints, decisiones pendientes y fuentes. También se descarga desde la portada.
- Para consultar todo el proyecto en un solo archivo, abre [EDUCENTRAL_DOCUMENTACION_COMPLETA.md](EDUCENTRAL_DOCUMENTACION_COMPLETA.md). Reúne el contenido completo del portal y refleja la identidad actual: la plataforma se llama **EduCentral** y la abreviatura «OS» no se usa.

## Desarrollo local

Desde la carpeta que contiene este README, usa Node.js 24.x y npm. Con nvm puedes seleccionar la versión mediante `nvm use`.

```sh
npm ci
npm start
```

Abre la URL que imprime Docusaurus (por defecto http://localhost:3000). Para probar el sitio de producción, incluido el índice de búsqueda local en español, ejecuta:

```sh
npm run build
npm run serve
```

## Publicar el manual en Vercel

1. Importa el repositorio `EduCentral-Platform/documentation_educentral_platform` como proyecto en Vercel y selecciona su raíz (`.`). Si importas un repositorio que contiene este módulo como subcarpeta, selecciona `documentation_educentral_platform` en **Root Directory**.
2. Usa Node.js 24.x. El archivo [vercel.json](vercel.json) configura el preset Docusaurus, la instalación con `npm ci`, la compilación con `npm run build` y la salida estática en `build/`.
3. Si ya tienes un dominio canónico, configura `SITE_URL` con su origen HTTPS. En Vercel la configuración también admite las variables de sistema `VERCEL_PROJECT_PRODUCTION_URL` y `VERCEL_URL`.
4. Tras desplegar, comprueba la portada, la apertura directa de `/docs/ingenieria/api/`, la búsqueda de «matrícula» y la descarga de `/contexto-ia.md`. Este despliegue sirve el manual estático. La API y la base de datos del producto tienen su propio plan de operación.

[Guía de instalación y compilación de Docusaurus](https://docusaurus.io/docs/installation) · [Configuración de proyectos en Vercel](https://vercel.com/docs/project-configuration)

## Editar y mantener el contenido

| Ruta | Contenido |
|---|---|
| `docs/arranque/` | HT-000 (EDU-8): estándares, diccionario de datos, matriz de herramientas, ADR-001/002, checklist de PR y glosario del arranque |
| `docs/oficial/` | Sección independiente de documentación oficial, con índice y navegación automática |
| `docs/producto/` | Visión, alcance, requisitos, permisos y backlog del documento maestro |
| `docs/ingenieria/` | Arquitectura, API, modelo de datos, seguridad, operación, pruebas y guía del asistente Eddi |
| `docs/entrega/` | Organización inicial, decisiones, entregables y fuentes del maestro |
| `docs/plan/` | Roadmap por sprint, actividades y anexos de referencia |
| `docs/glosario/` | Los 17 capítulos del glosario, incluidos indicadores y convenciones |
| `static/contexto-ia.md` | Síntesis autónoma para modelos |
| `EDUCENTRAL_DOCUMENTACION_COMPLETA.md` | Documento maestro consolidado con todo el portal en un único archivo |
| `sidebars.json` | Orden de lectura y páginas de índice por sección |

### Guía de actualización documental (qué evaluar, cómo hacerlo y dónde va)

Esta guía es obligatoria para cualquier cambio en este repositorio y para los `README.md` de las subcarpetas y del repo de código. Su objetivo: que cualquier persona sepa **qué revisar antes de escribir, dónde va cada contenido y cómo publicarlo sin generar conflictos**, a medida que el proyecto crezca.

#### 1. ¿Dónde va cada cosa?

| Si el cambio es… | Va en… | No va en… |
|---|---|---|
| Estándares, DoR/DoD, Git, ADR, diccionario base, matriz de herramientas | `docs/arranque/` | `README.md` (solo se enlaza) |
| Visión, alcance, MVP, MoSCoW, reglas, RBAC, backlog | `docs/producto/` | `docs/plan/` |
| Modelo de datos, API, arquitectura, seguridad, pruebas, operación | `docs/ingenieria/` | `docs/producto/` |
| Sprints, capacidad, ceremonias, riesgos, seguimiento | `docs/plan/` | `docs/entrega/` |
| Entregables, decisiones, sustentación | `docs/entrega/` | `docs/plan/` |
| Definiciones de términos | `docs/glosario/` | Cualquier otro capítulo (solo se enlaza) |
| Documentos emitidos por RIWI o PDFs públicos | `docs/oficial/` + `static/oficial/` | `docs/producto/` |
| Contrato OpenAPI o DDL descargable | `static/edu10/` (o la carpeta del entregable) | Pegado completo dentro de una página |
| Síntesis para modelos de IA | `static/contexto-ia.md` | Un archivo nuevo paralelo |
| Documento consolidado de todo el portal | `EDUCENTRAL_DOCUMENTACION_COMPLETA.md` (**generado, no editar a mano**) | Edición manual |

Regla de oro: **una sola fuente de verdad por tema**. Si un dato ya vive en un módulo, los demás solo lo enlazan; nunca se copia y se deja divergir.

#### 2. Qué evaluar antes de escribir (criterios)

Antes de editar, responde por escrito en el PR (o descarta el cambio si falla alguna):

1. **Clave y origen:** ¿a qué historia EDU/HU/HT/CP responde? Sin clave Jira no hay cambio documental.
2. **Decisión aprobada vs. propuesta:** ¿esto ya lo aprobó el PO/equipo o es solo una propuesta? Lo propuesto se marca **«Propuesta — pendiente de aprobación»**; nunca se presenta como decisión tomada.
3. **Módulo correcto:** ¿va en el módulo de la tabla anterior? Si dudas entre dos, enlaza desde el principal en vez de duplicar.
4. **Duplicidad:** busca el tema (`rg`) antes de escribir. Si ya existe, se actualiza ese archivo; no se crea otro.
5. **Contradicciones:** ¿choca con HT-000/ADR vigentes o con una decisión cerrada (UUID v4, RLS, IA Must, sustentación 4/01/2027)? Si choca, el cambio es una **enmienda de ADR**, no una edición silenciosa.
6. **Datos:** solo sintéticos en ejemplos. Nada de secretos, tokens, contraseñas ni datos personales reales.
7. **Actualizaciones derivadas:** si cambia alcance, capacidad o una decisión, también se actualizan `static/contexto-ia.md`, el corte documental y, tras el merge, el maestro consolidado.

#### 3. Cómo hacerlo (flujo obligatorio)

1. Crea tu rama desde `main` actualizado: documentación → `docs/EDU-<id>-<slug>`; código → `feat/EDU-<id>-<slug>`, `fix/BUG-<id>`.
2. Edita **solo los archivos de tu tarea** (uno o dos módulos). Usa `git add` por ruta, nunca `git add -A` a ciegas; revisa `git status` antes del commit.
3. Commits en inglés, Conventional Commits con clave: `docs(EDU-10): add data modeling page`.
4. Markdown en español; código, tablas, campos y JSON en inglés con `snake_case`; fechas ISO 8601; la plataforma se llama **EduCentral** (sin la abreviatura «OS»); enlaces internos con formato `/docs/.../`.
5. Valida antes de subir: `npm run build` en verde, sin marcadores `<<<<<<<`, sin enlaces rotos, y —si tocaste código— lint/tests/build del repo de código también en verde.
6. Abre el PR en español con la plantilla: Objetivo, Historia (clave EDU-××), Cambios, Pruebas, Evidencia, Seguridad, Base de datos y Checklist DoD. Adjunta salidas (build/pruebas) como evidencia.
7. Pide revisión a **otra persona** (nadie aprueba su propio PR). Cambios de datos/seguridad los revisan además backend/datos.
8. Tras mergear: enlaza el PR en la historia de Jira, registra la aprobación y, si el cambio es de alcance, actualiza `docs/plan/seguimiento.md`.

#### 4. Qué revisar como aprobador (checklist del revisor)

- [ ] La clave Jira existe y el cambio responde a esa historia.
- [ ] Está en el módulo correcto y no duplica otra página (una sola fuente de verdad).
- [ ] Lo aprobado está como decisión; lo propuesto está marcado como propuesta.
- [ ] No contradice HT-000, ADR-001/002 ni decisiones cerradas, o trae la enmienda correspondiente.
- [ ] Solo datos sintéticos; sin secretos ni datos personales.
- [ ] `npm run build` en verde; enlaces `/docs/.../` funcionando.
- [ ] PR pequeño, de un solo propósito, con evidencia adjunta y commits correctos.

#### 5. Criterios para los `README.md` (este repo, subcarpetas y repo de código)

Un README responde en 1 minuto: **qué es, cómo se ejecuta y dónde está el detalle**. Por eso:

- **Debe tener:** título, propósito en 2–3 líneas, requisitos, comandos de inicio rápido, comandos de calidad/pruebas, variables de entorno (nombres, nunca valores), estructura de carpetas y enlace al módulo del portal donde vive el detalle.
- **No debe tener:** el diccionario de datos completo, reglas de negocio copiadas, decisiones de arquitectura desarrolladas ni históricos de versiones (eso vive en `docs/`; el README **enlaza**, no duplica).
- **Al crecer el proyecto:** si una carpeta gana subcarpetas, el README mantiene el mapa actualizado; si un comando cambia, se actualiza el README en el mismo PR que cambia el comando. README desactualizado = PR no aprobado.
- **Este README** es la entrada al repo de documentación: no se llena de contenido de producto; cualquier tema nuevo se documenta en su módulo y aquí solo se enlaza.

#### 6. Archivos con dueño único (evitar conflictos)

| Archivo | Regla |
|---|---|
| `EDUCENTRAL_DOCUMENTACION_COMPLETA.md` | Generado por script (`/tmp/opencode/gen-master.js` o el documentado en el repo). **No editar a mano**; regenerar tras mergear cambios de `docs/`. |
| `sidebars.json` | Solo agregar la línea de tu página; avisar antes de tocarlo. Es el archivo que más conflictos genera. |
| `docusaurus.config.js`, `package.json`, `package-lock.json`, `vercel.json` | Cambio mínimo y con aviso; nunca reformateo masivo. |
| `static/contexto-ia.md` | Lo actualiza quien cambia alcance/decisiones, en el mismo PR. |

### Incorporar un documento oficial

Añade una página Markdown en `docs/oficial/` con el título, la entidad emisora, la fecha y la versión del documento. Si incluye un PDF público, guárdalo en `static/oficial/` y enlázalo como `/oficial/nombre-del-archivo.pdf`. Actualiza el [índice oficial](docs/oficial/indice.md) con el enlace al documento. Docusaurus incorpora la página a la navegación de esta sección al compilar.

Registra los avances en [Seguimiento público](docs/plan/seguimiento.md) con su fecha y evidencia consultable. Para citar una actividad, utiliza la clave EDU y el índice público del manual.

## Chat del manual en Vercel

La función `api/chat.js` recupera hasta tres fragmentos de los Markdown públicos y devuelve la respuesta con enlaces locales. Cada pregunta es independiente. La documentación se puede navegar sin configurar el chat.

En **Project Settings → Environment Variables**, configura las cinco variables de [.env.example](.env.example) para los entornos que usarán el asistente. Configura `CHAT_API_URL` con el endpoint de OpenRouter, `CHAT_API_KEY` con tu clave secreta y `CHAT_MODEL` con el identificador completo del modelo elegido. Comprueba que ese modelo aparezca como gratuito en OpenRouter y esté disponible para tu cuenta. La URL y el token de escritura de Upstash Redis habilitan el límite de consumo compartido. El proveedor recibe la pregunta y los fragmentos. Redis conserva contadores temporales y un identificador derivado de la IP mediante HMAC. La función no guarda historiales.

Para rotar la credencial, actualiza `CHAT_API_KEY` y vuelve a desplegar. Si cambias de proveedor, actualiza también `CHAT_API_URL`, `CHAT_API_KEY` y `CHAT_MODEL`. Verifica una consulta en el despliegue nuevo antes de revocar la clave anterior. Usa credenciales y bases separadas para Preview y Production si necesitas presupuestos independientes.

El límite compartido por base es de 100 solicitudes al modelo en 24 horas desde la primera reserva y 6 por cliente en 60 segundos. Cada entrada admite 500 caracteres y la salida se limita a 3000 tokens. Un fallo de Redis bloquea el acceso al modelo. Una reserva cuenta incluso si el proveedor falla. Configura además el presupuesto monetario en el proveedor según el precio del modelo.

Para probar la API localmente usa `vercel dev` con las variables en `.env.local`. `npm start` y `npm run serve` sirven la interfaz de Docusaurus. En Preview comprueba una pregunta con fuentes, una pregunta sin coincidencias y el mensaje de límite al superar la cuota.
