# Horizun Revit MCP: a Revit MCP server that lets your AI agent write to the model and reads every typed change back

Horizun Revit MCP is an MCP server and Revit add-in that lets an AI agent (Claude,
ChatGPT, Codex or any MCP client) read and change a live **Autodesk Revit 2023–2027**
model on a Windows computer. It is for architects, engineers and BIM coordinators
who want the agent to carry out modeling, documentation and audit work in the
model: number the doors on Level 2 by room, make and tag one sheet per floor plan,
or audit the model before delivery. Typed model writes run first as a dry run by
default, are applied with that dry run's confirmation token, and are read back
from the model after the commit; the agent reports a change as done only when the
read-back matches. The Community edition is open source under Apache-2.0 (110
tools); Pro 6.0.11 has 152 tools (December 2026). Both are part of the Horizun
ecosystem, which also has MCP servers for Navisworks, Civil 3D, MS Project and
Power BI.

Your model stays on your computer: Horizun receives no models, prompts or
telemetry ([details](#security-and-privacy)). Made in Colombia by Horizun Group.

**English** · **[Español](README.es.md)**

[![ci](https://img.shields.io/github/actions/workflow/status/HorizunGroup/horizun-revit-mcp/ci.yml?branch=main&label=ci&logo=githubactions&logoColor=white)](https://github.com/HorizunGroup/horizun-revit-mcp/actions/workflows/ci.yml) [![codeql](https://img.shields.io/github/actions/workflow/status/HorizunGroup/horizun-revit-mcp/codeql.yml?branch=main&label=codeql&logo=github)](https://github.com/HorizunGroup/horizun-revit-mcp/actions/workflows/codeql.yml) [![release](https://img.shields.io/github/v/release/HorizunGroup/horizun-revit-mcp?label=release&color=0696D7)](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest) [![Revit 2023–2027](https://img.shields.io/badge/Revit-2023%E2%80%932027-0696D7)](#requirements) [![MCP registry](https://img.shields.io/badge/MCP%20registry-io.github.HorizunGroup%2Fhorizun--revit--mcp-6E56CF)](https://registry.modelcontextprotocol.io/) [![license Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue)](LICENSE) [![Listed on mcpservers.org](https://img.shields.io/badge/mcpservers.org-listed-16b6c0)](https://mcpservers.org/servers/horizungroup/horizun-revit-mcp) [![GitHub stars](https://img.shields.io/github/stars/HorizunGroup/horizun-revit-mcp?label=GitHub%20stars)](https://github.com/HorizunGroup/horizun-revit-mcp/stargazers)

**[Download Community](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest)** ·
**[Watch the demo](https://www.youtube.com/watch?v=tlFs5p3EM4M)** ·
**[Free 1-hour course](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)** ·
[Compare Revit MCP servers](https://horizunhub.com/en/revit-mcp-comparison/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) ·
[Horizun ecosystem](#horizun-ecosystem) ·
[FAQ](#faq) ·
[Install](#install) ·
[Security and privacy](#security-and-privacy) ·
[Community vs Pro](#community-vs-pro) ·
[All tools](#complete-tool-catalog)

Releases since v4.0.1 are signed by HORIZUN GROUP S.A.S. with a Certum certificate ([how to check](#install)).

## Learn to direct it

<a href="https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp-thumbnail"><img src="docs/course-thumbnail.jpg" width="720" alt="Free course Horizun Revit MCP Pro: Advanced. Revit with the Horizun House and Claude reporting an audit of its 19 sheets"></a>

### Free course in English: Horizun Revit MCP Pro: Advanced

[Horizun Revit MCP Pro: Advanced](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) is a free video course in English: 17 short lessons, from installing
the Pro edition to batch work. From Lesson 3 on, each lesson is a real task run with the agent and checked in the model.
It teaches the **Pro edition**. Some lessons use Pro tools that are not in this Community repository
(see [Community vs Pro](#community-vs-pro)); the way of working it teaches applies to both editions.

<details><summary>17 lessons · 60:01</summary>

| Lesson | Title | Length |
|---|---|---|
| 0 | Setup: [Install from Horizun Suite](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-0) | 3:15 |
| 1 | [Install Pro and Read the Signing Prompt](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-1) | 4:06 |
| 2 | [Activate the Pro License](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-2) | 3:14 |
| 3 | [Health Check and the First Verified Answer](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-3) | 3:14 |
| 4 | [Write Requests That Can't Be Misread](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-4) | 3:07 |
| 5 | [Rehearse, Approve, Apply, Read Back](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-5) | 3:36 |
| 6 | [Audit the Model Before Handoff](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-6) | 2:53 |
| 7 | [Check Beam Supports](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-7) | 2:40 |
| 8 | [Audit Sheets by Finding and Coverage](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-8) | 3:28 |
| 9 | [Build a Review Sheet with a Plan](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-9) | 4:18 |
| 10 | [Check Clashes Across Links](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-10) | 2:54 |
| 11 | [Reconcile a Quantity Against a Schedule](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-11) | 3:30 |
| 12 | [Read the Template Kit Before You Model](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-12) | 3:16 |
| 13 | [Model One Wall with the Types You Already Have](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-13) | 3:58 |
| 14 | [Audit → Fix → Re-audit](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-14) | 4:45 |
| 15 | [One Plan, Many Writes](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-15) | 4:17 |
| 16 | [Batch-Read Closed Copies](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-16) | 3:30 |
| | **Total** | **60:01** |

</details>

Horizun Hub teaches, in Spanish, how to direct AI agents in real construction and design work, and how to review what they deliver before you sign it. The course for this MCP is [Opera agentes en Revit](https://horizunhub.com/academia/revit-con-agentes/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp): short classes on real construction work, with a verifiable certificate.

New to agents? Level 1 of [Opera agentes de IA desde cero](https://horizunhub.com/academia/agentes-ia-desde-cero/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) is free with an account.

## What you can ask

Requests like these, typed in your MCP client with a model open in Revit:

- "List the doors on Level 2 with an empty Mark and number them by room."
- "Add a finish floor and baseboards to every room on Level 1."
- "Make a sheet for each floor plan, place the plan, tag the doors and number the sheets A-101 onward."
- "Audit the model before delivery: unnamed views, duplicate marks, rooms without area, warnings."
- "Export the door schedule to Excel and the sheets of set 03 to one PDF."
- "Compare the concrete quantities with this budget and list the items that differ by more than 5 %."
- Pro: "Model the supply ducts from this DWG and connect them to the air handler."
- Pro: "Run a clash check between the mechanical and structural links and give me the list as CSV."

Before the first change, the agent should say back what it will change, on
which elements and how you will know it is right. Typed model writes run
as a rehearsal by default, and are committed only when the same request comes back
with its confirmation token.

## Two editions

- **Community 6.0.0** (this repository): 110 tools for architecture and structure,
  drawings and sheets, audits, quantities, Excel, Power BI and exports.
  Community 6.0.0 is the stable free edition and stays available under
  Apache-2.0; new tools and updates ship in Pro.
- **Pro 6.0.11** (paid annual plan, installed and updated with Horizun Suite): 152
  tools as of December 2026. Adds MEP, DWG and IFC to BIM, reinforcement, point
  clouds, families and coordination, including the Revit side of the Navisworks
  clash loop.
  **[Pro plans and pricing](https://horizunhub.com/en/pricing/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)** (page in Spanish)
  · [Pro product page](https://horizunhub.com/en/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)

**Tested on 101 tasks from client projects** (same tasks and pass criterion for
every version, Revit 2025 and 2026, November 2026): Pro 6.0.1 completed 99, and
Community 6.0.0, which lacks the Pro tools for MEP routing, DWG and IFC to BIM,
reinforcement, point clouds, families and coordination, completed 49
([details](#101-real-client-tasks)). On 30 tasks on
one model in Revit 2025, graded by a second, read-only AI agent (December 2026),
Pro 6.0.6 passed 29 of 30 (the first pass had 3 failures; 4 tasks were re-run
after fixes to the tools and, in two of them, to the pass criterion; one of
those, wall finishes by room, was finally passed by the automatic checker, not
by the grader). Pro 6.0.11 also passed 29 of 30
([tasks and results](https://horizunhub.com/en/revit-mcp-tests/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)).
Both are Horizun's own tests, not independent ones.

The task that did not pass is building a model from an IFC. In the 6.0.6 run the
agent modeled 10 of 12 floors, 17 % fewer, and the criterion allows 10 %. The IFC
marks the other two as roofs and the agent asked what to do with them, so the
grader marked it "justified question"; read strictly, it does not pass, and that
is how it is counted here. A later check found 5 of the 16 columns 11 to 53 mm
off their place, in 6.0.6 and in 6.0.11, which the criterion did not measure (2
steel columns could not be compared, and the saved model was not measured again).
It is a [known issue](https://horizunhub.com/en/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#ifc-known-issue).

## Horizun ecosystem

With the Pro editions, one agent can take a clash from Navisworks, re-check it in
Revit and send its status back (run live with Navisworks Manage 2026 and Revit 2026,
September 2026), or bring Civil 3D terrain into Revit as a Toposolid (run live on a
small test terrain in Revit 2025).

<picture>
  <img src="docs/img/horizun-ecosystem.svg" width="900" alt="Diagram of the Horizun ecosystem. Horizun Revit MCP for Revit 2023 to 2027 is in the centre. NavisCoord Pro for Navisworks exchanges clashes and their status with Revit and receives prepared 3D views, tested live in September 2026 with an earlier Revit MCP build; it needs the Pro edition and has not been re-run on 6.0.6. Horizun Civil 3D MCP Pro sends terrain to Revit as LandXML, tested live on a small test terrain. Horizun MS Project MCP Pro sends the schedule to Revit for 4D and receives model quantities, declared. Horizun Power BI MCP Pro receives model data from Revit, declared. Below them: Horizun Suite installs and updates the Pro MCPs, Horizun Connector reads ACC and BIM 360 files read-only, and Horizun Academy teaches how to direct the agents.">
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
| [NavisCoord Pro](https://horizunhub.com/apps/naviscoord-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) (page in Spanish) | Autodesk Navisworks: clash review, root causes and reports |
| [Horizun Civil 3D MCP Pro](https://horizunhub.com/apps/horizun-civil3d-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) (page in Spanish) | Autodesk Civil 3D: surfaces, corridors, pipe networks |
| [Horizun MS Project MCP Pro](https://horizunhub.com/apps/horizun-msproject-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) (page in Spanish) | Microsoft Project schedules |
| [Horizun Power BI MCP Pro](https://horizunhub.com/apps/horizun-pbi-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) (page in Spanish) | Power BI Desktop models and reports |
| [Horizun Connector](https://horizunhub.com/en/apps/horizun-connector/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | BIM 360 and Autodesk Construction Cloud files, read-only, with your own Autodesk user |
| [Horizun Suite](https://horizunhub.com/en/apps/horizun-suite/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | One Windows app that installs, updates and checks the Pro MCPs above |
| [Horizun Academy](https://horizunhub.com/en/academy/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) | Courses on directing agents in this software ([free course in English](#learn-to-direct-it)) |

**[See Pro plans and pricing](https://horizunhub.com/en/pricing/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)** (page in Spanish) · The Pro MCPs are installed and updated with Horizun Suite.

More: [the ecosystem on Horizun Hub](https://horizunhub.com/en/ecosystem/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) ·
[Revit MCP comparison](https://horizunhub.com/en/revit-mcp-comparison/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) ·
[llms.txt of Horizun Hub](https://horizunhub.com/llms.txt) ·
[Horizun Revit MCP on Glama](https://glama.ai/mcp/servers/HorizunGroup/horizun-revit-mcp)

## FAQ

### What is the best Revit MCP server?

Horizun Revit MCP writes to the model and reads every typed write back, for Revit
2023–2027. In Horizun's own test of 101 client tasks (November 2026), Pro 6.0.1
completed 99 of 101. It has 110 free tools (Community 6.0.0) and 152 in Pro 6.0.11
(December 2026). There is no independent ranking of Revit MCP servers yet that
Horizun knows of, so compare servers on what you can check: writing, verification,
Revit years and the other applications they connect to. Horizun publishes its own
[side-by-side comparison](https://horizunhub.com/en/revit-mcp-comparison/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp),
with sources checked on 9 December 2026.

### Is there a Revit MCP that writes to the model?

Yes. Horizun Revit MCP creates and edits walls, floors, roofs, rooms, views,
sheets, schedules, tags, dimensions and parameters through typed tools. Each
typed model write runs first as a dry run by default, is applied with that dry
run's confirmation token, and is read back from the model after the commit. That
check compares the model with what was requested, not with the source file: in Pro
6.0.11 and earlier versions that import IFC, some columns and beams can be reported
as verified while out of place ([known issue](https://horizunhub.com/en/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#ifc-known-issue)). Code
run through `horizun_execute_python` is off by default, and its results are
labelled self-reported, never verified. Horizun Revit MCP documents these rules
in its [security model](docs/security-model.md).

### MCP Revit Navisworks Civil 3D Power BI: is there one set that covers them all?

Yes. Horizun makes an MCP for each of Revit, Navisworks, Civil 3D, MS Project
and Power BI; the Pro editions are installed and updated together with Horizun
Suite. Navisworks clashes were tested live with Revit 2026 (September 2026, earlier builds; the loop needs Pro), and
Civil 3D terrain into Revit was tested live on a small test terrain in Revit 2025 (October 2026, earlier builds);
the MS Project and Power BI connections are declared, not yet run live. Of the
Revit MCP servers in Horizun's comparison (checked 9 December 2026), Horizun
Revit MCP is the only one that publishes a connection to both MS Project and
Power BI, through the other Horizun MCPs.

### How do I set up a Revit AI agent?

Install Horizun Revit MCP ([three steps](#install)), open a model in Revit, and
ask your MCP client (Claude Desktop, Claude Code, Codex, ChatGPT Work, Cursor or
another) to call `horizun_health`. From then on you describe the work in plain
language, and the agent checks each typed change in the model. The
free 17-lesson course
[Horizun Revit MCP Pro: Advanced](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)
shows the whole method with Horizun Revit MCP.

## Install

Close Revit first. Setup installs for your Windows user only and does not ask
for administrator rights.

**Community, in three steps**

1. From the [latest release](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest),
   download `horizun-mcp-<version>-setup.exe` and `SHA256SUMS.txt`. Check the
   hash ([how](docs/INSTALL.md)) and run Setup.
2. Finish the connection step for your client:

   | Client | Last step |
   |---|---|
   | **Codex / Claude Code** | Setup registers the server once the client is closed. Reopen it. |
   | **Claude Desktop** | Open **Settings → Extensions** and drag in the `.mcpb` that Setup left in **Documents\Horizun-Revit-MCP** (or use **Advanced settings → Install extension**). Restart Claude Desktop. |
   | **ChatGPT Work** | Complete the Secure MCP Tunnel setup for the installed server. |
   | **Other stdio clients** | Register the installed `horizun-mcp.exe` by its full path. |

3. Start Revit, open a model and ask the agent to call `horizun_health`. It
   answers with the version, the Revit year and the active document.

**Pro** installs from Horizun Suite, included in the Pro plan of Horizun Hub,
and replaces Community. The first tool call after installing it (other than
health and the discovery tools) opens your browser once to activate the computer. See [how Pro is installed](https://horizunhub.com/en/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp).

On the first Revit start, Revit may ask whether to load the add-in. Choose
**Always Load** after checking the signature. The dialog sometimes opens on
another monitor. With a document open, the **Horizun Hub** ribbon tab has a
**Connection status** button.

Releases since v4.0.1 are signed with Authenticode by HORIZUN GROUP S.A.S.
(Certum certificate, timestamped): Setup, `horizun-mcp.exe`, `horizun-mcp.dll`
and `Horizun.Revit.dll`. Check it under **Properties → Digital Signatures**.
Third-party libraries keep their publisher's signature. See the
[code-signing policy](CODE-SIGNING-POLICY.md) and the
[client guide](docs/CLIENTS.md) for recovery steps.

### Installation video: Claude Desktop Free

[![Install Horizun Revit MCP with Claude Desktop Free](https://i.ytimg.com/vi/3kp-we7MIvk/hqdefault.jpg)](https://www.youtube.com/watch?v=3kp-we7MIvk)

[Connect Revit to Claude Desktop Free](https://www.youtube.com/watch?v=3kp-we7MIvk)
is a Spanish-language walkthrough of the steps above with the free Claude Desktop plan.

For the Pro edition, installed with the Horizun Suite app, see [Lesson 0](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-0) (3:15) of the free course *Horizun Revit MCP Pro: Advanced*.

### Optional PowerShell bootstrap

This downloads the release installer and runs Setup quietly. It launches Setup
only when the SHA-256 matches `SHA256SUMS.txt` of the same release **and** the
Authenticode signature is `Valid`, timestamped and from HORIZUN GROUP S.A.S.
The client-specific last step still applies; use `-Interactive` for the wizard.

```powershell
$s = irm https://raw.githubusercontent.com/HorizunGroup/horizun-revit-mcp/main/install-release.ps1; & ([scriptblock]::Create($s))
```

You can download and read the script first. See [installation options](docs/INSTALL.md).

## Requirements

| | |
|---|---|
| Operating system | Windows 10 or 11, 64-bit |
| Revit | 2023, 2024, 2025, 2026 or 2027, installed on the same computer. Setup installs one add-in per Revit year found. |
| AI client | Any MCP client: Claude Desktop, Claude Code, Codex, ChatGPT Work, Cursor, Cline, Windsurf and others |
| To install | Nothing else: Setup includes the server runtime. No Git, Visual Studio or .NET SDK |
| Network | Not needed to work with a model. Pro checks its licence online (see below) |

Long operations, such as a full model scan, can keep Revit busy for minutes.
If your client has a tool timeout, raise it (the [client guide](docs/CLIENTS.md)
shows how for Codex and others); otherwise the client stops waiting while
Revit is still working.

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

More detail: [security model](docs/security-model.md) ·
[privacy policy](docs/PRIVACY.md) · [report a vulnerability](SECURITY.md).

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

The first Community release since 4.0.1. The detail is in the [CHANGELOG](CHANGELOG.md).

- **Revit in Spanish:** on a Spanish-language Revit, the English names of common parameters and categories resolve, and every row that names a category carries `built_in_category`. Reference planes, self-closing dialogs, `set_curve` retries, curtain-wall doors and volumes no longer depend on the language.
- **Safer typed writes:** in `horizun_write_params_verified` and `horizun_create_elements`, a bare number in a length parameter is read as feet, and one that does not look like a building measure is refused unless confirmed (`accept_raw_feet=true`); the reply says how it was read (`number_read_as`). `horizun_execute_python` refuses after a typed write that failed midway, until the model is re-read or undone.
- **Identity guard:** typed writers that take existing-element ids accept `identity` / `unique_id` and refuse the whole call, writing nothing, when the element is not the one rehearsed. On a deletion, in a collaborative model or on an element that is not this user's, category or type alone is not enough. See [docs/IDENTITY-GUARD.md](docs/IDENTITY-GUARD.md).
- **Sheets inside the title block frame:** `horizun_sheet_layout` `auto_layout` without `margins` lays out viewports inside the drawing frame read from the title block family's lines, and leaves a corner title box free. `get_viewport_box` reports `drawing_area_check`; `repair_outside=true` moves only the viewports that fall outside, and a repair that creates an overlap is refused and rolled back.
- **Tool groups and profiles:** every tool belongs to one group; a profile (`--profile`, `HORIZUN_PROFILE` or `tool_profile`) decides what is LISTED, never what may run, and `horizun_toolsets` activates groups for the session. See [docs/TOOL-GROUPS.md](docs/TOOL-GROUPS.md).
- **Annotation, views and delivery:** tags that look for a free spot and refuse the batch when none is found, note leaders verified against their target, rehearsed polygonal view crops, `horizun_selection_context` `operation=view_contents`, `horizun_manage_worksets` `operation=loans`, export folders created on apply (`require_existing_folder` to require them) and `horizun_export` `pdf_qa`.
- **Collaborative models:** `horizun_save_document` `operation=sync_with_central` rehearses and applies with its `confirmation_token`, and is refused while a write of the session has a failed or unmeasured check.

Earlier releases (3.0, 2.1 and before) are described in the [CHANGELOG](CHANGELOG.md); for 3.0 installations, see [Migration to 3.0](docs/MIGRATION-3.0.md).

## 101 real client tasks

Horizun's own test: the same 101 tasks taken from client projects and the same criterion in every version, measured in Revit 2025 and 2026 (November 2026). Pro 6.0.1 completes 99 of 101; the free Community 6.0.0, which lacks the Pro tools for MEP routing, DWG and IFC to BIM, reinforcement, point clouds, families and coordination, completes 49. Point cloud to model: 91 % fidelity on visible faces (Pro), measured in Revit on a real industrial plant.

![How much can AI really do in Revit? Horizun MCP capability by area, Community vs Pro](docs/benchmarks/clientes/capacidad-por-area.png)

## Product at a glance

| Surface | What is available | Inspect it |
|---|---|---|
| MCP entry points | **110 tools** <!--inventory:tools-->, including **38 read-only** <!--inventory:reads--> and **72 with possible effects** <!--inventory:writes--> | [Generated inventory](docs/inventory.json) and full catalog below |
| Internal actions | **573 named suboperations and dispatch modes** <!--inventory:operations--> inside multi-operation tools | Exact selector values below |
| Revit coverage | 2023, 2024, 2025, 2026 and 2027 | Five matching add-ins and versioned live reports |
| New model content | 37 element kinds in typed batches; structural planning | [Architecture creation](docs/ARCHITECTURE-CREATION.md) |
| Drawings and deliverables | 53 view/sheet actions, 10 annotation actions, native schedules and sheet layout | [Planimetry production](docs/PLANIMETRY-PRODUCTION.md) |
| Export targets | PDF, DWG, DGN, DWFx, IFC, NWC, FBX, gbXML, COBie, RFA families, images and schedule CSV | `horizun_export` |
| Release evidence | The 101-task test (November 2026) and the Pro 6.0.6 test (December 2026) above; historical per-year reports below | [Published reports](#tested-in-revit-published-release-evidence) |
| Installation | Windows Setup with runtime included; no Git, Visual Studio or .NET SDK for end users | [Client-specific final steps](docs/CLIENTS.md) |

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
stages and approval state. [Drawing workflows](docs/PLANIMETRY-PRODUCTION.md).

### Audits, quantities and data exchange

Query the host and loaded links using category, family/type, level, parameter and
spatial filters. Scan model health, audit supplied requirements and make verified
parameter corrections.

Produce material takeoffs, compare them against an Excel budget baseline, read
or append XLSX rows without Excel/COM, push approved data to Power BI and export
verified deliverables. [Quantities](docs/QUANTITIES-AND-BUDGET.md),
[Power BI](docs/POWER-BI.md), [audit starter](docs/QUICK-START-BIM.md).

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
([Community vs Pro](#community-vs-pro)).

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
See [configuration and live-test instructions](docs/CLIENTS.md#ollama--qwen-small-local-models).
Revit/Ollama live performance has not been re-tested for this change.

## Complete tool catalog

Every named MCP tool of the Community edition is listed here, grouped by the work it performs. These groups
are a reading aid; session **tool packs** are the configurable sets implemented
in [ToolPacks.cs](src/Horizun.Revit/Core/ToolPacks.cs). Descriptions are maintained
in [the bilingual catalog](docs/readme-catalog.json); counts and membership are
checked against the server-generated [inventory](docs/inventory.json).
The [detailed tool reference](docs/TOOLS.md) documents arguments and limitations.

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
(with `structuredContent.schema_help` when the reply is structured) ([details](docs/TOOLS-EXTENDED.md#advertised-schemas-and-the-contract)).

Tool packs, compact/summary queries, selected-field projections and durable jobs
help manage context and long-running work. Calls use a bounded 16-slot FIFO
queue; queued work can be cancelled before execution. Long operations expose a
persistent job ID and readable status. [Architecture](docs/ARCHITECTURE.md).

## Tested in Revit: published release evidence

The set below is **historical** (v1.3.3). Current evidence is the 101-task test above
(Pro 6.0.1 and Community 6.0.0, November 2026) and the internal test of Pro 6.0.6 (December 2026).
Pro product page: [horizunhub.com](https://horizunhub.com/en/revit-mcp-pro/).

**v1.3.3**, published on **2026-09-15**, includes live release-gate reports for
the installed server and all five supported Revit years. The reports total
**1,230 passed probe executions**: 246 in each year, with zero failed, unverified
or not-covered probes in that suite. Each report identifies the release commit,
binary hashes and harness. [Release assets](https://github.com/HorizunGroup/horizun-revit-mcp/releases/tag/v1.3.3).

| Revit | Passed | Failed | Unverified | Not covered in this suite | Report |
|---|---:|---:|---:|---:|---|
| 2023 | 246 | 0 | 0 | 0 | [JSON](https://github.com/HorizunGroup/horizun-revit-mcp/releases/download/v1.3.3/live-2023.json) |
| 2024 | 246 | 0 | 0 | 0 | [JSON](https://github.com/HorizunGroup/horizun-revit-mcp/releases/download/v1.3.3/live-2024.json) |
| 2025 | 246 | 0 | 0 | 0 | [JSON](https://github.com/HorizunGroup/horizun-revit-mcp/releases/download/v1.3.3/live-2025.json) |
| 2026 | 246 | 0 | 0 | 0 | [JSON](https://github.com/HorizunGroup/horizun-revit-mcp/releases/download/v1.3.3/live-2026.json) |
| 2027 | 246 | 0 | 0 | 0 | [JSON](https://github.com/HorizunGroup/horizun-revit-mcp/releases/download/v1.3.3/live-2027.json) |

This is one release suite executed across five Revit versions. It is maintainer
evidence for those cases, not 1,230 different features or a comparison against
another product. The [machine-readable evidence index](docs/release-evidence.json)
records the source URLs and hashes. Ongoing GitHub CI checks core/server behavior,
Windows deployment, inventory/documentation consistency and CodeQL.

Public release history starts with
[v0.5.0 on 2026-08-02](https://github.com/HorizunGroup/horizun-revit-mcp/releases/tag/v0.5.0),
includes [v1.0.0 on 2026-08-26](https://github.com/HorizunGroup/horizun-revit-mcp/releases/tag/v1.0.0),
and contains **16 published non-prerelease releases as of 2026-09-15**.
The GitHub stars badge above shows the current community count; the public
[release history](https://github.com/HorizunGroup/horizun-revit-mcp/releases)
and [commit history](https://github.com/HorizunGroup/horizun-revit-mcp/commits/main/)
show maintenance directly.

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

## Version and compatibility

| Question | Authoritative source |
|---|---|
| Latest stable download | [GitHub latest release](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest), including its publication date and assets |
| Version of this source checkout | [Directory.Build.props](Directory.Build.props) |
| Version actually loaded | `horizun_health`: version, commit, Revit year and active document |
| MCP protocol implemented | **2025-11-25**, with earlier revisions listed in [ProtocolNegotiation.cs](src/Horizun.Server/ProtocolNegotiation.cs) |
| Published registry metadata | [Official registry entry](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.HorizunGroup%2Fhorizun-revit-mcp/versions/latest) |

MCP 2026-07-28 support is pending. A recent product release does not imply support
for that protocol revision. Registry snapshots and search extracts may lag;
check the release before choosing a version. Upgrade release installations by
running the new Setup with Revit closed.

## Scope and further reference

Typed results identify verification, partial outcomes and coverage. Unloaded
links and unsupported API/template/exporter cases are reported explicitly.
Use [TOOLS.md](docs/TOOLS.md) for operation-specific boundaries. [Benchmark methodology](docs/BENCHMARK.md)
distinguishes historical design scoring from live execution evidence.

[Build from source](docs/BUILDING.md) · [Contribute](CONTRIBUTING.md) ·
[Agent instructions](AGENTS.md) · [LLM summary](llms.txt) ·
[Security](docs/security-model.md) · [Privacy](docs/PRIVACY.md) ·
[Release policy](docs/RELEASE-POLICY.md)

Built in Colombia and maintained by Horizun Group as part of
[Horizun Hub](https://horizunhub.com/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp). The bridge is organisation-neutral;
project standards and catalogs are supplied as inputs. The optional
[standards pack](standards/README.md) provides editable examples.

**Apache-2.0:** [LICENSE](LICENSE), [NOTICE](NOTICE), [third-party notices](THIRD-PARTY-NOTICES.md).
The Revit API is not redistributed. Autodesk and Revit are trademarks of Autodesk;
this project is not affiliated with, endorsed by or sponsored by Autodesk.
