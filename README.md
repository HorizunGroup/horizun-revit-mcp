# Horizun Revit MCP: an MCP server that puts an AI agent to work inside Autodesk Revit

**Horizun Revit MCP** is a Model Context Protocol (MCP) server for **Autodesk
Revit 2023–2027**. It lets an AI agent in Claude, ChatGPT Work, Codex or any MCP
client read, model, document and audit a live Revit model on Windows. Built for
architects, engineers and BIM teams by Horizun Group (Miami, USA). Community
edition: free, open source, Apache-2.0. Pro adds MEP, DWG, IFC and coordination.

<a href="https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp-thumbnail"><img src="docs/course-thumbnail.jpg" width="820" alt="Autodesk Revit with the Horizun House model open and Claude reporting the audit of its 19 sheets through Horizun Revit MCP"></a>

**[Download Community](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest)** ·
**[Watch the free one-hour course](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)** ·
**[See Pro](https://horizunhub.com/en/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)** ·
[Demo video](https://www.youtube.com/watch?v=tlFs5p3EM4M) ·
[Español](README.es.md)

[![release](https://img.shields.io/github/v/release/HorizunGroup/horizun-revit-mcp?label=release&color=0696D7)](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest) [![Revit 2023–2027](https://img.shields.io/badge/Revit-2023%E2%80%932027-0696D7)](#compatibility-revit-versions-and-ai-clients) [![license Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue)](LICENSE) [![MCP registry](https://img.shields.io/badge/MCP%20registry-io.github.HorizunGroup%2Fhorizun--revit--mcp-6E56CF)](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.HorizunGroup%2Fhorizun-revit-mcp/versions/latest) [![GitHub stars](https://img.shields.io/github/stars/HorizunGroup/horizun-revit-mcp?label=GitHub%20stars)](https://github.com/HorizunGroup/horizun-revit-mcp/stargazers)

You describe the work in plain language. The agent rehearses each change, applies
it when you confirm, and reads it back from the model before reporting it done.

## What you can ask an AI agent to do in Revit

- "List the doors on Level 2 with an empty Mark and number them by room."
- "Add a finish floor and baseboards to every room on Level 1."
- "Make a sheet for each floor plan, place the plan, tag the doors and number the sheets from A-101."
- "Audit the model before delivery: unnamed views, duplicate marks, rooms without area, warnings."
- "Compare the concrete quantities with this budget and list the items that differ by more than 5 %."
- Pro: "Model the supply ducts from this DWG and connect them to the air handler."

## Install Horizun Revit MCP in three steps

1. **Download** `horizun-mcp-<version>-setup.exe` from the
   [latest release](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest)
   and run it with Revit closed. No Git, Visual Studio or .NET SDK, and no
   administrator rights.
2. **Connect your AI client** (table below).
3. **Open a model in Revit** and ask the agent to call `horizun_health`. It
   answers with the version, the Revit year and the active document.

| AI client | How it connects |
|---|---|
| Claude Code, Codex | Setup registers the server. Reopen the client. |
| Claude Desktop | In **Settings → Extensions**, add the `.mcpb` that Setup leaves in `Documents\Horizun-Revit-MCP`. |
| ChatGPT Work | Through OpenAI's Secure MCP Tunnel to the installed server. |
| Cursor, Cline, Windsurf and other MCP clients | Register the installed `horizun-mcp.exe` by its full path. |

<details><summary>Install from PowerShell in one line</summary>

It runs Setup only when the SHA-256 and the Authenticode signature of the release match.

```powershell
$s = irm https://raw.githubusercontent.com/HorizunGroup/horizun-revit-mcp/main/install-release.ps1; & ([scriptblock]::Create($s))
```

</details>

Every step in detail: [installation guide](docs/INSTALL-STEP-BY-STEP.md) · [client guide](docs/CLIENTS.md).
Pro installs from [Horizun Suite](https://horizunhub.com/en/apps/horizun-suite/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp).

## Compatibility: Revit versions and AI clients

As of December 2026:

| | |
|---|---|
| Autodesk Revit | 2023, 2024, 2025, 2026 and 2027 |
| Operating system | Windows 10 or 11, 64-bit |
| AI clients | Claude Desktop, Claude Code, Codex, ChatGPT Work, Cursor, Cline, Windsurf and any MCP client over stdio |
| MCP protocol | 2025-11-25 |
| Current versions | Community 6.0.0 · Pro 6.0.14 |

## Community and Pro editions

Community has **110 tools** <!--inventory:tools--> and **573 operations** <!--inventory:operations-->; Pro has 152 tools and 706 operations (December 2026).

| | Community | Pro |
|---|---|---|
| Price | Free, open source (Apache-2.0) | [Annual plan](https://horizunhub.com/en/pricing/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) |
| Architecture and structure: walls, floors, roofs, stairs, beams, columns, terrain | Yes | Yes |
| Views, sheets, schedules, tags and dimensions | Yes | Yes |
| Audits, quantities, budget comparison, Excel and Power BI | Yes | Yes |
| Export to PDF, DWG, IFC, NWC and images | Yes | Yes |
| MEP routing and connections | — | Yes |
| DWG to BIM and IFC to BIM | — | Yes |
| Reinforcement, point clouds and family authoring | — | Yes |
| Coordination: links, clash detection, the Navisworks loop | — | Yes |
| Installed with | Setup from this repository | Horizun Suite |

Community 6.0.0 stays available; new tools ship in Pro. Area by area: [editions and versions](docs/EDITIONS.md).

## One agent across Revit, Navisworks, Civil 3D, MS Project and Power BI

<img src="docs/img/horizun-ecosystem-overview.svg" width="980" alt="Horizun Revit MCP in the centre, connected to NavisCoord Pro for Navisworks (clashes and their status), Horizun Civil 3D MCP Pro (terrain as LandXML), Horizun MS Project MCP Pro (schedule and quantities) and Horizun Power BI MCP Pro (model data)">

Horizun makes an MCP server for each application. They exchange work through
files the agent carries from one to the next: clashes between Navisworks and
Revit, Civil 3D terrain into a Revit Toposolid, the MS Project schedule for 4D,
and model data to Power BI.

[NavisCoord Pro](https://horizunhub.com/en/apps/naviscoord-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) ·
[Civil 3D MCP Pro](https://horizunhub.com/en/apps/horizun-civil3d-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) ·
[MS Project MCP Pro](https://horizunhub.com/en/apps/horizun-msproject-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) ·
[Power BI MCP Pro](https://horizunhub.com/en/apps/horizun-pbi-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) ·
[Horizun Connector](https://horizunhub.com/en/apps/horizun-connector/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) for ACC and BIM 360 ·
[every connection and its tools](docs/ECOSYSTEM.md)

## Security and privacy

- **Your model stays on your computer.** The server and the add-in run locally; Horizun receives no models, prompts or telemetry.
- **You approve the changes.** Typed writes are rehearsed first and applied with a confirmation token. Running Python inside Revit is off until the computer's owner turns it on.
- **Signed releases.** Setup and binaries are signed with Authenticode by HORIZUN GROUP S.A.S. ([code-signing policy](CODE-SIGNING-POLICY.md)).

Details: [security and privacy summary](docs/SECURITY-AND-PRIVACY.md) · [security model](docs/security-model.md) · [privacy policy](docs/PRIVACY.md).

## Free course: direct an AI agent in Revit

[Horizun Revit MCP Pro: Advanced](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)
is a free video course in English: 17 short lessons, one hour in total, each one
a real task run by the agent and checked in the model. No account needed. [Lessons and courses in Spanish](docs/COURSES.md).

## FAQ

### What is a Revit MCP server?

A Revit MCP server is a program that connects an AI assistant to Autodesk Revit
through the Model Context Protocol (MCP), the open standard AI clients use to
call external tools. With one installed, an assistant such as Claude or ChatGPT
can read the open model and act on it, instead of only answering questions about
Revit. Horizun Revit MCP is one such server, for Revit 2023–2027.

### Which Revit MCP can write to the model?

Horizun Revit MCP writes to the model. It creates and edits walls, floors, roofs,
rooms, views, sheets, schedules, tags, dimensions and parameters through typed
tools. Each typed write runs first as a rehearsal, is applied with a confirmation
token, and is read back from the model after the commit. Horizun publishes a
[comparison of Revit MCP servers](https://horizunhub.com/en/revit-mcp-comparison/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)
with its sources.

### How do I connect Claude or ChatGPT to Revit?

Install Horizun Revit MCP on the Windows computer that runs Revit, then connect
your client. Claude Code and Codex are registered by Setup. Claude Desktop takes
the `.mcpb` extension that Setup leaves in Documents. ChatGPT Work connects through
OpenAI's Secure MCP Tunnel. Open a model and ask the agent to call
`horizun_health` to confirm the connection.

### Is there a free Revit MCP?

Yes. Horizun Revit MCP Community 6.0.0 is free and open source under the
Apache-2.0 license, with 110 tools for architecture, structure, drawings, sheets,
audits, quantities, Excel, Power BI and exports. It is downloaded from this
repository's releases, with no time limit and no account. The paid Pro edition
(152 tools, December 2026) adds MEP, DWG and IFC to BIM, reinforcement, point
clouds, families and coordination.

### Which Revit versions does Horizun Revit MCP support?

Horizun Revit MCP supports Autodesk Revit 2023, 2024, 2025, 2026 and 2027 on
Windows 10 or 11 (64-bit), as of December 2026. Setup installs one add-in for each
Revit year it finds on the computer, and each add-in is compiled against that
year's own Revit API. Revit LT is not supported, because it does not load add-ins.

### Does it work with Navisworks, Civil 3D, MS Project and Power BI?

Yes, through Horizun's other MCP servers: NavisCoord Pro for Navisworks, Horizun
Civil 3D MCP Pro, Horizun MS Project MCP Pro and Horizun Power BI MCP Pro. They
exchange clashes, terrain, schedules and model data with Revit through files the
agent carries between applications. The Pro editions are installed and updated
together with Horizun Suite. [Every connection](docs/ECOSYSTEM.md).

### Is my Revit model sent to the cloud?

Not by Horizun. The server and the add-in run on your computer and talk to each
other over a local Windows named pipe; Horizun receives no models, prompts or
telemetry. What a tool returns goes to the AI client you chose, which sends it to
its language model under that provider's terms. Pro only checks its licence
online, without model data.

### Do I need to know Dynamo, Python or the Revit API?

No. You describe the work in plain language and the agent chooses the typed tools,
which already contain the Revit API logic. Custom Python is available for cases no
tool covers, but it is off by default and only the computer's owner can enable it.
You do need to know Revit well enough to review what the agent delivers.

### Who makes Horizun Revit MCP?

Horizun Group, a digital engineering firm for construction based in Miami, USA,
working since 2018. Horizun also makes MCP servers for Navisworks, Civil 3D,
Microsoft Project and Power BI, the Horizun Suite installer and the Horizun
Academy courses, all at [horizunhub.com](https://horizunhub.com/en/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp).

## Documentation

| Topic | Document |
|---|---|
| Every tool and operation | [Tool catalog](docs/TOOL-CATALOG.md) |
| Installing and connecting clients | [Installation guide](docs/INSTALL-STEP-BY-STEP.md) · [clients](docs/CLIENTS.md) |
| Editions and versions | [Community and Pro, area by area](docs/EDITIONS.md) · [changelog](CHANGELOG.md) |
| **If you imported an IFC with Pro 6.0.11 or earlier** | [Known issues: check columns and beams](docs/KNOWN-ISSUES.md) |
| Permissions and tool discovery | [Permission profiles](docs/PERMISSIONS-AND-DISCOVERY.md) · [tool groups](docs/TOOL-GROUPS.md) |
| Error codes | [Error codes and health states](docs/ERROR-CODES.md) |
| Small local models | [Ollama and qwen3:8b](docs/LOCAL-MODELS.md) |
| Tests and release evidence | [Tests and evidence](docs/TESTS-AND-EVIDENCE.md) |
| Ecosystem | [Connections with Navisworks, Civil 3D, MS Project and Power BI](docs/ECOSYSTEM.md) |
| For AI agents and contributors | [AGENTS.md](AGENTS.md) · [llms.txt](llms.txt) · [build from source](docs/BUILDING.md) · [contribute](CONTRIBUTING.md) |

## License and trademarks

**Apache-2.0:** [LICENSE](LICENSE), [NOTICE](NOTICE), [third-party notices](THIRD-PARTY-NOTICES.md).
The Revit API is not redistributed. Autodesk and Revit are trademarks of Autodesk;
this project is not affiliated with, endorsed by or sponsored by Autodesk.
