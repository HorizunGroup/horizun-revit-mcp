# Ediciones y versiones de Horizun Revit MCP: Community y Pro

Horizun Revit MCP tiene dos ediciones para Autodesk Revit 2023–2027. La Community 6.0.0 es gratuita y de código abierto (Apache-2.0), con 110 herramientas y 573 operaciones. La Pro 6.0.14 (diciembre de 2026) es un plan anual de pago que se instala con Horizun Suite, con 152 herramientas y 706 operaciones: agrega redes MEP, DWG e IFC a BIM, refuerzo, nubes de puntos, familias y coordinación. Esta página las compara área por área y dice dónde leer la versión que tienes.

*Última actualización: diciembre de 2026.* · [Volver al README](../README.es.md) · [English](EDITIONS.md)

## Dos ediciones

Hay dos ediciones:

- **Community 6.0.0** (este repositorio): gratuita y de código abierto
  (Apache-2.0). 110 herramientas para arquitectura y estructura, planos y
  láminas, auditorías, cantidades, Excel, Power BI y exportación. La Community
  6.0.0 es la edición gratuita estable y sigue disponible bajo Apache-2.0.
- **Pro** (plan anual de pago): todo lo de Community más herramientas de MEP, DWG e IFC a BIM,
  refuerzo, nubes de puntos, familias y coordinación. Las versiones nuevas
  salen solo en Pro. **[Planes y precios de Pro](https://horizunhub.com/precios/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)**
  · [Página de la Pro](https://horizunhub.com/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)

## Community frente a Pro

| Área | Community (este repositorio) | Pro |
|---|---|---|
| Conexión, health, instancias, trabajos, grupos de herramientas | Sí | Sí |
| Consultas, diagnóstico del modelo, auditorías y correcciones verificadas | Sí | Sí |
| Modelado arquitectónico y estructural (muros, losas, cubiertas, escaleras, vigas, columnas, cimentaciones, entramados, muros cortina, terreno) | Sí | Sí |
| Parámetros, materiales, fases, subproyectos, grupos, ensamblajes | Sí | Sí |
| Planos, vistas, láminas, tablas, cotas, etiquetas, detalles 2D | Sí | Sí |
| Cantidades, comparación con presupuesto, Excel, Power BI | Sí | Sí |
| Exportación (PDF, DWG, IFC, NWC, FBX, imágenes, CSV de tablas) y revisión de PDF | Sí | Sí |
| Contexto de proyecto ISO 19650 y contenedores de información | Sí | Sí |
| Planes componibles, procedimientos y prompts, Python habilitado por el dueño | Sí | Sí |
| Trazado y conexión MEP (trazado automático, planificador de trazado, conexiones y tipos de sistema, aparatos, eléctrico, auditoría de conectividad). La Community puede crear conductos, tuberías, conduit y bandejas sueltos, uniones entre conectores abiertos y sistemas MEP con nombre. | — | Sí |
| DWG / CAD a BIM y actualización por revisiones del DWG | — | Sí |
| Refuerzo estructural (planear, aplicar, auditar) | — | Sí |
| IFC a BIM, y entrega de IFC comprobada contra IDS, conjuntos de propiedades y georreferencia (`horizun_deliver_ifc`); fallos conocidos: [importar, 6.0.11 y anteriores](https://horizunhub.com/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#fallo-ifc) y [entregar, 6.0.11](https://horizunhub.com/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#fallo-psets) | — | Sí |
| Nubes de puntos a modelo | — | Sí |
| Autoría y edición de familias (crear, recargar, aplicar, consultar su interior) | — | Sí |
| Coordinación: vínculos RVT, detección y resolución de interferencias, vistas de coordinación, chequeo de federación, copia entre documentos | — | Sí |

Las herramientas exclusivas de la Pro no están en este repositorio: su código y su documentación
se retiraron del árbol, y el contrato de Community no las anuncia.

## Novedades de la 6.0 Community

Primera versión Community desde la 4.0.1. El detalle está en el [CHANGELOG](../CHANGELOG.md).

- **Revit en español:** en un Revit en español, los nombres en inglés de los parámetros y categorías comunes se resuelven, y cada fila que nombra una categoría trae `built_in_category`. Planos de referencia, diálogos que se cierran solos, reintentos de `set_curve`, puertas de muro cortina y volúmenes ya no dependen del idioma.
- **Escrituras tipadas más seguras:** un número suelto en un parámetro de longitud son pies, así que `horizun_write_params_verified` y `horizun_create_elements` rechazan uno que no es una medida de edificio; `accept_raw_feet=true` lo acepta y la respuesta dice cómo se leyó (`number_read_as`). `horizun_execute_python` se niega después de una escritura tipada que falló a mitad, hasta releer el modelo o deshacer.
- **Guarda de identidad:** los escritores tipados que reciben ids de elementos existentes aceptan `identity` / `unique_id` y rechazan la llamada entera, sin escribir nada, si el elemento no es el que se ensayó. En un borrado, en un modelo colaborativo o sobre un elemento que no es de este usuario, la categoría o el tipo solos no bastan. Ver [docs/IDENTITY-GUARD.md](IDENTITY-GUARD.md).
- **Láminas dentro del marco del rótulo:** `horizun_sheet_layout` `auto_layout` sin `margins` acomoda los viewports dentro del marco interior leído de las líneas de la familia del rótulo y deja libre la caja de datos de una esquina. `get_viewport_box` trae `drawing_area_check`; `repair_outside=true` mueve solo los viewports que se salen, y una reparación que crea un solape se rechaza y se revierte.
- **Grupos de herramientas y perfiles:** cada herramienta tiene un grupo; un perfil (`--profile`, `HORIZUN_PROFILE` o `tool_profile`) decide qué se LISTA, nunca qué puede correr, y `horizun_toolsets` activa grupos en la sesión. Ver [docs/TOOL-GROUPS.md](TOOL-GROUPS.md).
- **Anotación, vistas y entrega:** etiquetas que buscan un sitio libre y rechazan el lote si no lo encuentran, directrices de notas verificadas contra su destino, recortes poligonales de vista con ensayo, `horizun_selection_context` `operation=view_contents`, `horizun_manage_worksets` `operation=loans`, carpetas de exportación creadas al aplicar (`require_existing_folder` para exigirlas) y `horizun_export` `pdf_qa`.
- **Modelos colaborativos:** `horizun_save_document` `operation=sync_with_central` ensaya y aplica con su `confirmation_token`, y se niega mientras una escritura de la sesión tenga una verificación fallida o sin medir.

Las versiones anteriores (3.0, 2.1 y previas) están en el [CHANGELOG](../CHANGELOG.md); para instalaciones 3.0, ver [Migración a la 3.0](MIGRATION-3.0.md).

## Versión y compatibilidad

| Pregunta | Fuente autorizada |
|---|---|
| Última descarga estable | [Release más reciente](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest), con fecha y archivos |
| Versión de este código fuente | [Directory.Build.props](../Directory.Build.props) |
| Versión realmente cargada | `horizun_health`: versión, commit, año de Revit y documento activo |
| Protocolo MCP implementado | **2025-11-25**; revisiones anteriores en [ProtocolNegotiation.cs](../src/Horizun.Server/ProtocolNegotiation.cs) |
| Metadatos publicados del registro | [Registro oficial](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.HorizunGroup%2Fhorizun-revit-mcp/versions/latest) |

La compatibilidad con MCP 2026-07-28 está pendiente. Una release reciente del
producto no implica soporte de esa revisión. Los buscadores y directorios pueden
mostrar capturas antiguas: consulta la release antes de elegir versión. Para
actualizar una instalación publicada, ejecuta el nuevo Setup con Revit cerrado.

## Alcance y referencias

Los resultados tipados identifican verificación, resultados parciales y
cobertura. Los vínculos descargados y los casos no soportados por API, plantilla
o exportador se reportan explícitamente. Consulta [TOOLS.md](TOOLS.md) para los límites de cada operación.
La [metodología de benchmark](BENCHMARK.md) distingue la puntuación histórica
de diseño de la evidencia de ejecución real.

[Compilar desde fuente](BUILDING.md) · [Contribuir](../CONTRIBUTING.md) ·
[Instrucciones para agentes](../AGENTS.md) · [Resumen para LLM](../llms.txt) ·
[Seguridad](security-model.md) · [Privacidad](PRIVACY.md) ·
[Política de releases](RELEASE-POLICY.md)

Mantenido por Horizun Group (Miami, USA) como parte de
[Horizun Hub](https://horizunhub.com/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp). El puente es neutral respecto a
organizaciones: los estándares y catálogos del proyecto son entradas. El
[paquete de estándares](../standards/README.md) opcional ofrece ejemplos editables.

**Apache-2.0:** [LICENSE](../LICENSE), [NOTICE](../NOTICE), [avisos de terceros](../THIRD-PARTY-NOTICES.md).
La API de Revit no se redistribuye. Autodesk y Revit son marcas de Autodesk;
este proyecto no está afiliado, avalado ni patrocinado por Autodesk.
