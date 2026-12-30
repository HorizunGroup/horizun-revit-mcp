# Horizun Revit MCP error codes and health states

Every failed tool call of Horizun Revit MCP returns a stable, machine-readable `error_code`, and `horizun_health` always answers with one of seven states. This page lists each code and state of the Community edition, what it means and what an AI agent or a person should do next. A test keeps this table in step with the code.

*Last updated: December 2026.* · [Back to the README](../README.md) · [Español](ERROR-CODES.es.md)

## Error codes and health states

Every failed call carries a stable, machine-readable `error_code` (snake_case, never project data) in `structuredContent` and, as a last line, in the text. `exception_type` (the bare type name, such as `InvalidOperationException`) and `limite_ms` (the limit that was hit) are added where they apply, and the original message and diagnostics are unchanged. Branch on the code, not on the wording. `error_no_clasificado` is the generic fallback and is meant to be rare. Protocol-level JSON-RPC errors (malformed request, unknown tool) keep their numeric JSON-RPC code; the table covers tool-call failures.

| `error_code` | Meaning | What to do |
|---|---|---|
| `revit_no_disponible` | No Revit with the Horizun add-in answers (not running, stale bridge, pipe closed). | Ask the person to open Revit with the add-in loaded; do not retry in a loop. |
| `revit_sin_documento` | Revit is up but has no active document. | Ask the person to open the model, then call `horizun_health`. |
| `revit_ocupado` | Revit is inside a command or a modal dialog and does not service the bridge. | Ask the person to answer or close the dialog; retry once after `retry_after_ms`. |
| `cancelado` | The request or operation was cancelled. | Read execution and transaction evidence before retrying a write; cancellation alone does not prove rollback. |
| `sin_vista` | The operation needs an active view and none is available. | Activate an appropriate view and retry. |
| `documento_no_activo` | The named document exists but is not active for this operation. | Activate the intended document and repeat the rehearsal. |
| `documento_objetivo_ambiguo` | The target is ambiguous or missing: several Revit instances, or `target_document` absent, unmatched or changed. | Choose with `horizun_target` and pass the exact `target_document`; never guess. |
| `python_error_sintaxis` | The `horizun_execute_python` script does not compile. It was refused before any transaction opened; the model was not touched. | Fix the line named in the message and resend; nothing needs undoing. |
| `python_excepcion` | The script itself raised (`exception_type`: ValueError, NameError, ...). | Read the traceback, fix the script, and re-check the model before retrying. |
| `api_revit_excepcion` | The Revit API raised (`exception_type`: InvalidOperationException, ...), in a typed command or in a script. | Read the message; usually the element, view or state does not allow the operation. Do not repeat it unchanged. |
| `family_document_open` | The family source is already open in Revit; the reload was refused before writing. | Close the family, saving changes if needed, or use a copy, then retry. |
| `transaccion_revertida` | The transaction was rolled back, so the model keeps its previous state (`causa_error_code` names the original cause in scripts). | Fix the cause, then rerun; check `changes_applied` and `transaction_status` first. |
| `elemento_no_encontrado` | A view, element, type or level that the call names does not exist (or no longer). | List again (`horizun_list_elements`, `horizun_query_model`) and use the current ids or names. |
| `esquema_invalido` | The arguments break the tool contract (missing, wrong type or range, unknown argument). | Read `schema_help` or `horizun://contract/tools/{tool}` and resend valid arguments. |
| `confirmacion_requerida` | A write was sent without the `confirmation_token` of its dry run. | Run the same call with `dry_run=true`, review the plan, then apply with its token. |
| `token_invalido_o_vencido` | The token is unknown, expired, already used, or the plan or model moved after the dry run. | Rehearse again with the request you really mean and use the new token once. |
| `tiempo_agotado` | The call exceeded its limit (`limite_ms`). It may still be running inside Revit. | Check `never_started` and the retry advice in the detail; do not resend a write without its idempotency key. |
| `annotation_budget_exhausted` | Annotate stopped at a checkpoint after spending its 120-second Revit budget. The detail includes `budget_ms`, `elapsed_ms`, and `rows_attempted`. | Check `rollback_confirmed` if a transaction started. Retry with a smaller batch once the model state is confirmed. |
| `permiso_python_requerido` | `horizun_execute_python` is off on this machine; only the owner can enable it. | Use typed tools, or ask the owner (Python ON/OFF button in Revit). |
| `contrato_incompatible` | Server and add-in were built from different contracts or versions; nothing was sent. | Update or redeploy the add-in and restart Revit. |
| `herramienta_desactivada` | The tool is switched off by settings or by its toolset. | Ask the owner to enable it; use another tool meanwhile. |
| `permiso_insuficiente` | The permission profile does not allow this write. | Ask the owner for the needed profile; do not work around it. |
| `llamada_en_cuarentena` | The same call already failed in a way a person marked as not to retry. | Change the call or ask the person who quarantined it. |
| `adjunto_imagen_fallido` | Revit produced the image but the server could not attach it. | Read `image_path` in the result, or capture with a smaller `pixel_size`. |
| `respuesta_demasiado_grande` | The reply exceeded the byte limit; the command ran but its answer was dropped. | Ask for less (narrower category, fewer ids, one view) instead of repeating. |
| `transporte_fallido` | The pipe to Revit failed for a reason that is not a timeout or a closed Revit. | Read `phase` and `retry` in the detail before deciding to resend. |
| `captura_sin_resultado` | `horizun_capture_view` exported nothing usable (no file, empty file, or larger than `pixel_size`). | Do not treat the view as seen; frame fewer elements or change the view and retry. |
| `precondicion_no_cumplida` | The call is well-formed but the model, the plan or the destination does not allow it; the command declined before acting (nothing was changed). | Read the message for the unmet condition (file exists with `overwrite=false`, wrong view type, read-only document, unusable plan), fix it and resend. |
| `entrada_invalida` | The input has a valid shape but a value cannot be resolved or is invalid for the requested operation, such as an unknown schedule-filter level. | Read the action errors and candidates, correct the value and rehearse again; inspect `transaction_status` for whether a transaction began. |
| `verificacion_fallida` | The write ran but the post-check could not confirm it; success is not claimed and the state may be uncertain. | Read the model back (`horizun_verify_changes`, a query) before retrying; do not repeat the write blindly. |
| `archivo_no_accesible` | A file the call needs cannot be read, parsed or written (path, permissions, format). | Check the path and that the file is closed and valid, then resend. |
| `familia_version_mas_nueva` | A family (.rfa) was saved in a newer Revit than the one running; Revit cannot load it and the API cannot downgrade it. Checked before anything opens. | Use one of the `alternates` the reply lists (same family saved in this year or older), or ask for a copy saved in this Revit's year. |
| `miembro_de_grupo` | An element asked to move, rotate or take a new line is a member of a model group. Revit leaves a group member where it is without an error (MoveElement returns, the commit then fails for a multi-instance group). Refused before anything is written. | `horizun_manage_groups` `operation=edit_type_members` with `scope=type` (every instance, verified one by one, external MEP connections kept), or `operation=ungroup` when only that copy should change. |
| `documentacion_violada` | `horizun_execute_python` with `documentation_only=true` changed something outside views, sheets, annotation and view-owned elements (a wall moved, a type edited) or could not prove it did not; the whole run was rolled back and re-read. The reply names every offending id in `documentation_only_check.offending_ids`. | Use the typed tool for that change, or drop `documentation_only` if the change to the model is intended. |
| `error_interno` | An exception outside the Revit API (a bug in the bridge); `exception_type` names it. | Report it with `exception_type` and the tool name; do not loop. |
| `error_no_clasificado` | Nothing above matched. It must stay rare; every one is a gap in the catalog. | Read the message and report it so a code can be added. |

