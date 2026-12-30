# Perfiles de permisos, extensibilidad y descubrimiento de herramientas de Horizun Revit MCP

Horizun Revit MCP tiene tres perfiles de permisos: `safe_write` (el predeterminado: ediciones tipadas y verificadas dentro del modelo), `full_write` (agrega archivos, exportación y documentos) y `unsafe_code` (agrega Python habilitado por el dueño del equipo). El perfil y los paquetes de herramientas activos deciden qué herramientas lista una sesión. Esta página explica los perfiles, los planes componibles, el acceso a Python y cómo un cliente descubre herramientas y esquemas exactos.

*Última actualización: diciembre de 2026.* · [Volver al README](../README.es.md) · [English](PERMISSIONS-AND-DISCOVERY.md)

## Extensibilidad, permisos y descubrimiento de herramientas

**Componer flujos nuevos:** `horizun_execute_plan` conecta hasta 100 acciones
tipadas con resultados previos y dependencias nombradas, con reversión del grupo
de transacciones. Los estándares, catálogos y reglas CAD del proyecto se reciben
como entradas. **Ampliar a trabajo personalizado de la API:** el propietario
puede habilitar `horizun_execute_python` para Python generado por el cliente,
incluida la biblioteca estándar, preflight y evidencia estructurada del script.
La concesión Python ON/OFF persiste hasta revocarla. Los resultados Python son
autorreportados y mantienen `host_verified: false`.

Estos perfiles se midieron contra el binario **1.3.3** (histórico; las cifras vigentes están en la tabla de arriba), con configuraciones
aisladas y llamadas MCP reales a `tools/list`:

| Perfil y paquetes | Herramientas anunciadas | Motivo |
|---|---:|---|
| `safe_write`, todos los paquetes, Python apagado | 70 | Trabajo habitual dentro del modelo; filtra herramientas de efectos externos |
| `full_write`, todos los paquetes, Python apagado | 79 | Añade operaciones de archivos, exportación, documentos y otros efectos externos |
| `unsafe_code`, todos los paquetes, Python habilitado | 80 | Catálogo completo, incluido Python personalizado |
| `safe_write`, solo `core` | 4 | Selección mínima deliberada de conexión y gestión de trabajos |

Una sesión con menos herramientas puede estar correctamente configurada para un
trabajo concreto. Consulta `horizun_health` y el recurso
`horizun://security/current-profile` antes de comparar una sesión con el catálogo
completo. Los propietarios controlan los permisos; un evaluador puede leer este
catálogo sin habilitar ejecución arbitraria de código.

En clientes compatibles, el servidor también ofrece MCP Resources, Prompts,
Completions, logging y Tasks durables. Los recursos exponen el contrato compilado,
identidad del build, perfil efectivo y guía de flujos BIM. Los prompts nombrados
cubren control de calidad de familias, documentación de habitaciones, auditorías y entregas.
Estas funciones del protocolo y sus prompts son adicionales al recuento de herramientas.
Los esquemas de `tools/list` van abreviados; el exacto está en `horizun://contract/tools/{tool}`
(o `.../{tool}/{variant}` para un `kind` de `create_elements` o una operación de
`document_session`), y una llamada fallida que lo incumple nombra la ruta que falla y esa URI
(con `structuredContent.schema_help` cuando la respuesta es estructurada) ([detalles](TOOLS-EXTENDED.md#advertised-schemas-and-the-contract)).

Los paquetes de herramientas, consultas compactas/resumidas, selección de campos
y trabajos durables permiten gestionar contexto y operaciones largas. Las
llamadas usan una cola FIFO acotada de 16 plazas; se pueden cancelar antes de
ejecutarse. Las operaciones largas exponen un ID persistente y estado consultable.
[Arquitectura](ARCHITECTURE.md).
