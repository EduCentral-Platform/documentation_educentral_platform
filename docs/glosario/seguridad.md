---
title: "10. Seguridad, privacidad y auditoría"
sidebar_label: "Seguridad y privacidad"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 10*

| Término | Definición y aplicación en EduCentral |
|---|---|
| **Autenticación (AuthN)** | Verifica quién es el usuario, por ejemplo con credenciales. |
| **Autorización (AuthZ)** | Verifica qué operación y recursos puede utilizar tras autenticarse. |
| **Sesión de autenticación** | Contexto de identidad activo con expiración y revocación. Distinta de `class_sessions`. |
| **Token de sesión opaco** | Identificador aleatorio cuyo significado y validez controla el servidor. Propuesta para el MVP, no JWT obligatorio. |
| **Hash** | Transformación unidireccional; para contraseñas se utiliza un algoritmo especializado con sal y costo adecuados. |
| **Argon2id** | Algoritmo de hashing de contraseñas propuesto; no guarda la contraseña en texto plano. |
| **Salt (sal)** | Valor único por contraseña que evita que hashes iguales revelen contraseñas iguales y dificulta ataques precalculados. |
| **Cifrado** | Transformación reversible con clave para proteger confidencialidad. No es lo mismo que hashing. |
| **Cookie HttpOnly / Secure / SameSite** | HttpOnly restringe acceso JavaScript; Secure exige HTTPS; SameSite controla envío en contextos entre sitios. |
| **Expiración / revocación** | Fin automático de validez o invalidación explícita de una sesión. Logout y desactivación deben revocar según diseño. |
| **CSRF** | Ataque que induce peticiones con la sesión de otra persona; proteger escrituras con controles apropiados, incluyendo token CSRF. |
| **XSS** | Inyección de código en páginas vistas por usuarios. Escapar salida y evitar HTML inseguro. |
| **SQL injection** | Manipulación de consultas mediante entradas maliciosas; usar consultas parametrizadas y validación. |
| **CORS** | Política del navegador sobre acceso entre orígenes. No es un sistema de autorización; configurar orígenes permitidos cuando aplique. |
| **IDOR / BOLA** | Acceso indebido a objetos cambiando identificadores. Comprobar autorización sobre cada recurso, incluso con UUID. |
| **Aislamiento de tenants** | Impedir lectura, modificación o exportación entre instituciones no autorizadas. Probar A contra B. |
| **RLS (Row Level Security)** | Control de acceso por fila de PostgreSQL. Se habilita como defensa en profundidad (decisión del 14/12/2026); no sustituye la autorización de aplicación. |
| **Escalamiento de privilegios** | Obtener permisos superiores a los permitidos. Un administrador no puede autoconcederse acceso del operador SaaS. |
| **PII / datos personales** | Información relativa a una persona identificada o identificable, como nombre y documento. Minimizar exposición. |
| **Datos sensibles** | Información que requiere tratamiento especialmente cuidadoso, por ejemplo salud u orientación psicológica. No incluir en boletines ni prompts. |
| **Minimización de datos** | Recoger y mostrar solo lo necesario para una finalidad autorizada. |
| **Finalidad** | Propósito específico para el que se trata la información; no reutilizar expedientes indiscriminadamente. |
| **Privacidad desde el diseño** | Incorporar protección de datos desde arquitectura, permisos, pruebas y ciclo de vida. |
| **Auditoría (audit trail)** | Registro de actor, fecha, acción, recurso y resultado para operaciones sensibles, lecturas protegidas y exportaciones. |
| **Append-only lógico** | Eventos de auditoría que no se editan ni borran por el flujo ordinario. No implica inmutabilidad criptográfica. |
| **Log técnico** | Evento para diagnóstico y observabilidad. Debe evitar credenciales y datos personales innecesarios. |
| **Sanitización** | Eliminar o neutralizar datos peligrosos o sensibles en salida, logs y archivos. |
| **CSV injection** | Campos exportados que pueden interpretarse como fórmulas al abrirse en hojas de cálculo; neutralizar conforme a política. |
| **Secret / secreto** | Credencial de DB, clave de API u otro dato de acceso protegido. No guardar en Git, chats, logs o prompts. |
| **TLS** | Protocolo que protege confidencialidad e integridad de datos en tránsito. |
| **Archivo privado** | PDF o respaldo que exige autorización de descarga; no exponer URL pública permanente. |
| **Upload seguro** | Validar tamaño, formato real y contenido de archivos. Logos PNG/JPEG validados según propuesta. |
| **Ley 1581 de 2012** | Marco colombiano de protección de datos personales señalado en el documento maestro. Antes de piloto real, revisar normativa aplicable, menores y responsabilidades con asesoría jurídica. |

**Reglas mínimas:** solo datos sintéticos en demo; no enviar expedientes reales a proveedores de IA; la identidad institucional se deriva de la sesión validada, no del campo `institution_id` enviado por el navegador; RLS habilitado como defensa en profundidad; ocultar un botón nunca reemplaza autorización en API.
