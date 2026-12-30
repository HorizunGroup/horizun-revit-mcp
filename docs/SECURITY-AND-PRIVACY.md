# Horizun Revit MCP security and privacy summary: what stays on your computer and what goes out

Horizun Revit MCP runs entirely on your Windows computer: the MCP server and the Revit add-in talk over a local named pipe, and Horizun receives no models, prompts, file paths or telemetry. This page lists every network call the product can make, when it happens and what is sent, and the default permissions. The full threat model is in [security-model.md](security-model.md) and the policy in [PRIVACY.md](PRIVACY.md).

*Last updated: December 2026.* · [Back to the README](../README.md) · [Español](SECURITY-AND-PRIVACY.es.md)

## Security and privacy

**Your model stays on your computer.** The server and the add-in run locally.
They talk to each other over a Windows named pipe that is not reachable from
the network, and to your MCP client over standard input/output. Horizun runs
no telemetry, analytics or crash reporting, and does not receive your models,
prompts or file paths.

**What the AI provider sees.** Whatever a tool returns (element data, names,
quantities, images) goes to your MCP client, which sends it to the language
model you chose under that provider's own terms. Horizun does not pick that
provider and does not get a copy.

**Network calls.** Only the Pro licence check runs on its own; everything else happens only when you call that tool or run that script:

| When | Goes to | What is sent |
|---|---|---|
| Pro licence check (Pro only): on activation, then on any tool call once the last check is 24 hours old or more | horizunhub.com | Licence token, a machine id derived from Windows (MachineGuid), the computer name and the product name. No model data. Pro keeps working for up to 72 hours without a connection. |
| `horizun_power_bi_push`, and `horizun_budget_compare` with Power BI output | Microsoft Power BI, and Microsoft Entra ID when a service principal is configured | The rows and the dataset you selected |
| `horizun_cde_cloud` | Autodesk Construction Cloud, or the OpenCDE server you configured | Requests for the projects, folders and document versions you asked to read; for ACC issues, the issues you asked to create or update. It uses the Autodesk or OpenCDE credential configured on this computer. |
| `horizun_catalog_lookup` (classification search) | buildingSMART bSDD | The search text and the dictionary or class you named |
| The PowerShell bootstrap | GitHub | Download of the release and its checksum |
| `horizun_execute_python` (off by default) | Whatever the script you approved calls | Decided by that script, not by Horizun |

**Permissions.** A fresh install uses the `safe_write` profile: the verified
typed edits described above.
Running Python inside Revit is off until the computer's owner turns it on in
Revit (**Python ON/OFF**); an AI client cannot turn it on. Synchronizing with
central needs a higher profile plus the owner's approval. Edits that name
existing elements can carry their `unique_id`, and the whole call is refused,
writing nothing, if an element is not the one that was rehearsed.

An organisation can also enable an optional Application Insights forwarder in
its own Azure tenant; it is off by default (see the privacy policy).

More detail: [security model](security-model.md) ·
[privacy policy](PRIVACY.md) · [report a vulnerability](../SECURITY.md).
