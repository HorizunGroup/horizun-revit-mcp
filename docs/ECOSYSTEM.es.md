# Cómo se conecta Horizun Revit MCP con Navisworks, Civil 3D, MS Project y Power BI

Horizun hace un servidor MCP para cada programa: Autodesk Revit, Autodesk Navisworks, Autodesk Civil 3D, Microsoft Project y Power BI Desktop. No se llaman entre sí: cada uno lee o escribe archivos con un formato definido (choques, LandXML, MSPDI, conjuntos de datos) y el agente de IA los lleva de un programa al siguiente. Esta página lista cada conexión, las herramientas de cada lado y si ya se corrió en vivo en los dos programas o está declarada en código y pruebas automáticas.

*Última actualización: diciembre de 2026.* · [Volver al README](../README.es.md) · [English](ECOSYSTEM.md)

## Ecosistema Horizun

Este MCP es una de varias herramientas para equipos de diseño y construcción que trabajan con agentes de IA. Los MCP corren en tu propio computador con Windows, junto al software de escritorio que ya usas, y Horizun Suite instala y actualiza las ediciones Pro desde una sola app. Horizun Connector trabaja con tu cuenta de Autodesk en la nube y no instala nada.

| Producto | Qué conecta |
|---|---|
| **Horizun Revit MCP** (este repositorio) · [Pro](https://horizunhub.com/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | Autodesk Revit 2023–2027 |
| [NavisCoord Pro](https://horizunhub.com/apps/naviscoord-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | Autodesk Navisworks: revisión de interferencias, causas raíz e informes |
| [Horizun Civil 3D MCP Pro](https://horizunhub.com/apps/horizun-civil3d-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | Autodesk Civil 3D: superficies, corredores, redes de tuberías |
| [Horizun Power BI MCP Pro](https://horizunhub.com/apps/horizun-pbi-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | Modelos e informes de Power BI Desktop |
| [Horizun MS Project MCP Pro](https://horizunhub.com/apps/horizun-msproject-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | Cronogramas de Microsoft Project |
| [Horizun Connector](https://horizunhub.com/apps/horizun-connector/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | Archivos de BIM 360 y Autodesk Construction Cloud, solo lectura, con tu propio usuario de Autodesk |
| [Horizun Suite](https://horizunhub.com/apps/horizun-suite/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | Una app de Windows que instala, actualiza y revisa los MCP Pro de esta tabla |
| [Academia Horizun](https://horizunhub.com/academia/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | Cursos para dirigir agentes en este software |

El curso [Horizun Revit MCP Pro: Advanced](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) es gratuito y en inglés: 17 lecciones cortas (60:01), desde instalar la edición Pro hasta el trabajo por lotes. Enseña la edición Pro, y algunas lecciones usan herramientas que no están en esta Community (ver [Community frente a Pro](EDITIONS.es.md#community-frente-a-pro)).

### Cómo se conectan los MCP Pro

Los MCP no se llaman entre sí: cada uno escribe o lee archivos con un formato definido, y el agente de tu
cliente los lleva de uno a otro. Cada conexión de abajo existe en el código y está marcada como **probada en
vivo** (corrida en las aplicaciones reales) o **declarada** (código y pruebas automáticas, sin correr aún en
las aplicaciones).

| Conexión | Herramientas | Estado |
|---|---|---|
| Choques de Navisworks → Revit → estado de vuelta a Navisworks | `navis_handoff` → `horizun_coordination import_navisworks`; `navisworks_status` → `navis_set_status` | Probada en vivo (Navisworks Manage 2026 + Revit 2026, sep-2026): Revit vuelve a detectar cada choque en su propio modelo antes de aceptarlo |
| Vistas 3D de Revit listas para Navisworks | `horizun_coordination navisworks_readiness` / `prepare_navisworks` | Probada en vivo (misma corrida) |
| Terreno de Civil 3D → Toposolid de Revit | `horizun_c3d_exchange export_revit` → `horizun_create_elements kind=toposolid` (LandXML) | Probada en vivo con un terreno de prueba pequeño (Revit 2025); falta un terreno real grande |
| Cronograma de MS Project → 4D en Revit | `bim_sync schedule_to_model` → `horizun_link_schedule` (MSPDI, CSV, XER) | Declarada |
| Cantidades de Revit → MS Project | `horizun_quantities` → `bim_link`, `schedule_generate` (código común) | Declarada |
| MS Project → TimeLiner de Navisworks | `navis_4d_import_schedule` (MSPDI) | Declarada |
| Revit, Navisworks, MS Project → Power BI | `horizun_power_bi_push`, `horizun_selection_exchange`, `navis_4d_export`, `project_export pbip_dataset`, `pbi_check_contract` | Declarada |
| BCF de Navisworks, ACC, Solibri, BIMcollab → Revit | `horizun_coordination import` | Declarada |
