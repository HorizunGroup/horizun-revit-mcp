# Horizun Revit MCP editions and versions: Community and Pro

Horizun Revit MCP has two editions for Autodesk Revit 2023–2027. Community 6.0.0 is free and open source under Apache-2.0, with 110 tools and 573 operations. Pro 6.0.14 (December 2026) is a paid annual plan installed with Horizun Suite, with 152 tools and 706 operations: it adds MEP routing, DWG and IFC to BIM, reinforcement, point clouds, families and coordination. This page compares them area by area and says where to read the version you have.

*Last updated: December 2026.* · [Back to the README](../README.md) · [Español](EDITIONS.es.md)

## Two editions

- **Community 6.0.0** (this repository): 110 tools for architecture and structure,
  drawings and sheets, audits, quantities, Excel, Power BI and exports.
  Community 6.0.0 is the stable free edition and stays available under
  Apache-2.0; new tools and updates ship in Pro.
- **Pro 6.0.14** (paid annual plan, installed and updated with Horizun Suite): 152
  tools and 706 operations as of December 2026. Adds MEP, DWG and IFC to BIM, reinforcement, point
  clouds, families and coordination, including the Revit side of the Navisworks
  clash loop.
  **[Pro plans and pricing](https://horizunhub.com/en/pricing/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)**
  · [Pro product page](https://horizunhub.com/en/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)

## Community vs Pro

| Capability area | Community (this repository) | Pro |
|---|---|---|
| Connection, health, targets, jobs, tool groups | Yes | Yes |
| Model queries, model scan, audits and verified corrections | Yes | Yes |
| Architectural and structural modeling (walls, floors, roofs, stairs, beams, columns, foundations, framing, curtain walls, terrain) | Yes | Yes |
| Parameters, materials, phases, worksets, groups, assemblies | Yes | Yes |
| Drawings, views, sheets, schedules, dimensions, tags, 2D details | Yes | Yes |
| Quantities, budget comparison, Excel, Power BI | Yes | Yes |
| Export (PDF, DWG, IFC, NWC, FBX, images, schedule CSV) and PDF QA | Yes | Yes |
| ISO 19650 project context and information containers | Yes | Yes |
| Composable plans, workflow procedures and prompts, owner-enabled Python | Yes | Yes |
| MEP routing and connection (automatic routing, routing planner, connections and system types, fixtures, electrical, connectivity audit). Community can create individual ducts, pipes, conduit, cable trays, fittings between open connectors and named MEP systems. | — | Yes |
| DWG / CAD to BIM and DWG revision updates | — | Yes |
| Structural reinforcement (plan, apply, audit) | — | Yes |
| IFC to BIM, and IFC delivery checked against IDS, property sets and georeference (`horizun_deliver_ifc`); known issues: [import, 6.0.11 and earlier](https://horizunhub.com/en/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#ifc-known-issue), [delivery, 6.0.11](https://horizunhub.com/en/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#ifc-psets-known-issue) | — | Yes |
| Point clouds to model | — | Yes |
| Family authoring and editing (create, reload, apply, internals) | — | Yes |
| Coordination: RVT links, clash detection and resolution, coordination views, federation check, copy between documents | — | Yes |

Pro-only tools are not included in this repository; they are delivered with
Horizun Suite.

## What's new in 6.0 Community

The first Community release since 4.0.1. The detail is in the [CHANGELOG](../CHANGELOG.md).

- **Revit in Spanish:** on a Spanish-language Revit, the English names of common parameters and categories resolve, and every row that names a category carries `built_in_category`. Reference planes, self-closing dialogs, `set_curve` retries, curtain-wall doors and volumes no longer depend on the language.
- **Safer typed writes:** in `horizun_write_params_verified` and `horizun_create_elements`, a bare number in a length parameter is read as feet, and one that does not look like a building measure is refused unless confirmed (`accept_raw_feet=true`); the reply says how it was read (`number_read_as`). `horizun_execute_python` refuses after a typed write that failed midway, until the model is re-read or undone.
- **Identity guard:** typed writers that take existing-element ids accept `identity` / `unique_id` and refuse the whole call, writing nothing, when the element is not the one rehearsed. On a deletion, in a collaborative model or on an element that is not this user's, category or type alone is not enough. See [docs/IDENTITY-GUARD.md](IDENTITY-GUARD.md).
- **Sheets inside the title block frame:** `horizun_sheet_layout` `auto_layout` without `margins` lays out viewports inside the drawing frame read from the title block family's lines, and leaves a corner title box free. `get_viewport_box` reports `drawing_area_check`; `repair_outside=true` moves only the viewports that fall outside, and a repair that creates an overlap is refused and rolled back.
- **Tool groups and profiles:** every tool belongs to one group; a profile (`--profile`, `HORIZUN_PROFILE` or `tool_profile`) decides what is LISTED, never what may run, and `horizun_toolsets` activates groups for the session. See [docs/TOOL-GROUPS.md](TOOL-GROUPS.md).
- **Annotation, views and delivery:** tags that look for a free spot and refuse the batch when none is found, note leaders verified against their target, rehearsed polygonal view crops, `horizun_selection_context` `operation=view_contents`, `horizun_manage_worksets` `operation=loans`, export folders created on apply (`require_existing_folder` to require them) and `horizun_export` `pdf_qa`.
- **Collaborative models:** `horizun_save_document` `operation=sync_with_central` rehearses and applies with its `confirmation_token`, and is refused while a write of the session has a failed or unmeasured check.

Earlier releases (3.0, 2.1 and before) are described in the [CHANGELOG](../CHANGELOG.md); for 3.0 installations, see [Migration to 3.0](MIGRATION-3.0.md).

## Version and compatibility

| Question | Authoritative source |
|---|---|
| Latest stable download | [GitHub latest release](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest), including its publication date and assets |
| Version of this source checkout | [Directory.Build.props](../Directory.Build.props) |
| Version actually loaded | `horizun_health`: version, commit, Revit year and active document |
| MCP protocol implemented | **2025-11-25**, with earlier revisions listed in [ProtocolNegotiation.cs](../src/Horizun.Server/ProtocolNegotiation.cs) |
| Published registry metadata | [Official registry entry](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.HorizunGroup%2Fhorizun-revit-mcp/versions/latest) |

MCP 2026-07-28 support is pending. A recent product release does not imply support
for that protocol revision. Registry snapshots and search extracts may lag;
check the release before choosing a version. Upgrade release installations by
running the new Setup with Revit closed.

## Scope and further reference

Typed results identify verification, partial outcomes and coverage. Unloaded
links and unsupported API/template/exporter cases are reported explicitly.
Use [TOOLS.md](TOOLS.md) for operation-specific boundaries. [Benchmark methodology](BENCHMARK.md)
distinguishes historical design scoring from live execution evidence.

[Build from source](BUILDING.md) · [Contribute](../CONTRIBUTING.md) ·
[Agent instructions](../AGENTS.md) · [LLM summary](../llms.txt) ·
[Security](security-model.md) · [Privacy](PRIVACY.md) ·
[Release policy](RELEASE-POLICY.md)

Maintained by Horizun Group (Miami, USA) as part of
[Horizun Hub](https://horizunhub.com/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp). The bridge is organisation-neutral;
project standards and catalogs are supplied as inputs. The optional
[standards pack](../standards/README.md) provides editable examples.

**Apache-2.0:** [LICENSE](../LICENSE), [NOTICE](../NOTICE), [third-party notices](../THIRD-PARTY-NOTICES.md).
The Revit API is not redistributed. Autodesk and Revit are trademarks of Autodesk;
this project is not affiliated with, endorsed by or sponsored by Autodesk.
