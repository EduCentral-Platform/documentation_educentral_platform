---
title: Asistente Eddi
sidebar_label: Chat Eddi
description: Guía de desarrollo y configuración del asistente público que orienta a visitantes sobre el proyecto EduCentral.
---

## Propósito

Eddi es el guía virtual del manual público. Orienta a desarrolladores, integrantes del equipo y otras personas sobre el producto, las reglas, la arquitectura y la planificación. Al iniciar, saluda y ofrece ejemplos para descubrir qué preguntas puede responder.

El asistente consulta el contenido Markdown publicado en este portal. Recupera hasta tres fragmentos pertinentes y los envía junto con la pregunta a un proveedor compatible con Chat Completions. Incluye enlaces a las secciones que respaldan la respuesta. Si no encuentra material relevante, devuelve una respuesta local sin consultar el modelo.

## Recorrido de una consulta

1. El visitante abre el chat y escribe una pregunta de hasta 500 caracteres.
2. La función de Vercel valida método, origen, formato y tamaño de entrada.
3. La búsqueda local compara los términos de la pregunta con los documentos públicos. Si no encuentra coincidencias suficientes, el modelo no recibe una solicitud.
4. Upstash Redis aplica el límite compartido de consultas antes de llamar al modelo.
5. La función envía a OpenRouter la pregunta y un máximo de tres fragmentos relevantes. El modelo no accede a la base de datos del producto, consulta Jira ni ejecuta acciones.
6. La respuesta tiene un límite de 3000 tokens, suficiente para el razonamiento interno del modelo. La interfaz presenta los documentos de origen.

La aplicación no conserva el historial del chat. La IP se convierte en un identificador HMAC para el contador temporal de frecuencia. El proveedor recibe la pregunta y los fragmentos seleccionados. No incluyas nombres, expedientes, notas individuales, datos reales de estudiantes, tokens ni secretos en preguntas o documentación pública.

## Configuración de proveedores

La integración compatible separa la URL, la credencial y el modelo. Para OpenRouter, configura las siguientes variables en Vercel:

| Variable | Contenido |
|---|---|
| `CHAT_API_URL` | Endpoint de Chat Completions. OpenRouter usa `https://openrouter.ai/api/v1/chat/completions`. |
| `CHAT_API_KEY` | Clave API del lado servidor. Nunca se incorpora al código del navegador ni al repositorio. |
| `CHAT_MODEL` | Identificador exacto del modelo, con `:free` cuando aplique. |
| `KV_REST_API_URL` | URL REST de la base Redis compartida para los límites. |
| `KV_REST_API_TOKEN` | Token REST de acceso a esa base. Mantenerlo privado. |

La clave API, el token REST y cualquier otro valor secreto se guardan exclusivamente en la configuración privada de Vercel. `.env.example` contiene nombres de variables sin credenciales reales.

Para usar OpenRouter, selecciona un modelo gratuito disponible en tu cuenta y guarda su identificador en `CHAT_MODEL`. El catálogo, los proveedores disponibles y sus límites pueden cambiar. La clave de OpenRouter puede tener su propio límite de crédito, independiente de los límites de la aplicación.

Para cambiar a otro proveedor compatible, actualiza `CHAT_API_URL`, `CHAT_API_KEY` y `CHAT_MODEL` en Vercel. Despliega y prueba una consulta antes de revocar la clave anterior.

## Límites de consumo

El servicio limita cada entrada a 500 caracteres, selecciona un máximo de tres fragmentos, reserva hasta 3000 tokens para la respuesta y cancela solicitudes que excedan el tiempo máximo. Upstash aplica hasta 6 solicitudes por cliente en 60 segundos y hasta 100 llamadas globales por ventana de 24 horas. Cada llamada se reserva antes de contactar al proveedor. Si Redis no responde, la función no llama al modelo.

Estos límites son barreras de aplicación y no garantizan un máximo de facturación. Configura también un límite de crédito para la clave de OpenRouter y revisa los controles de uso de tu cuenta. Las tarifas, cuotas y disponibilidad de los modelos gratuitos dependen de las condiciones vigentes del proveedor.

## Alcance de Eddi

- No consulta datos de usuarios ni la base de datos de la plataforma educativa.
- No ejecuta SQL, herramientas, escrituras, cambios de permisos ni despliegues.
- No confirma que un hito se completó sin evidencia publicada.
- No reemplaza las decisiones del equipo ni los criterios oficiales de evaluación.
- No recibe claves API ni secretos desde el navegador.

## Verificación antes de publicar

- Consultar un concepto y comprobar que muestra fuentes internas pertinentes.
- Preguntar algo fuera de la documentación y comprobar que responde que no encontró la información sin consultar el modelo.
- Comprobar que origen no autorizado, método incorrecto, JSON inválido y texto superior al límite se rechazan.
- Superar los límites de frecuencia y verificar la respuesta de cuota agotada.
- Simular errores y timeout de OpenRouter y Redis. Confirmar que se muestra un mensaje sin detalles internos.
- Revisar el uso del proveedor y confirmar que no se hayan enviado datos sensibles.
