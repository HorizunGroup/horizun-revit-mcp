# How Horizun Revit MCP connects with Navisworks, Civil 3D, MS Project and Power BI

Horizun makes one MCP server for each of Autodesk Revit, Autodesk Navisworks, Autodesk Civil 3D, Microsoft Project and Power BI Desktop. They do not call each other: each one reads or writes files in a defined format (clash handoffs, LandXML, MSPDI, datasets) and the AI agent carries them from one application to the next. This page lists every connection, the tools on each side and whether it has been run live in both applications or is declared in code and automated tests.

*Last updated: December 2026.* · [Back to the README](../README.md) · [Español](ECOSYSTEM.es.md)

## Horizun ecosystem

With the Pro editions, one agent can take a clash from Navisworks, re-check it in
Revit and send its status back (run live with Navisworks Manage 2026 and Revit 2026,
September 2026), or bring Civil 3D terrain into Revit as a Toposolid (run live on a
small test terrain in Revit 2025).

<picture>
  <img src="img/horizun-ecosystem.svg" width="900" alt="Diagram of the Horizun ecosystem. Horizun Revit MCP for Revit 2023 to 2027 is in the centre. NavisCoord Pro for Navisworks exchanges clashes and their status with Revit and receives prepared 3D views, tested live in September 2026 with an earlier Revit MCP build; it needs the Pro edition and has not been re-run on 6.0.6. Horizun Civil 3D MCP Pro sends terrain to Revit as LandXML, tested live on a small test terrain. Horizun MS Project MCP Pro sends the schedule to Revit for 4D and receives model quantities, declared. Horizun Power BI MCP Pro receives model data from Revit, declared. Below them: Horizun Suite installs and updates the Pro MCPs, Horizun Connector reads ACC and BIM 360 files read-only, and Horizun Academy teaches how to direct the agents.">
</picture>

Each MCP runs on your own Windows computer, next to the desktop application it
drives. They do not call each other: each one writes or reads files in a defined
format, and the agent in your client carries them from one to the next. A
connection is **tested live** when it was run in both real applications, and
**declared** when it exists in code and automated tests but has not yet been run
live.

| Connection | Status | Tools |
|---|---|---|
| Navisworks clashes → Revit → status back to Navisworks | Tested live (Navisworks Manage 2026 + Revit 2026, Sep 2026): Revit re-detects each clash in its own model before accepting it | `navis_handoff` → `horizun_coordination import_navisworks`; `navisworks_status` → `navis_set_status` |
| Revit 3D views ready for Navisworks | Tested live (same run) | `horizun_coordination navisworks_readiness` / `prepare_navisworks` |
| Civil 3D terrain → Revit Toposolid | Tested live on a small test terrain (Revit 2025, Oct 2026, earlier builds); not yet on a large real terrain | `horizun_c3d_exchange export_revit` → `horizun_create_elements kind=toposolid` (LandXML) |
| MS Project schedule → Revit 4D | Declared | `bim_sync schedule_to_model` → `horizun_link_schedule` (MSPDI, CSV, XER) |
| Revit quantities → MS Project | Declared | `horizun_quantities` → `bim_link`, `schedule_generate` (shared code) |
| MS Project → Navisworks TimeLiner | Declared | `navis_4d_import_schedule` (MSPDI) |
| Revit, Navisworks, MS Project → Power BI | Declared | `horizun_power_bi_push`, `horizun_selection_exchange`, `navis_4d_export`, `project_export pbip_dataset`, `pbi_check_contract` |
| BCF from Navisworks, ACC, Solibri, BIMcollab → Revit | Declared | `horizun_coordination import` |

`horizun_coordination` is a Pro tool; the other Revit-side tools in this table are
also in Community. The Navisworks, Civil 3D, MS Project and Power BI MCPs are Pro.

| Product | What it connects |
|---|---|
| **Horizun Revit MCP** (this repository) · [Pro](https://horizunhub.com/en/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | Autodesk Revit 2023–2027 |
| [NavisCoord Pro](https://horizunhub.com/en/apps/naviscoord-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | Autodesk Navisworks: clash review, root causes and reports |
| [Horizun Civil 3D MCP Pro](https://horizunhub.com/en/apps/horizun-civil3d-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | Autodesk Civil 3D: surfaces, corridors, pipe networks |
| [Horizun MS Project MCP Pro](https://horizunhub.com/en/apps/horizun-msproject-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | Microsoft Project schedules |
| [Horizun Power BI MCP Pro](https://horizunhub.com/en/apps/horizun-pbi-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | Power BI Desktop models and reports |
| [Horizun Connector](https://horizunhub.com/en/apps/horizun-connector/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | BIM 360 and Autodesk Construction Cloud files, read-only, with your own Autodesk user |
| [Horizun Suite](https://horizunhub.com/en/apps/horizun-suite/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | One Windows app that installs, updates and checks the Pro MCPs above |
| [Horizun Academy](https://horizunhub.com/en/academy/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | Courses on directing agents in this software ([free course in English](COURSES.md#learn-to-direct-it)) |

**[See Pro plans and pricing](https://horizunhub.com/en/pricing/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)** · The Pro MCPs are installed and updated with Horizun Suite.

More: [the ecosystem on Horizun Hub](https://horizunhub.com/en/ecosystem/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) ·
[Revit MCP comparison](https://horizunhub.com/en/revit-mcp-comparison/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) ·
[llms.txt of Horizun Hub](https://horizunhub.com/llms.txt) ·
[Horizun Revit MCP on Glama](https://glama.ai/mcp/servers/HorizunGroup/horizun-revit-mcp)
