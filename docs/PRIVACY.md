# Privacy policy

Horizun Revit MCP is a local bridge between an MCP client selected by the user
and Autodesk Revit running on the same Windows machine.

## Data Horizun does not collect

The project has no Horizun-operated telemetry, analytics, advertising, crash
reporting or cloud backend. It does not automatically upload models, element
data, prompts, credentials, file paths or usage statistics to Horizun Group or
to the maintainers.

Local operational state is stored under `%USERPROFILE%\.horizun\` and
`%LOCALAPPDATA%\Horizun\`. This includes settings, discovery records, durable job
and idempotency state, installation status and logs needed to diagnose the local
bridge. The uninstall helper identifies which state is preserved and removes it
only when the user explicitly selects that option.

## User-requested network operations

Horizun transfers information to another networked system only when the user or
the person operating the MCP client specifically requests an operation that
requires it:

- The one-command release installer downloads the installer and checksum from
  the project's public GitHub release.
- `horizun_power_bi_push`, and `horizun_budget_compare` when its Power BI
  output is applied, send only the rows and destination selected by the user
  to Microsoft's Power BI API; when a service principal is configured, the
  server first signs in with Microsoft Entra ID (`login.microsoftonline.com`).
  Credentials are supplied in the local MCP server environment and are not
  accepted as tool arguments or stored by Horizun.
- `horizun_cde_cloud` reads the projects, folders and document versions the
  user asks for from Autodesk Construction Cloud or a configured OpenCDE
  server, and creates or updates only the ACC issues the user names, as the
  user's own Autodesk account. Reads use the Autodesk or OpenCDE credential
  configured on this computer. It uploads no files.
- `horizun_catalog_lookup` sends the search text and the dictionary or class
  URI the user named to the buildingSMART Data Dictionary (bSDD) API.
- `horizun_execute_python` runs code supplied by the user on the local Revit UI
  thread. Because that code may use Python networking libraries, its network
  behavior is determined by the explicit script, not by an automatic Horizun
  service.
- A user's MCP client or language-model provider may transmit prompts, tool
  arguments or returned model information according to that provider's own
  configuration and privacy policy. Horizun does not select that provider and
  does not receive a copy.

All other bridge traffic uses local standard input/output and authenticated
Windows named pipes.

## Pro edition: licence check

The Pro edition, distributed through Horizun Suite and not built from this
repository, checks its licence with Horizun Hub (`horizunhub.com`). On
activation, and then on any tool call once the last check is 24 hours old or
more, it sends the licence token, a
machine identifier derived from Windows (`MachineGuid`), the computer name and
the product name. It sends no model data, prompts or file paths. The token and
the last signed answer are stored locally with Windows DPAPI for the current
user, and Pro keeps working for up to 72 hours without a connection.

## Optional organisation-operated Application Insights receipts

An administrator can explicitly enable the optional Azure Application Insights
forwarder documented in [ENTERPRISE-DEPLOYMENT.md](ENTERPRISE-DEPLOYMENT.md).
It is disabled by default and remains under the organisation's own Azure tenant.
The forwarder sends only allowlisted operational receipt metadata: tool name,
success, dry-run state, transaction status, verified flag, duration and a
one-way receipt hash. It does not send model names, paths, element IDs, prompts,
tool arguments, usernames or credentials. The Azure connection string is stored
only in a Windows DPAPI-protected local configuration.

## Credentials and sensitive model data

Credentials remain in user-controlled environment variables or client
configuration. Users should not place secrets in tool arguments, scripts,
screenshots, models or public issue reports. Model data is processed locally and
returned only to the MCP client that invoked the operation.

## Contact

Security-sensitive reports should follow [`SECURITY.md`](../SECURITY.md).
Ordinary privacy questions may be opened as a public repository issue when they
contain no model data, credentials or personal information.
