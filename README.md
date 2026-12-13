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
| `docs/oficial/` | Sección independiente de documentación oficial, con índice y navegación automática |
| `docs/producto/` | Visión, alcance, requisitos, permisos y backlog del documento maestro |
| `docs/ingenieria/` | Arquitectura, API, modelo de datos, seguridad, operación, pruebas y guía del asistente Eddi |
| `docs/entrega/` | Organización inicial, decisiones, entregables y fuentes del maestro |
| `docs/plan/` | Roadmap por sprint, actividades y anexos de referencia |
| `docs/glosario/` | Los 17 capítulos del glosario, incluidos indicadores y convenciones |
| `static/contexto-ia.md` | Síntesis autónoma para modelos |
| `EDUCENTRAL_DOCUMENTACION_COMPLETA.md` | Documento maestro consolidado con todo el portal en un único archivo |
| `sidebars.json` | Orden de lectura y páginas de índice por sección |

Edita el capítulo correspondiente conservando su referencia de origen y los identificadores Jira, HU, HT y CP. Para añadir un capítulo, registra su ruta en la sección de `sidebars.json`. Si cambia el alcance o se aprueba una decisión, actualiza el capítulo, el contexto para IA y el corte documental. Los estados y asignaciones se consultan en Jira. Ejecuta `npm run build` para validar las rutas internas y generar el índice de búsqueda.

### Incorporar un documento oficial

Añade una página Markdown en `docs/oficial/` con el título, la entidad emisora, la fecha y la versión del documento. Si incluye un PDF público, guárdalo en `static/oficial/` y enlázalo como `/oficial/nombre-del-archivo.pdf`. Actualiza el [índice oficial](docs/oficial/indice.md) con el enlace al documento. Docusaurus incorpora la página a la navegación de esta sección al compilar.

Registra los avances en [Seguimiento público](docs/plan/seguimiento.md) con su fecha y evidencia consultable. Para citar una actividad, utiliza la clave EDU y el índice público del manual.

## Chat del manual en Vercel

La función `api/chat.js` recupera hasta tres fragmentos de los Markdown públicos y devuelve la respuesta con enlaces locales. Cada pregunta es independiente. La documentación se puede navegar sin configurar el chat.

En **Project Settings → Environment Variables**, configura las cinco variables de [.env.example](.env.example) para los entornos que usarán el asistente. Configura `CHAT_API_URL` con el endpoint de OpenRouter, `CHAT_API_KEY` con tu clave secreta y `CHAT_MODEL` con el identificador completo del modelo elegido. Comprueba que ese modelo aparezca como gratuito en OpenRouter y esté disponible para tu cuenta. La URL y el token de escritura de Upstash Redis habilitan el límite de consumo compartido. El proveedor recibe la pregunta y los fragmentos. Redis conserva contadores temporales y un identificador derivado de la IP mediante HMAC. La función no guarda historiales.

Para rotar la credencial, actualiza `CHAT_API_KEY` y vuelve a desplegar. Si cambias de proveedor, actualiza también `CHAT_API_URL`, `CHAT_API_KEY` y `CHAT_MODEL`. Verifica una consulta en el despliegue nuevo antes de revocar la clave anterior. Usa credenciales y bases separadas para Preview y Production si necesitas presupuestos independientes.

El límite compartido por base es de 100 solicitudes al modelo en 24 horas desde la primera reserva y 6 por cliente en 60 segundos. Cada entrada admite 500 caracteres y la salida se limita a 3000 tokens. Un fallo de Redis bloquea el acceso al modelo. Una reserva cuenta incluso si el proveedor falla. Configura además el presupuesto monetario en el proveedor según el precio del modelo.

Para probar la API localmente usa `vercel dev` con las variables en `.env.local`. `npm start` y `npm run serve` sirven la interfaz de Docusaurus. En Preview comprueba una pregunta con fuentes, una pregunta sin coincidencias y el mensaje de límite al superar la cuota.
