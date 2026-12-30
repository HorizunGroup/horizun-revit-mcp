# Horizun Revit MCP permission profiles, extensibility and tool discovery

Horizun Revit MCP has three permission profiles: `safe_write` (the default: verified typed edits inside the model), `full_write` (adds file, export and document operations) and `unsafe_code` (adds owner-enabled Python). The profile and the active tool packs decide which tools a session lists. This page explains the profiles, composable plans, Python access and how a client discovers tools and exact schemas.

*Last updated: December 2026.* · [Back to the README](../README.md) · [Español](PERMISSIONS-AND-DISCOVERY.es.md)

## Extensibility, permissions and tool discovery

**Compose new workflows:** `horizun_execute_plan` connects up to 100 typed actions
using prior results and named dependencies, with TransactionGroup rollback.
Task-specific project standards, catalogs and CAD interpretation rules are inputs.
**Extend to custom Revit API work:** an owner may enable `horizun_execute_python`
for client-generated Python, including the standard library, preflight and
structured script evidence. The Python ON/OFF grant persists until revoked.
Python results remain self-reported with `host_verified: false`.

The following profiles were measured against the **1.3.3** server binary (historical; current counts are in the table above)
in isolated settings directories using actual MCP `tools/list` calls:

| Profile and packs | Tools announced | Why |
|---|---:|---|
| `safe_write`, all packs, Python off | 70 | Default in-model work; external-effect tools are filtered |
| `full_write`, all packs, Python off | 79 | Adds file/export/document and other external-effect operations |
| `unsafe_code`, all packs, Python enabled | 80 | Complete catalog, including custom Python |
| `safe_write`, `core` only | 4 | Deliberately minimal connection and job-management set |

A session exposing fewer tools can be correctly configured for a narrow task.
Inspect `horizun_health` and the `horizun://security/current-profile` resource
before comparing a session with the complete catalog. Owners control permissions;
an evaluator does not need to enable arbitrary code just to read the catalog.

For clients that support them, the server also offers standard MCP Resources,
Prompts, Completions, logging and durable Tasks. Resources expose the compiled
tool contract, build identity, effective profile and BIM workflow guidance.
Named prompts cover family QA/QC, room documentation, audits and delivery.
These protocol features and workflow prompts are additional to the tool count.
`tools/list` schemas are abridged; the exact one is `horizun://contract/tools/{tool}`
(or `.../{tool}/{variant}` for one `create_elements` kind or `document_session`
operation), and a failed call that violates it names the failing path and that URI
(with `structuredContent.schema_help` when the reply is structured) ([details](TOOLS-EXTENDED.md#advertised-schemas-and-the-contract)).

Tool packs, compact/summary queries, selected-field projections and durable jobs
help manage context and long-running work. Calls use a bounded 16-slot FIFO
queue; queued work can be cancelled before execution. Long operations expose a
persistent job ID and readable status. [Architecture](ARCHITECTURE.md).
