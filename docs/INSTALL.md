# Download and install Horizun Revit MCP / Descargar e instalar

**Horizun Revit MCP has a public Windows installer.** Download the
`horizun-mcp-<version>-setup.exe` asset from the
[latest stable release](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest).
The installer includes the MCP server runtime and the Revit add-ins. **No Git,
Visual Studio or .NET SDK is required for installation.**

**Horizun Revit MCP tiene instalador público para Windows.** En la
[última release estable](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest),
abre **Assets** y descarga `horizun-mcp-<version>-setup.exe`. Incluye el runtime
del servidor MCP y los add-ins. **No necesitas Git, Visual Studio ni el SDK de
.NET para instalarlo.**

## Requirements / Requisitos

- Windows x64 and an installed, licensed Revit 2023–2027. Revit itself is not
  included. / Windows x64 y Revit 2023–2027 instalado y con licencia; Revit no está incluido.
- Close Revit before running Setup. / Cierra Revit antes de ejecutar Setup.
- An MCP client; see its final connection step in
  [CLIENTS.md](CLIENTS.md). / Un cliente MCP; consulta su paso final de conexión.

## Install / Instalar

1. Download the installer and `SHA256SUMS.txt` from the **same release**.
   / Descarga el instalador y `SHA256SUMS.txt` de la **misma release**.
2. Compare the installer's SHA-256 using the commands below; both hashes must match.
   / Compara el SHA-256 con los comandos siguientes; ambos hashes deben coincidir.
3. Run Setup, then complete the client-specific connection step and start Revit.
   / Ejecuta Setup, completa la conexión del cliente y abre Revit.
4. Call `horizun_health` to verify the loaded version and active document.
   / Llama a `horizun_health` para verificar la versión y el documento activo.

Since v4.0.1, Setup and Horizun's own binaries (`horizun-mcp.exe`,
`horizun-mcp.dll`, `Horizun.Revit.dll`) are signed with Authenticode by
HORIZUN GROUP S.A.S. (Certum certificate, timestamped). Check it in the file's
**Properties → Digital Signatures**. Third-party libraries keep their
publisher's signature; some are not signed by their publisher. The SHA-256
still verifies the downloaded bytes.
Desde la v4.0.1, Setup y los binarios propios van firmados con Authenticode por
HORIZUN GROUP S.A.S. (Certum, con sello de tiempo); compruébalo en
**Propiedades → Firmas digitales**. Consulta la [política de firma](../CODE-SIGNING-POLICY.md).

The optional [bootstrap](../install-release.ps1) still applies the check written
for the earlier unsigned releases (`-AllowUnsigned` is that check's
acknowledgement) and refuses a signed Setup. Until it is updated, download
Setup from the release page and verify the hash with the commands below.
El bootstrap opcional todavía aplica el chequeo de las versiones sin firma
(`-AllowUnsigned` es su confirmación) y rechaza un Setup firmado. Mientras se
actualiza, descarga Setup desde la versión y verifica el hash como se indica abajo.

## Verify the downloaded installer / Verificar la descarga

Replace `<version>` with the filename you downloaded. Compare the complete
hashes; a mismatch means do not run the file. Sustituye `<version>` por el nombre
descargado y compara los hashes completos antes de ejecutar.

```powershell
Get-FileHash -LiteralPath '.\horizun-mcp-<version>-setup.exe' -Algorithm SHA256
Select-String -Path .\SHA256SUMS.txt -Pattern 'setup.exe'
```

For Claude Desktop, Setup delivers the extension and illustrated instructions
in **Documents\Horizun-Revit-MCP**. Install the `.mcpb` inside Claude Desktop
and restart it. En Claude Desktop debes instalar el `.mcpb` dentro de la app y
reiniciarla; el archivo queda en **Documentos\Horizun-Revit-MCP**.

**Video — Claude Desktop Free:** [installation tutorial / tutorial de instalación](https://www.youtube.com/watch?v=3kp-we7MIvk)
by Horizun Hub, in Spanish, using the free Claude Desktop plan. Guía en español
con el plan gratuito; [pasos completos / complete steps](CLIENTS.md#claude-desktop).

## First Revit start / Primer arranque de Revit

Revit may show an add-in security prompt on first launch. After verifying the
package and its signature (HORIZUN GROUP S.A.S.), choose **Always Load** to
allow the add-in. Check the other monitors if Revit appears to be waiting with
no visible dialog. With a document open, the **Horizun Hub** ribbon tab and its
**Estado del puente** button show the local bridge state; verify the client
connection separately with `horizun_health`.

En el primer arranque Revit puede mostrar un aviso de seguridad del add-in.
Después de verificar el paquete y aceptar la política de firma, elige
**Always Load**. Revisa los demás monitores si Revit parece detenido. Con un
documento abierto, **Horizun Hub → Estado del puente** muestra el estado local;
comprueba también la conexión desde el cliente con `horizun_health`.

## Update / Actualizar

Close Revit, run the new release's Setup and complete the
[client connection steps](CLIENTS.md). Cierra Revit, ejecuta el nuevo Setup y
completa los pasos del cliente. Source compilation is described separately in
[BUILDING.md](BUILDING.md); it is not required to update a release installation.

### Upgrading to 6.0 Community / Actualizar a la 6.0 Community

Installing is the same. The 41 tools of the Pro edition (MEP, DWG to BIM,
reinforcement, IFC to BIM and IFC delivery, point clouds, family authoring and
coordination) are not part of Community 6.0. Some calls that passed before are now
refused (for example a bare number in a length parameter); see the
[CHANGELOG](../CHANGELOG.md). Instalar es igual. Las 41 herramientas de la edición
Pro no forman parte de la Community 6.0, y algunas llamadas que antes pasaban ahora
se rechazan (ver el CHANGELOG).

### Going back / Volver atrás

Install the older Setup over the new one; close Revit first. Settings are read
with unknown keys preserved, so nothing a newer version wrote is destroyed.
Instala el Setup anterior encima; los ajustes se conservan.

Two limits worth knowing before you do:

- **What a newer version recorded, an older one may not read.** Nothing breaks; the
  protections those records enable simply stop applying.
- **Models are not downgraded.** Elements built or re-shaped by a newer version stay
  exactly as they are. It is the checking that goes away, not the geometry.

## Common questions / Preguntas frecuentes

**Must I clone or compile the repository? / ¿Tengo que clonar o compilar?**
No. “Source code (zip)” is the developer source archive, not the Windows
installer. Choose the `.exe` under Assets. “Source code (zip)” contiene el código
fuente; para instalar, elige el `.exe`.

**Does it include every dependency? / ¿Incluye todas las dependencias?**
It includes the bridge runtime and add-ins. Revit and your MCP client remain
separate prerequisites. Incluye el runtime del puente y sus add-ins; debes tener
Revit y el cliente MCP.

**Does installation mean the client is connected? / ¿Al instalar ya está conectado?**
Some clients need a restart, extension installation or tunnel connection. Setup
reports pending steps; follow [CLIENTS.md](CLIENTS.md). Algunos clientes requieren
reinicio, instalar una extensión o conectar un túnel; Setup informa los pasos pendientes.

**What should I send if installation fails? / ¿Qué envío si falla?**
The release tag, downloaded filename, Revit year, client name and the exact error
or installation log. Include the durable status from
`%LOCALAPPDATA%\Horizun\install-status.json` when present, after checking it for
personal paths. Envía esos datos; «no funciona» no identifica en qué paso falló.
