# Usar Horizun Revit MCP con modelos locales pequeños (Ollama, qwen3:8b)

Horizun Revit MCP tiene un modo de esquema local para modelos de lenguaje pequeños que corren en tu propio computador, como `qwen3:8b` con Ollama. Anuncia hasta 11 herramientas esenciales con descripciones cortas, para que la lista quepa en un contexto de 16.384 tokens. Esta página da la configuración y los tamaños medidos.

*Última actualización: diciembre de 2026.* · [Volver al README](../README.es.md) · [English](LOCAL-MODELS.md)

## Modelos locales pequeños (Ollama / qwen3:8b)

Configura `HORIZUN_SCHEMA_MODE=local` (o `HORIZUN_PROFILE=local`) en el **proceso
del servidor MCP** y `qwen3:8b` con `options.num_ctx=16384` en las llamadas de tu
agente a Ollama. El listado ofrece hasta 11 herramientas esenciales, incluidas
buscar/describir/ejecutar, con argumentos comunes y descripciones de máximo
200 caracteres. Se mantienen los permisos y toolsets activos; con `safe_write`
se publican actualmente 10 de esas herramientas.
Los argumentos avanzados y el resto del catálogo siguen disponibles mediante
`horizun_describe_tool` y `horizun_call_tool`. Busca con `horizun_list_tools`,
por ejemplo `query="contar muros"` o `query="count walls"`.

La búsqueda devuelve hasta tres coincidencias relevantes, también parciales, como
`create_sheet`, `place_view`, `tag de puertas visibles` y `planta`.
Antes de usar un ID de vista o nivel, llama `get_document_info` con
`{"operation":"context","max_rows":100}`. Lista niveles (ID, nombre, elevación en metros)
y vistas no plantilla (ID, nombre, tipo, nivel asociado); sigue `next_offset` hasta null.
Los errores de vista/nivel en captura, navegación y creación sugieren nombres e IDs válidos
sin sustituirlos automáticamente. Se mantienen los filtros de permisos y toolsets.

El perfil activa respuestas compactas de lecturas exitosas: resumen corto y datos
una sola vez en `structuredContent`, sin bloques verbosos de cola o seguridad.
Conserva cobertura, paginación, sanitización y hallazgos de seguridad; las escrituras
y los errores mantienen su evidencia de verificación y diagnóstico. Para contar,
usa `max_rows=1` en `horizun_list_elements` o `response_mode="summary"` en
`horizun_query_model`. No se descartan filas silenciosamente.
`HORIZUN_RESPONSE=compact` también funciona en otros modos; `full` lo desactiva.

Medido por stdio aislado: **local 2.753 tokens estimados** con `safe_write`,
2.948 con las 11 herramientas (`ceil(caracteres UTF-16/4)`). El JSON completo
de las 11 herramientas midió además **2.647 tokens con Qwen3:8b** mediante
evaluación de prompt raw en Ollama; excluye conversación y envoltura de herramientas del agente.
Consulta la [configuración y prueba en vivo](CLIENTS.md#ollama--qwen-small-local-models).
Este cambio aún no tiene una nueva prueba de rendimiento con Revit/Ollama.