Error codes that only the Pro edition raises (`licencia_requerida`, `colision_tipos_destino`, `ifc_strict`, `ifc_strict_post`) are documented with the Pro edition.

`horizun_execute_python` compiles the script before anything can open a transaction: a syntax error returns `python_error_sintaxis` and the model is not touched. A failed run is told apart as `python_excepcion` (the script), `api_revit_excepcion` (the Revit API) or `transaccion_revertida` (Revit threw the work away).

`horizun_health` always answers, never with an exception. Beside its usual fields it reports `estado`, and `retry_after_ms` when waiting is the right move:

| `estado` | Meaning | What to do |
|---|---|---|
| `listo` | Revit answered and has an active document. | Proceed. |
| `sin_documento` | Revit answered; no document is open. | Ask for the model to be opened. |
| `arrancando` | A Revit process exists but its bridge is not up yet. | Wait `retry_after_ms` (5 s) and retry once. |
| `host_cerrado` | No Revit process is running. | Ask the person to open Revit with the add-in loaded. |
| `ocupado` | The bridge exists but Revit did not answer in time or is on a dialog. | Wait `retry_after_ms` (10 s), retry once, then ask the person. |
| `puente_inaccesible` | No usable bridge (for example, a contract mismatch). | Wait `retry_after_ms` (15 s) once; if it persists, tell the person with the `error_code`. |
| `varias_instancias` | Several Revit instances have the bridge loaded and none was chosen; `instances` lists pid, year, build and active document, `target_required` is true. | Call `horizun_target` with the pid of the instance holding the model, then `horizun_health` again. |
