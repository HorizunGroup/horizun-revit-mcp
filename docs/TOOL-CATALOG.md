# Horizun Revit MCP tool catalog: every tool and operation of the Community edition

Horizun Revit MCP Community 6.0.0, the free and open-source (Apache-2.0) MCP server for Autodesk Revit 2023–2027, exposes **110 tools** <!--inventory:tools--> and **573 named suboperations and dispatch modes** <!--inventory:operations--> to an MCP client such as Claude, Codex or ChatGPT Work. This page lists every one of them, grouped by the work they do. The numbers are generated from the compiled server ([inventory.json](inventory.json)) and checked in CI. The Pro edition (6.0.14, December 2026) has 152 tools and 706 operations; its extra tools are not in this repository.

*Last updated: December 2026.* · [Back to the README](../README.md) · [Español](TOOL-CATALOG.es.md)

## Product at a glance

| Surface | What is available | Inspect it |
|---|---|---|
| MCP entry points | **110 tools** <!--inventory:tools-->, including **38 read-only** <!--inventory:reads--> and **72 with possible effects** <!--inventory:writes--> | [Generated inventory](inventory.json) and full catalog below |
| Internal actions | **573 named suboperations and dispatch modes** <!--inventory:operations--> inside multi-operation tools | Exact selector values below |
| Revit coverage | 2023, 2024, 2025, 2026 and 2027 | Five matching add-ins and versioned live reports |
| New model content | 37 element kinds in typed batches; structural planning | [Architecture creation](ARCHITECTURE-CREATION.md) |
| Drawings and deliverables | 53 view/sheet actions, 10 annotation actions, native schedules and sheet layout | [Planimetry production](PLANIMETRY-PRODUCTION.md) |
| Export targets | PDF, DWG, DGN, DWFx, IFC, NWC, FBX, gbXML, COBie, RFA families, images and schedule CSV | `horizun_export` |
| Release evidence | The 101-task test (November 2026) and the Pro 6.0.6 test (December 2026) above; historical per-year reports below | [Published reports](TESTS-AND-EVIDENCE.md#tested-in-revit-published-release-evidence) |
| Installation | Windows Setup with runtime included; no Git, Visual Studio or .NET SDK for end users | [Client-specific final steps](CLIENTS.md) |

Counts describe the complete Community surface. The active permission profile and
tool packs determine which tools a particular session exposes.

## Watch a real workflow: PDF plans to a Revit model

[![Watch the Horizun demo: PDF plans to a Revit model with AI](https://i.ytimg.com/vi/tlFs5p3EM4M/hqdefault.jpg)](https://www.youtube.com/watch?v=tlFs5p3EM4M)

**[PDF plans → Revit model with AI — watch on YouTube](https://www.youtube.com/watch?v=tlFs5p3EM4M)**
is a published Spanish-language demonstration from the Horizun Hub channel.
It presents a PDF-to-Revit workflow driven by an AI client. PDF interpretation
belongs to the client/model; Horizun supplies the operations executed in Revit.
The typed DWG-to-BIM workflow, which reads CAD geometry and versioned rules, is
in the Pro edition.

## What you can build and deliver

### Architectural and structural modeling

`horizun_create_elements` accepts dependency-aware batches of levels, grids,
walls, floors, ceilings, roofs, rooms, family instances, structural beams and
columns, beam systems, wall foundations, ducts, pipes, conduit, cable trays,
fittings, inline accessories, MEP systems, openings, shafts, room separators,
profile walls, displacement sets and supported stairs.

The suboperation table lists all 37 creation kinds and eight fitting choices.
`horizun_transform_elements` handles moves, copies, rotations, wall joins,
type/curve changes and tag placement. The structural planner produces requests
that use these same creation tools. MEP routing, fittings, connections, system
types and the MEP planner are in the Pro edition.

### Drawings, automated annotation and sheet production

Build floor/ceiling/structural/area plans, sections, elevations, callouts, drafting
and 3D views. Manage templates, phases, crops, view ranges and scope boxes; create,
duplicate and populate sheets; place schedules and align viewports. Annotation
tools support text, tags, linear/angular/radial/diameter/arc-length dimensions
and spot elevation/coordinate/slope labels.

Plan dimensions and tags from explicit criteria, inspect geometric references,
create 2D details, audit planimetry, apply cited corrections and pack sheet zones.
`horizun_plan_views` and the `deliverable-production` prompt coordinate delivery
stages and approval state. [Drawing workflows](PLANIMETRY-PRODUCTION.md).

### Audits, quantities and data exchange

Query the host and loaded links using category, family/type, level, parameter and
spatial filters. Scan model health, audit supplied requirements and make verified
parameter corrections.

Produce material takeoffs, compare them against an Excel budget baseline, read
or append XLSX rows without Excel/COM, push approved data to Power BI and export
verified deliverables. [Quantities](QUANTITIES-AND-BUDGET.md),
[Power BI](POWER-BI.md), [audit starter](QUICK-START-BIM.md).

### Specialized model transformations and terrain

Separate wall or slab layers, split floors by loops, rectangularize supported
wall geometry, ungroup with origin tracking and regroup by a parameter. Transfer
slab elevations, embed floors in toposolids and grade terrain with breaklines and
specified slopes. Wall-layer decomposition preserves the core wall's identity
and hosted elements. Bundled recipe tools use shipped Python for geometry under
host-controlled rehearsal, transactions and their declared readback checks;
arbitrary client-generated Python has a separate permission/evidence contract.

### In the Pro edition

New parametric families with MEP connectors, DWG to BIM with traceable revision
updates, MEP modeling, coordination and clash resolution, reinforcement, IFC to
BIM and IFC delivery, and point clouds are in Horizun Revit MCP Pro
([Community vs Pro](EDITIONS.md#community-vs-pro)).

## Complete tool catalog

Every named MCP tool of the Community edition is listed here, grouped by the work it performs. These groups
are a reading aid; session **tool packs** are the configurable sets implemented
in [ToolPacks.cs](../src/Horizun.Revit/Core/ToolPacks.cs). Descriptions are maintained
in [the bilingual catalog](readme-catalog.json); counts and membership are
checked against the server-generated [inventory](inventory.json).
The [detailed tool reference](TOOLS.md) documents arguments and limitations.

<!-- BEGIN TOOL CATALOG -->
### Connection, documents and background jobs

| Tool | Capability |
|---|---|
| `get_document_info` | Inspect the open document's identity and element counts. |
| `horizun_document_session` | Inspect, open, save, save-as and close documents, or create a blank project from a template, through explicit session operations. |
| `horizun_file_info` | Read RVT/RFA headers, version and worksharing metadata without opening or upgrading them. |
| `horizun_health` | Report bridge health, active document, version, commit and Python runtime state. |
| `horizun_job_status` | Read progress and recovery state while Revit is busy or after a process restart. |
| `horizun_open_document` | Open a model with checks for version upgrades and workshared central files. |
| `horizun_relinquish_all` | Release owned worksharing elements and report remaining ownership. |
| `horizun_repair_memory` | Report and recover durable state this bridge keeps when a record is unreadable. |
| `horizun_save_document` | Save and inspect the resulting file's timestamp and size. |
| `horizun_selection_exchange` | Read what a person selected in Revit, and offer a set back for them to select. |
| `horizun_submit_job` | Submit long-running Revit operations with a persistent job identifier. |
| `horizun_target` | Select the Revit instance to control when multiple sessions or years are open. |

### Model queries, audits and correction

| Tool | Capability |
|---|---|
| `horizun_apply_corrections` | Rehearse and apply supported audit corrections with per-result verification. |
| `horizun_selection_context` | Read the context of the selection or of given ids, snapshot and diff it, and revalidate ids after a synchronize. |
| `horizun_audit_access` | Report what this bridge is allowed to do on this machine and who decided it. |
| `horizun_audit_model` | Evaluate supplied model requirements with findings, coverage and prevention-gate evidence. |
| `horizun_capture_view` | Export the active or named view as an image for visual review by the client. |
| `horizun_verify_changes` | Check what the last write changed for spatial conflicts and return an image with them highlighted. |
| `horizun_delete_verified` | Delete explicit IDs or purge unused content; preview cascades and verify removals. |
| `horizun_list_elements` | List and paginate elements across the host and loaded Revit links with model identity. |
| `horizun_model_scan` | Measure model health, warnings, worksets, links, families, views and cleanup candidates. |
| `horizun_navigate` | Select elements, clear selection, zoom and open views. |
| `horizun_query_model` | Filter by category, type, level, parameters and spatial bounds; project fields and return grouped or compact summaries. |
| `horizun_validate_ids` | Check a model against an IDS specification and report each requirement it fails. |
| `horizun_query_classification` | Read the keynote and assembly-code tables, their use in the model, missing and unused codes, and families' lookup tables. |
| `horizun_model_diff` | Snapshot models and compare deliveries: added, deleted and changed elements with parameters, a coloured view, a plain summary and quality history. |
| `horizun_code_check` | Check the model against declarative requirement sets, including Colombian accessibility, egress and lighting rules, with not_decidable instead of guesses. |
| `horizun_undo` | List and undo the last verified Horizun batch, refusing when the model or file changed since. |
| `horizun_measure_geometry` | Measure solid volume, section profile, bounding box, end points and face normals of ids or a selector; unreadable elements are named, never zero. |
| `horizun_query_relations` | Read what elements are joined to, cut by, cutting, hosted by, hosting and near, with category and relation type. |
| `horizun_audit_support` | Find floating elements, beam ends on nothing, rooms without a floor under them and a model shifted against its link (read-only). |

### Model creation, parameters and families

| Tool | Capability |
|---|---|
| `horizun_bind_shared_param` | Bind shared parameters to categories and inspect group-variation behavior. |
| `horizun_create_elements` | Create levels, grids, walls, slabs, roofs, rooms, family instances, structural members, MEP runs, openings and stairs in typed batches. |
| `horizun_template_kit` | Load, inspect and audit project templates through a reusable template kit. |
| `horizun_manage_materials` | Read, create and assign materials and their appearance and identity data. |
| `horizun_manage_classification_table` | Read and manage classification tables used by model types and families. |
| `horizun_set_keynote` | Assign keynote values with the affected instance/type scope made explicit. |
| `horizun_wall_sweep` | Create and verify wall sweeps and reveals on explicit walls. |
| `horizun_join_geometry` | Join, unjoin and switch who cuts between walls, floors, framing, columns and foundations by a stated priority; the shared volume is re-read to zero. Finds and closes open L/T wall corners; auto_priority joins a whole level. |
| `horizun_room_finishes` | Create finish floors and baseboards by room: contour from the room's finish faces, floor type by its use, re-read area and no overlap with walls. |
| `horizun_wall_finish` | Match ARQ walls to the EST cores of a link and place finish walls on the core faces with no shared volume. |
| `horizun_transform_elements` | Move, copy, rotate, pin, change types or curves and adjust tag heads/leaders over explicit targets. |
| `horizun_write_params_verified` | Write parameter values in batches and re-read each requested value. |
| `horizun_manage_parameters` | Read the full binding map, create and bind shared parameters, rebind or remove bindings, and manage Global Parameters. |
| `horizun_manage_curtain` | Read and edit curtain grids: grid lines, mullions and panel types, re-measured after each change. |
| `horizun_slab_shape` | Edit floor and roof shape: points, split lines and vertex elevations, with a reset. |
| `horizun_create_railing` | Create railings on stairs or ramps, or from a sketched path on a level. |
| `horizun_manage_phases` | Read phases, filters and design options; set element phases and create or edit phase filters. |
| `horizun_manage_assemblies_parts` | Create, divide, exclude and dissolve parts; create assemblies with their views and disassemble them. |
| `horizun_manage_styles` | Read and set object styles, subcategories, line styles, line patterns and fill patterns. |
| `horizun_manage_units` | Read and set project units, Project Information and the base and survey points (with explicit consent). |

### Drawings, dimensions, sheets and schedules

| Tool | Capability |
|---|---|
| `horizun_manage_views` | Create and configure plans, sections, elevations, callouts, 3D views, sheets, viewports and schedule placements. |
| `horizun_view_crop` | Set and verify view crops using model elements or rooms. |
| `horizun_sheet_layout` | Read, move and arrange sheet viewports against their crop geometry. |
| `horizun_view_visibility` | Control visibility in owned views and verify the result. |
| `horizun_plan_views` | Plan room views and deliverable sets; track delivery status, approvals and invalidation. |
| `horizun_planimetry_ops` | Set grid and level extents per view, fit viewports into the frame, separate overlapping tags and texts, build a legend from the families in use. |
| `horizun_query_planimetry` | Inspect sheets, views, placements, annotations and drawing references with geometry and coverage. |
| `horizun_room_boundaries` | Read native room boundary loops and their model references. |
| `horizun_audit_planimetry` | Audit drawing requirements and return cited findings for correction. |
| `horizun_fix_planimetry` | Correct cited view, sheet, title-block, viewport, schedule and crop findings. |
| `horizun_pack_sheets` | Place views and schedules within supplied sheet zones and check resulting placements. |
| `horizun_plan_annotations` | Plan automatic tags and dimensions for grids, levels, curtain walls and openings using explicit criteria. |
| `horizun_annotate` | Create text, tags, linear/angular/radial/diameter/arc-length dimensions and spot elevations, coordinates or slopes. |
| `horizun_get_dimension_references` | Discover geometric references that can be used in dimension requests. |
| `horizun_query_dimensions` | Inspect existing dimensions, segments, references and measured values. |
| `horizun_edit_dimensions` | Apply supported dimension edits and verify the resulting dimension state. |
| `horizun_query_detail_2d` | Read a view's detail geometry, line styles, region types and placeable symbols. |
| `horizun_detail_2d` | Create detail lines/arcs/polylines, filled/masking regions and components in verified atomic batches. |
| `horizun_manage_revisions` | Create and update drawing revision records. |
| `horizun_create_schedule` | Create a native schedule with selected fields, sorting and optional linked elements. |
| `horizun_manage_schedules` | Create, duplicate and configure schedules, material takeoffs, sheet/view lists, revision schedules and keynote legends. |
| `horizun_list_schedules` | List schedules and inspect fields, linked-file settings and displayed dimensions. |
| `horizun_get_schedule_data` | Read displayed schedule cells with explicit row/column bounds and truncation information. |

### Structure, reinforcement schedules and ACC status

| Tool | Capability |
|---|---|
| `horizun_acc_upload_status` | Read Desktop Connector log evidence of ACC folder assignment for local files. |
| `horizun_read_schedule` | Read reinforcement schedule sheets (vector PDF, DWG entities) into bar rows and named self-checks, and propose beam cards as a requirement set keyed by mark; refuse what cannot be read. |
| `horizun_plan_structure` | Plan columns at grid intersections and beams along consecutive grid crossings. |
| `horizun_query_structure` | Inspect members, hosts, cover, rebar, reinforcement systems, connections and quantities. |
| `horizun_structural_connections` | Read and apply structural connection types between framing elements. |

### Layers, groups and terrain

| Tool | Capability |
|---|---|
| `horizun_split_floor_loops` | Split a floor by sketch loops while carrying height offsets. |
| `horizun_split_multilayer_walls` | Separate wall layers while retaining the original core wall identity and its hosted elements. |
| `horizun_framing` | Build light-gauge stud framing inside a wall layer and suspended-ceiling framing (mains, furring, perimeter, hangers to the structure) from a detail spec, verified, readable and removable. |
| `horizun_split_multilayer_slabs` | Separate floor/ceiling material layers with profile preservation and per-slab rollback. |
| `horizun_rectangularize_walls` | Decompose supported orthogonal wall geometry into rectangular fragments. |
| `horizun_ungroup_and_mark` | Ungroup model groups while recording each member's source group. |
| `horizun_regroup_by_param` | Rebuild model groups from a supplied grouping parameter. |
| `horizun_copy_slab_elevations` | Transfer a shaped floor surface onto explicit destination floors. |
| `horizun_embed_floors_in_toposolid` | Embed floor outlines and elevations into a toposolid. |
| `horizun_grade_toposolid_around_floors` | Grade terrain around floors with offsets, breaklines and specified side slopes. |
| `horizun_manage_groups` | Manage groups, find duplicates, preview annotations and preserve pattern placement. |
| `horizun_manage_worksets` | List, create and rename worksets, move elements between them and set per-view visibility. |
| `horizun_split_by_level` | Split one wall, column or vertical MEP run at every crossed level and verify the pieces. |

### Quantities, Excel, Power BI and deliverables

| Tool | Capability |
|---|---|
| `horizun_quantities` | Measure volumes and material takeoffs with units, grouping and model provenance. |
| `horizun_budget_compare` | Compare model quantities against an Excel baseline; optionally write approved Excel/Power BI outputs. |
| `horizun_catalog_lookup` | Resolve items from a supplied catalog with leaf-status and file-hash provenance. |
| `horizun_excel_read_rows` | Read XLSX rows, types and cached formula values without Excel or COM. |
| `horizun_excel_write_rows` | Append XLSX rows (or start a new workbook), keep a backup in the Horizun state folder and re-read written cells without Excel or COM. |
| `horizun_power_bi_push` | Send rows to a Power BI push semantic-model table with durable replay protection and destination receipts. |
| `horizun_export` | Export PDF, DWG, IFC, NWC, FBX, images and schedule CSV with output-file verification. |
| `horizun_link_schedule` | Import MS Project, Primavera or CSV schedules, link activities to elements, write dates and colour a 4D status view. |

### Composable workflows and custom API automation

| Tool | Capability |
|---|---|
| `horizun_execute_plan` | Compose up to 100 typed actions with dependencies, prior-result references and TransactionGroup rollback. |
| `horizun_execute_python` | Run client-generated Python against the Revit API, including preflight and script-supplied evidence; owner opt-in required. |
| `horizun_promote_script` | Promote a verified script to a named procedure so it stops being ad-hoc code. |
| `horizun_request_python_access` | Show an owner-approval request in Revit for custom Python execution. |
| `horizun_run_procedure` | Run a named, versioned procedure that this machine has stored, with its own consent. |
| `horizun_api_help` | Describe Revit API members and check call signatures by reflecting the API this Revit has loaded. |

### ISO 19650 information management and openBIM delivery

| Tool | Capability |
|---|---|
| `horizun_project_context` | Validate, question and draft the project's ISO 19650 context: appointment, EIR/BEP/MIDP, CDE states, naming, delivery; register its models by strong identity evidence. |
| `horizun_exchange` | Wrap a cross-app hop in a verified horizun.exchange/0 manifest, check one before consuming it, and reconcile a review's correction plan. |
| `horizun_information_container` | Name, seal, verify, inspect and transition information containers across WIP, Shared, Published and Archived folders. |
| `horizun_cde_cloud` | Read a cloud CDE (Autodesk Construction Cloud or an OpenCDE server) by state and cross it against the MIDP; create and update ACC issues. |

<!-- END TOOL CATALOG -->

## Suboperations and modes

A named MCP tool can dispatch many actions. For example, creating a wall, a pipe
and a stair are choices under `horizun_create_elements`; creating a section and
placing a schedule are different actions under `horizun_manage_views`.

The table contains **573 named suboperations and dispatch modes** <!--inventory:operations-->
inside multi-operation tools. A choice is counted once per tool, selector
property and value, including nested selectors. Repeated `oneOf` schema paths
are deduplicated. Some selectors refine another action: these numbers describe
the exposed operation vocabulary, not additional top-level tools.

<!-- BEGIN SUBOPERATIONS -->
| Tool | Selector | Named suboperations and modes |
|---|---|---|
| `get_document_info` | `operation` | `info`, `context` |
| `horizun_document_session` | `operation` | `open`, `save`, `save_as`, `close`, `inspect`, `sync_with_central`, `new_project`, `activate`, `batch`, `exit_application` |
| `horizun_repair_memory` | `operation` | `list`, `advice`, `observe`, `remedy`, `quarantine`, `release` |
| `horizun_save_document` | `operation` | `save_local`, `sync_with_central`, `relinquish_own` |
| `horizun_selection_exchange` | `operation` | `publish`, `read`, `clear`, `capabilities` |
| `horizun_target` | `operation` | `report`, `focus_window` |
| `horizun_selection_context` | `operation` | `context`, `snapshot`, `diff`, `validate_ids`, `view_contents` |
| `horizun_audit_model` | `operation` | `warnings`, `wall_slab`, `save`, `save_as`, `sync_with_central`, `export`, `publish`, `close_with_save`, `batch_open_close` |
| `horizun_verify_changes` | `operation` | `check`, `snapshot`, `compare_to`, `what_if` |
| `horizun_verify_changes` | `action` | `delete`, `join`, `unjoin`, `move` |
| `horizun_delete_verified` | `mode` | `ids`, `purge_unused`, `query` |
| `horizun_navigate` | `operation` | `select`, `clear_selection`, `zoom`, `select_and_zoom`, `open_view` |
| `horizun_validate_ids` | `operation` | `precheck`, `validate` |
| `horizun_query_classification` | `operation` | `keynote_table`, `assembly_code`, `family_lookup_tables`, `unused_codes`, `missing_codes` |
| `horizun_model_diff` | `operation` | `snapshot`, `list`, `compare`, `colorize`, `explain`, `record_quality`, `quality_trend` |
| `horizun_code_check` | `operation` | `check`, `travel_distance`, `energy_readiness`, `headroom` |
| `horizun_undo` | `operation` | `list`, `undo_last` |
| `horizun_audit_support` | `mode` | `floating`, `slab_supports`, `loose_beam_ends`, `coverage_gaps`, `model_offset` |
| `horizun_create_elements` | `kind` | `level`, `grid`, `wall`, `floor`, `ceiling`, `roof`, `room`, `family_instance`, `sprinkler`, `structural_framing`, `structural_column`, `duct`, `pipe`, `conduit`, `cable_tray`, `flex_pipe`, `flex_duct`, `fitting`, `wall_opening`, `slab_opening`, `beam_system`, `wall_foundation`, `accessory_inline`, `mep_system`, `shaft`, `room_separator`, `space`, `area`, `area_boundary`, `reference_plane`, `wall_profile`, `displacement`, `stairs`, `toposolid`, `door`, `window`, `wall_chain` |
| `horizun_create_elements` | `fitting` | `elbow`, `union`, `transition`, `tee`, `takeoff`, `takeoff_or_tee`, `cross`, `cap` |
| `horizun_template_kit` | `operation` | `list`, `load`, `find`, `type`, `rules`, `playbook`, `checks`, `validate`, `audit`, `evidence_schema` |
| `horizun_manage_materials` | `operation` | `create`, `duplicate`, `update`, `set_appearance` |
| `horizun_manage_classification_table` | `operation` | `set_path`, `reload`, `diagnose` |
| `horizun_wall_sweep` | `operation` | `read`, `create_type`, `place`, `place_edge` |
| `horizun_wall_sweep` | `kind` | `slab_edge`, `fascia`, `gutter` |
| `horizun_join_geometry` | `operation` | `read`, `join`, `unjoin`, `switch_order`, `corners`, `fix_corners`, `auto_priority`, `excavate`, `unexcavate` |
| `horizun_room_finishes` | `operation` | `floors`, `baseboards` |
| `horizun_wall_finish` | `operation` | `match_core`, `create_finish_layers`, `convert_to_finish`, `paint_faces` |
| `horizun_wall_finish` | `action` | `paint`, `remove` |
| `horizun_transform_elements` | `operation` | `wall_join`, `wall_attach_top`, `wall_attach_base`, `move`, `move_preserve_pin`, `copy`, `rotate`, `mirror`, `pin`, `unpin`, `change_type`, `change_type_by_rule`, `realign_wall_sketch`, `set_curve`, `move_tag_head`, `set_tag_leader`, `array_linear`, `array_radial`, `rename_level`, `edit_sketch`, `column_attach`, `column_detach` |
| `horizun_manage_parameters` | `operation` | `list_bindings`, `create_shared`, `create_project`, `rebind`, `remove_binding`, `global_list`, `global_create`, `global_set`, `global_delete`, `purge_legacy_marks` |
| `horizun_manage_curtain` | `operation` | `read`, `add_grid_line`, `remove_grid_line`, `set_mullions`, `set_panel_type` |
| `horizun_manage_curtain` | `mode` | `add`, `remove` |
| `horizun_slab_shape` | `operation` | `read`, `add_point`, `add_split_line`, `modify_subelement`, `reset_shape` |
| `horizun_manage_phases` | `operation` | `list`, `element_status`, `set_element_phases`, `create_phase_filter`, `edit_phase_filter`, `rename_phase`, `create_phase`, `assign_design_option` |
| `horizun_manage_assemblies_parts` | `operation` | `list`, `create_parts`, `divide_parts`, `exclude_parts`, `restore_parts`, `dissolve_parts`, `create_assembly`, `assembly_views`, `disassemble` |
| `horizun_manage_styles` | `operation` | `list_object_styles`, `set_object_style`, `create_subcategory`, `list_line_styles`, `create_line_style`, `list_line_patterns`, `create_line_pattern`, `list_fill_patterns`, `create_fill_pattern`, `list_color_schemes`, `create_color_scheme`, `edit_color_scheme`, `apply_color_scheme`, `place_color_legend` |
| `horizun_manage_units` | `operation` | `read`, `set`, `project_information`, `base_points` |
| `horizun_manage_views` | `operation` | `create_floor_plan`, `create_ceiling_plan`, `create_structural_plan`, `create_area_plan`, `create_3d`, `create_drafting`, `create_section`, `create_elevation`, `create_callout`, `duplicate_view`, `apply_template`, `set_phase`, `assign_scope_box`, `set_view_range`, `set_crop`, `set_annotation_crop`, `create_sheet`, `create_placeholder_sheet`, `convert_placeholder_sheet`, `duplicate_sheet`, `place_view`, `place_schedule`, `set_viewport_type`, `align_viewports`, `create_filter`, `apply_filter`, `color_by_value`, `set_element_overrides`, `hide_elements`, `isolate_elements`, `reset_temporary`, `set_category_visibility`, `create_legend`, `place_legend_component`, `edit_filter`, `order_filters`, `explain_graphics`, `create_template`, `set_template_controls`, `sheet_set_list`, `sheet_set_create`, `sheet_set_update`, `sheet_set_delete`, `renumber_sheets`, `create_perspective`, `set_sun_study`, `set_graphic_display`, `hide_outside_crop`, `set_starting_view`, `extend_grids_3d`, `create_room_isometric`, `set_view_properties`, `create_selection_filter` |
| `horizun_manage_views` | `mode` | `center`, `center_x`, `center_y`, `left`, `right`, `top`, `bottom` |
| `horizun_view_crop` | `operation` | `read`, `set_crop_box`, `set_crop_shape`, `reset_crop_shape`, `set_crop_from_elements`, `set_crop_from_room`, `set_annotation_crop_offsets`, `crop_active`, `crop_visible`, `read_section_box`, `section_box_active`, `set_section_box` |
| `horizun_sheet_layout` | `operation` | `get_viewport_box`, `move_viewport`, `auto_layout`, `layout_grid`, `set_view_scale`, `rename`, `set_title` |
| `horizun_view_visibility` | `operation` | `read`, `hide`, `unhide`, `set_overrides`, `clear_overrides`, `hide_foreign_markers`, `marker_scale`, `copy_link_overrides`, `datum_cleanup`, `set_scale`, `explain_overrides`, `override_report`, `link_datum_cleanup`, `graphics_report`, `copy_view_graphics` |
| `horizun_plan_views` | `operation` | `room_views`, `deliverable_set`, `delivery_open`, `delivery_status`, `delivery_record`, `delivery_approve`, `delivery_invalidate` |
| `horizun_planimetry_ops` | `operation` | `datum_extents`, `fit_viewport`, `resolve_overlaps`, `legend_from_families`, `stagger_grid_bubbles`, `move_note`, `note_from_model`, `clone_tag`, `arrange_column`, `set_leader_end`, `reseat_leaders`, `required_notes`, `replace_text`, `sync_sheet_references` |
| `horizun_query_planimetry` | `mode` | `inventory`, `sheets`, `views`, `unplaced_views`, `placements`, `annotations`, `references`, `annotation_overlaps`, `leader_targets`, `annotation_staleness`, `sheet_conflicts`, `free_spot`, `view_ray`, `section_mark_diagnosis`, `iso_inventory`, `rasters` |
| `horizun_fix_planimetry` | `operation` | `set_view_template`, `set_view_scale`, `rename_view`, `rename_sheet`, `place_title_block`, `move_viewport`, `move_schedule`, `clear_element_override`, `set_crop`, `set_view_display` |
| `horizun_plan_annotations` | `operation` | `auto_tags`, `model_notes`, `intent_dimension`, `dimension_set`, `auto_dimension_grids`, `auto_dimension_levels`, `auto_dimension_curtain_walls`, `auto_dimension_openings`, `auto_dimension_heights`, `auto_dimension_room`, `dimension_mode` |
| `horizun_plan_annotations` | `mode` | `wall_thickness`, `opening_width`, `opening_height`, `room_clear_width`, `grid_to_grid`, `chain_along_line`, `level_heights`, `spot_elevation` |
| `horizun_annotate` | `operation` | `text`, `tag`, `dimension`, `angular_dimension`, `radial_dimension`, `diameter_dimension`, `arc_length_dimension`, `spot_elevation`, `spot_coordinate`, `spot_slope` |
| `horizun_query_detail_2d` | `mode` | `resources`, `elements` |
| `horizun_detail_2d` | `operation` | `create_detail_line`, `create_detail_arc`, `create_detail_polyline`, `create_filled_region`, `create_masking_region`, `place_detail_component`, `place_symbol`, `set_line_style`, `draw_order` |
| `horizun_manage_revisions` | `operation` | `create_revision`, `update_revision` |
| `horizun_manage_schedules` | `operation` | `create`, `duplicate`, `rename`, `add_fields`, `remove_fields`, `set_field`, `set_filters`, `set_sorting`, `set_options`, `set_appearance`, `split`, `unsplit` |
| `horizun_manage_schedules` | `kind` | `material_takeoff`, `sheet_list`, `view_list`, `revision_schedule`, `keynote_legend` |
| `horizun_plan_structure` | `operation` | `columns_on_grid_intersections`, `beams_along_grids` |
| `horizun_query_structure` | `mode` | `members`, `hosts`, `covers`, `rebar`, `reinforcement_systems`, `connections`, `coverage`, `quantities`, `analytical`, `loads`, `reconcile`, `bending_schedule`, `parse_notation`, `compare_bars`, `steel_review` |
| `horizun_framing` | `operation` | `wall`, `ceiling`, `read`, `remove` |
| `horizun_manage_groups` | `operation` | `list`, `find_duplicates`, `annotation_report`, `create`, `add_members`, `remove_members`, `rename_type`, `duplicate_type`, `swap_type`, `change_group_type`, `set_group_level`, `place_group`, `ungroup`, `edit_type_members`, `convert_to_link`, `copy_to_levels`, `check_variation` |
| `horizun_manage_worksets` | `operation` | `list`, `status`, `loans`, `create`, `rename`, `move_elements`, `set_default`, `visibility`, `enable`, `create_local`, `borrow` |
| `horizun_quantities` | `mode` | `volume`, `takeoff`, `room_finishes`, `carbon` |
| `horizun_budget_compare` | `operation` | `compare`, `export_bc3` |
| `horizun_catalog_lookup` | `operation` | `leaf`, `search`, `match`, `products`, `bsdd_search`, `bsdd_search_dictionary`, `bsdd_class`, `bsdd_property`, `bsdd_dictionaries` |
| `horizun_link_schedule` | `operation` | `import`, `match`, `write`, `status_view` |
| `horizun_execute_plan` | `kind` | `plan`, `section`, `elevation` |
| `horizun_promote_script` | `operation` | `list`, `show`, `propose`, `review`, `approve`, `activate`, `deactivate`, `source`, `resolve`, `invocation` |
| `horizun_request_python_access` | `operation` | `request`, `status` |
| `horizun_run_procedure` | `operation` | `start`, `advance`, `decide`, `record`, `reconcile`, `status`, `abandon` |
| `horizun_api_help` | `operation` | `describe`, `check_signature` |
| `horizun_project_context` | `operation` | `schema`, `validate`, `questions`, `draft`, `elicit`, `ids_from_loin`, `integrations`, `register_model`, `resolve_model` |
| `horizun_exchange` | `operation` | `emit`, `verify`, `correction_plan_check`, `correction_plan_reverify` |
| `horizun_exchange` | `kind` | `coordination.ledger`, `coordination.status`, `quantities.rows`, `schedule.element_4d`, `model.element_lineage`, `receipt` |
| `horizun_information_container` | `operation` | `name`, `stamp`, `verify`, `inspect`, `transition`, `transmittal`, `record_review`, `register` |
| `horizun_cde_cloud` | `operation` | `list_projects`, `list_states`, `inspect`, `versions`, `issues_list`, `issue_create`, `issue_update` |
<!-- END SUBOPERATIONS -->

Other typed options include the sixteen `horizun_export.format` values:
`pdf`, `pdf_qa`, `dwg`, `dgn`, `dwfx`, `ifc`, `nwc`, `fbx`, `image`, `schedule_csv`, `dwg_layers`, `ifc_setup`, `gbxml`, `rfa`, `cobie`, `mesh_json`. The schema inventory
also records **1971 enumerated argument occurrences** <!--inventory:enumerated_variants-->
across all properties and paths; that figure includes configuration choices and
repeated paths, so it is not used as a tool count.
