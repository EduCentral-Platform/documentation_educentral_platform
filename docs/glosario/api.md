---
title: "8. Backend, API y lógica de negocio"
sidebar_label: "Backend y API"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 8*

| Término | Definición y aplicación en EduCentral |
|---|---|
| **API (Application Programming Interface)** | Interfaz contractual para comunicar sistemas. El frontend usa la API para leer y ejecutar operaciones autorizadas. |
| **REST** | Estilo de arquitectura de servicios orientado a recursos y uso de semántica HTTP; la API propuesta es REST bajo `/api/v1`. |
| **HTTP / HTTPS** | Protocolo de comunicación web; HTTPS incorpora TLS para proteger transporte. |
| **Endpoint** | Ruta y método que identifican una operación: `POST /api/v1/periods/{id}/close`. |
| **Request / response** | Petición del cliente y respuesta del servidor, con datos y códigos de estado. |
| **JSON** | Formato de intercambio estructurado, usado en cuerpos de API. |
| **Payload** | Contenido enviado en una petición o respuesta. |
| **Header** | Metadato HTTP, por ejemplo `Content-Type` o cabecera de protección CSRF. |
| **Path parameter / query parameter** | Valor dentro de la ruta (`{id}`) o de la consulta (`?period_id=...`). Todos se validan. |
| **CRUD** | Create, Read, Update, Delete. Crear, leer, modificar y eliminar/desactivar; no describe por sí solo lógica de negocio. |
| **GET / POST / PUT / PATCH / DELETE** | Consultar; crear/ejecutar acción; reemplazar o guardar recurso/lote definido; modificar parcialmente; eliminar/desactivar según contrato. |
| **Contrato API** | Acuerdo de rutas, métodos, campos, tipos, permisos, códigos y ejemplos que frontend y backend respetan. |
| **OpenAPI** | Especificación legible por herramientas que describe la API. FastAPI puede generarla automáticamente. |
| **Swagger UI** | Interfaz interactiva para consultar y probar OpenAPI; no es la especificación en sí. |
| **DTO / esquema de entrada-salida** | Estructura que transporta datos sin exponer directamente todos los atributos del modelo persistente. |
| **Validación de esquema** | Comprobar tipos, formatos y obligatoriedad. Pydantic en servidor; Zod puede asistir al cliente. |
| **Validación de negocio** | Comprobar reglas del dominio: pesos suman 100 %, periodo abierto, docente autorizado, etc. |
| **Regla de negocio** | Restricción o comportamiento que refleja necesidades institucionales; debe ser verificable y acordado. |
| **Middleware** | Componente que participa transversalmente en el procesamiento de peticiones, como logging o correlación. |
| **Manejo de errores** | Respuesta controlada y comprensible sin exponer secretos ni trazas internas al usuario. |
| **Request ID** | Identificador de correlación para investigar una petición en logs y auditoría. |
| **Paginación** | Dividir listados en páginas con límites; propuesta de 50 por defecto y 100 máximo. |
| **Filtro / ordenamiento** | Selección y orden de resultados por parámetros permitidos, manteniendo el scope. |
| **Rate limiting** | Límite de frecuencia de peticiones para reducir abuso y consumo no controlado. |
| **ASGI** | Interfaz entre aplicación Python y servidor web asincrónico, utilizada por FastAPI. |
| **Timeout** | Tiempo máximo de espera de una operación o proveedor. Debe gestionarse de forma segura. |
| **Reintento (retry)** | Repetición controlada ante fallos temporales, considerando idempotencia y evitando duplicados. |
| **Acción atómica** | Operación que se completa toda o no se aplica; por ejemplo confirmar una sesión o importar un lote validado. |
| **Estado de dominio** | Situación válida de una entidad (abierto/cerrado, borrador/confirmada), con transiciones autorizadas. No confundir con estado de Jira. |

### Códigos HTTP de consulta rápida

| Código | Uso acordado en el diseño inicial |
|---|---|
| 200 | Operación exitosa con respuesta. |
| 201 | Recurso creado. |
| 204 | Éxito sin cuerpo. |
| 401 | Falta una sesión válida. |
| 403 | Autenticado, pero sin permiso suficiente. |
| 404 | Recurso no encontrado o no visible según política para no revelar datos. |
| 409 | Conflicto, por ejemplo cierre incompleto, estado incompatible o duplicado. |
| 422 | Datos de entrada inválidos. |
| 429 | Límite de peticiones alcanzado. |
| 500 | Error interno con mensaje sanitizado y registro para diagnóstico. |
