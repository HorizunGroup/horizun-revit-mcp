# Using Horizun Revit MCP with small local models (Ollama, qwen3:8b)

Horizun Revit MCP has a local schema mode for small language models that run on your own computer, such as `qwen3:8b` with Ollama. It advertises up to 11 essential tools with short descriptions, so the tool list fits in a 16,384-token context. This page gives the settings and the measured sizes.

*Last updated: December 2026.* · [Back to the README](../README.md) · [Español](LOCAL-MODELS.es.md)

## Small local models (Ollama / qwen3:8b)

Set `HORIZUN_SCHEMA_MODE=local` (or `HORIZUN_PROFILE=local`) in the **MCP server
process**, and use `qwen3:8b` with Ollama chat `options.num_ctx=16384` in your agent.
The local surface advertises up to 11 essential tools, including search/describe/call,
with common arguments and descriptions of at most 200 characters. Permission profiles
and enabled toolsets still apply; `safe_write` currently exposes 10 of these tools.
Advanced arguments and other tools remain available through `horizun_describe_tool`
and `horizun_call_tool`. Search tasks in either language, e.g. `query="count walls"`
or `query="contar muros"` in `horizun_list_tools`.

Search returns the best three relevant matches, including partial Spanish/English tasks
such as `create_sheet`, `place_view`, `tag de puertas visibles` and `planta`.
Before using a view or level ID, call `get_document_info` with
`{"operation":"context","max_rows":100}`. It lists levels (ID, name, elevation in metres)
and non-template views (ID, name, type, associated level); follow `next_offset` until null.
Missing view/level lookups in capture, navigation and creation return nearby valid names
and IDs without substituting them. Permission and toolset filters still apply.

Local mode automatically compacts successful read replies: short text plus the data
once in `structuredContent`, without verbose queue/safety payloads. Coverage, paging,
sanitization and safety findings remain; writes and errors retain their verification
and diagnostics. Use `max_rows=1` for `horizun_list_elements` counts, or
`response_mode="summary"` for `horizun_query_model`. Rows are never silently dropped.
`HORIZUN_RESPONSE=compact` also works in other schema modes; `full` opts out.

Measured over isolated stdio: **local 2,753 estimated tokens** with `safe_write`,
2,948 with all 11 tools (`ceil(UTF-16 characters/4)`). The complete 11-tool JSON
also measured **2,647 Qwen3:8b tokens** through Ollama raw prompt evaluation;
this excludes the agent's conversation and tool-template overhead.
See [configuration and live-test instructions](CLIENTS.md#ollama--qwen-small-local-models).
Revit/Ollama live performance has not been re-tested for this change.
