# Install Horizun Revit MCP step by step: requirements, clients and signature check

Horizun Revit MCP installs on Windows 10 or 11 (64-bit) with a signed Setup that includes the MCP server and one add-in per installed Revit year, 2023 to 2027. No Git, Visual Studio or .NET SDK is needed, and Setup does not ask for administrator rights. This page gives the three steps, the last step for each AI client, the optional PowerShell bootstrap and the requirements. Hash verification is in [INSTALL.md](INSTALL.md) and client recovery in [CLIENTS.md](CLIENTS.md).

*Last updated: December 2026.* · [Back to the README](../README.md) · [Español](INSTALL-STEP-BY-STEP.es.md)

## Install

Close Revit first. Setup installs for your Windows user only and does not ask
for administrator rights.

**Community, in three steps**

1. From the [latest release](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest),
   download `horizun-mcp-<version>-setup.exe` and `SHA256SUMS.txt`. Check the
   hash ([how](INSTALL.md)) and run Setup.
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
[code-signing policy](../CODE-SIGNING-POLICY.md) and the
[client guide](CLIENTS.md) for recovery steps.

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

You can download and read the script first. See [installation options](INSTALL.md).

## Requirements

| | |
|---|---|
| Operating system | Windows 10 or 11, 64-bit |
| Revit | 2023, 2024, 2025, 2026 or 2027, installed on the same computer. Setup installs one add-in per Revit year found. |
| AI client | Any MCP client: Claude Desktop, Claude Code, Codex, ChatGPT Work, Cursor, Cline, Windsurf and others |
| To install | Nothing else: Setup includes the server runtime. No Git, Visual Studio or .NET SDK |
| Network | Not needed to work with a model. Pro checks its licence online (see below) |

Long operations, such as a full model scan, can keep Revit busy for minutes.
If your client has a tool timeout, raise it (the [client guide](CLIENTS.md)
shows how for Codex and others); otherwise the client stops waiting while
Revit is still working.
