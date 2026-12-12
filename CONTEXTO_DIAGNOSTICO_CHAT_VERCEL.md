# Contexto para diagnosticar Eddi en Vercel

## Objetivo

Continuar la revisión del asistente Eddi de EduCentral desde una sesión autenticada de Vercel en el navegador Brave. Identificar por qué las preguntas respondibles terminan en el mensaje «El asistente no está disponible en este momento», verificar el despliegue y comunicar el diagnóstico sin solicitar ni exponer secretos.

## Proyecto y servicio

- Proyecto Vercel: `documentation-educentral-platform`
- Cuenta/equipo indicado en la URL del panel: `barrera-daniel-jpgs-projects`
- Repositorio: `EduCentral-Platform/documentation_educentral_platform`
- Rama principal: `main`
- Sitio público: https://documentation-educentral-platform.vercel.app/
- Función del chat: `POST /api/chat/`
- Modelo previsto: `meta/muse-ember-1.1:free` en OpenRouter.
- El backend admite cambiar proveedor y modelo mediante variables de entorno.

## Estado comprobado desde el sitio público

Se enviaron solicitudes de prueba sin credenciales privadas y con el origen público del sitio:

- `GET /api/chat/` devuelve **405** y permite POST. La ruta de la función existe.
- Una pregunta fuera del contenido devuelve **200** con «No encontré esa información en el manual» y fuentes vacías. La búsqueda local y la respuesta sin llamada al proveedor funcionan.
- Una pregunta sobre EduCentral que sí coincide con el manual devuelve **503** con el mensaje genérico de indisponibilidad.

Esto sitúa el fallo después de la recuperación de documentos, durante la comprobación de configuración, la conexión con Upstash Redis o la solicitud a OpenRouter. La API actual agrupa esos errores en una respuesta genérica y no expone cuál ocurrió.

## Código relevante

La función `api/chat.js` hace lo siguiente:

1. Acepta solo POST con JSON y una pregunta de hasta 500 caracteres.
2. Busca términos en archivos Markdown de `docs/` y selecciona un máximo de tres fragmentos de aproximadamente 1000 caracteres.
3. Si no encuentra fragmentos relevantes, termina con una respuesta local sin consumir tokens.
4. Requiere `CHAT_API_KEY`, `CHAT_MODEL`, `UPSTASH_REDIS_REST_URL` y `UPSTASH_REDIS_REST_TOKEN`. También necesita una URL HTTPS válida en `CHAT_API_URL`.
5. Reserva límites en Redis mediante REST antes de llamar al proveedor.
6. Envía el contexto seleccionado a Chat Completions con un máximo de 280 tokens de respuesta.

Límites configurados: 6 consultas por identificador de cliente cada 60 segundos y 100 consultas globales cada 24 horas. Si Redis falla, la función no llama al modelo. El proveedor recibe la pregunta y los fragmentos seleccionados. No se guarda historial de conversación.

## Variables que deben existir

En Vercel → Project → Settings → Environment Variables, comprueba solo los **nombres** y los **entornos asignados**:

| Variable | Uso |
|---|---|
| `CHAT_API_URL` | Endpoint del proveedor. Para OpenRouter: `https://openrouter.ai/api/v1/chat/completions`. |
| `CHAT_API_KEY` | Clave privada de OpenRouter. |
| `CHAT_MODEL` | Identificador del modelo, por ejemplo `meta/muse-ember-1.1:free`. |
| `UPSTASH_REDIS_REST_URL` | URL REST de la base Redis enlazada. |
| `UPSTASH_REDIS_REST_TOKEN` | Token privado REST de esa base. |

Deben estar en **Production** para el dominio público. Añade **Preview** si se prueba en despliegues de preview. Después de crear o cambiar variables, hace falta desplegar de nuevo para que la función reciba esos valores.

No abrir, copiar, registrar ni pedir por chat los valores secretos. No compartir capturas que los muestren. Si una clave se revela, revocarla y crear otra.

## Pasos desde el navegador Brave

1. Abrir el proyecto de Vercel y confirmar que se trata de `documentation-educentral-platform`.
2. Revisar los nombres de las cinco variables y que estén asignadas a Production. No hace falta ver ni copiar sus valores.
3. Revisar Deployments y confirmar cuál es el despliegue asociado al dominio público y a la rama `main`.
4. Abrir los logs de la Function `/api/chat` del despliegue de Production y buscar una invocación reciente que coincida con una pregunta sobre el MVP.
5. Usar el resultado de logs para distinguir entre configuración incompleta, fallo de Redis, rechazo o límite de OpenRouter, timeout u otro error. La función actualmente no registra el error capturado, así que algunos fallos podrían no aparecer con detalle.
6. Si el problema es una variable ausente, añadirla en Vercel como Secret cuando sea una credencial, seleccionar Production y crear un nuevo despliegue.
7. Probar la URL pública con tres consultas: una pregunta documentada, una pregunta fuera del contenido y un método GET. Esperado: respuesta con fuentes, respuesta local sin invocar el modelo y HTTP 405.
8. Si las variables están correctas y el log no identifica el problema, añadir logging de servidor sanitizado que registre solo una categoría de error (por ejemplo, `redis_unavailable`, `provider_rejected`, `provider_timeout` o `configuration_missing`). Nunca registrar claves, tokens, cuerpos de petición, preguntas ni respuestas. Desplegar y repetir una consulta.

## Restricciones para el diagnóstico

- El panel de Vercel redirigió a Login al intentar abrirlo desde el navegador in-app de Codex.
- El navegador Brave no estaba disponible en la sesión de automatización anterior. El usuario pidió volver a conectarse usando Brave. Continuar cuando Brave aparezca como navegador accesible y su sesión esté autenticada.
- No se ha confirmado la causa exacta del HTTP 503, porque no se pudieron consultar los registros ni inspeccionar las variables privadas.
- La hipótesis principal es que falte una de las variables de Upstash o que no esté asignada a Production. OpenRouter y los tiempos de espera también deben comprobarse en logs.
- El usuario había creado una clave OpenRouter con crédito limitado. Nunca incorporar esa clave a este archivo.
- Mantener el contenido público libre de enlaces a Jira y secretos.

## Criterio de resolución

Una consulta del manual devuelve una respuesta breve con fuentes internas. Una pregunta sin coincidencias no consume una llamada a OpenRouter. Los errores de cuota, Redis o proveedor muestran una respuesta segura y los logs permiten identificar la categoría sin revelar datos sensibles.
