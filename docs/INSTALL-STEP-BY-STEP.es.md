# Instalar Horizun Revit MCP paso a paso: requisitos, clientes y firma

Horizun Revit MCP se instala en Windows 10 u 11 (64 bits) con un Setup firmado que trae el servidor MCP y un add-in por cada año de Revit instalado, de 2023 a 2027. No necesitas Git, Visual Studio ni el SDK de .NET, y el Setup no pide permisos de administrador. Esta página da los tres pasos, el último paso de cada cliente de IA, el arranque opcional con PowerShell y los requisitos. La comprobación del hash está en [INSTALL.md](INSTALL.md) y la recuperación de clientes en [CLIENTS.md](CLIENTS.md).

*Última actualización: diciembre de 2026.* · [Volver al README](../README.es.md) · [English](INSTALL-STEP-BY-STEP.md)

## Instalar

Cierra Revit antes. El Setup instala solo para tu usuario de Windows y no pide
permisos de administrador.

**Community, en tres pasos**

1. En la [última versión publicada](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest),
   descarga `horizun-mcp-<versión>-setup.exe` y `SHA256SUMS.txt`. Comprueba el
   hash ([cómo](INSTALL.md)) y ejecuta el Setup.
2. Completa el paso de conexión de tu cliente:

   | Cliente | Último paso |
   |---|---|
   | **Codex / Claude Code** | El Setup registra el servidor cuando el cliente está cerrado. Vuelve a abrirlo. |
   | **Claude Desktop** | Abre **Settings → Extensions** (Configuración → Extensiones) y arrastra el `.mcpb` que el Setup dejó en **Documentos\Horizun-Revit-MCP** (o usa **Advanced settings → Install extension**). Reinicia Claude Desktop. |
   | **ChatGPT Work** | Completa la configuración de Secure MCP Tunnel para el servidor instalado. |
   | **Otros clientes stdio** | Registra el `horizun-mcp.exe` instalado con su ruta completa. |

3. Abre Revit con un modelo y pídele al agente que llame a `horizun_health`.
   Responde con la versión, el año de Revit y el documento activo.

La **Pro** se instala desde Horizun Suite, incluida en el plan Pro de Horizun
Hub, y reemplaza a la Community. La primera llamada después de instalarla (salvo
health y las herramientas de descubrimiento) abre el navegador una vez para activar el computador. Ver [cómo se instala la Pro](https://horizunhub.com/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp).

En el primer arranque, Revit puede preguntar si carga el add-in. Elige
**Always Load** (Cargar siempre) después de revisar la firma. A veces el
diálogo se abre en otro monitor. Con un documento abierto, la pestaña
**Horizun Hub** de la cinta tiene el botón **Estado de conexión**.

Desde la v4.0.1 las releases van firmadas con Authenticode por HORIZUN GROUP
S.A.S. (certificado Certum, con sello de tiempo): el Setup, `horizun-mcp.exe`,
`horizun-mcp.dll` y `Horizun.Revit.dll`. Compruébalo en **Propiedades → Firmas
digitales**. Las bibliotecas de terceros conservan la firma de su editor. Ver
la [política de firma de código](../CODE-SIGNING-POLICY.md) y la
[guía de clientes](CLIENTS.md) para recuperar una instalación.

### Video de instalación: Claude Desktop Free

[![Instalar Horizun Revit MCP con Claude Desktop Free](https://i.ytimg.com/vi/3kp-we7MIvk/hqdefault.jpg)](https://www.youtube.com/watch?v=3kp-we7MIvk)

[Conecta Revit con Claude Desktop Free](https://www.youtube.com/watch?v=3kp-we7MIvk)
muestra los pasos anteriores con el plan gratuito de Claude Desktop.

Para la edición Pro, que se instala con la app Horizun Suite, mira la [Lección 0](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#lesson-0) (3:15) del curso gratuito *Horizun Revit MCP Pro: Advanced* (en inglés).

### Arranque opcional con PowerShell

Descarga el instalador de la release y ejecuta el Setup en silencio. Solo lo
ejecuta si el SHA-256 coincide con `SHA256SUMS.txt` de la misma release **y** la
firma Authenticode es `Valid`, con sello de tiempo y de HORIZUN GROUP S.A.S. El
último paso de cada cliente sigue igual; usa `-Interactive` para ver el asistente.

```powershell
$s = irm https://raw.githubusercontent.com/HorizunGroup/horizun-revit-mcp/main/install-release.ps1; & ([scriptblock]::Create($s))
```

Puedes descargar y leer el script antes. Ver [opciones de instalación](INSTALL.md).

## Requisitos

| | |
|---|---|
| Sistema operativo | Windows 10 u 11 de 64 bits |
| Revit | 2023, 2024, 2025, 2026 o 2027, instalado en el mismo computador. El Setup instala un add-in por cada año de Revit que encuentra. |
| Cliente de IA | Cualquier cliente MCP: Claude Desktop, Claude Code, Codex, ChatGPT Work, Cursor, Cline, Windsurf y otros |
| Para instalar | Nada más: el Setup trae el runtime del servidor. No necesitas Git, Visual Studio ni el SDK de .NET |
| Red | No hace falta para trabajar un modelo. La Pro revisa su licencia en línea (ver abajo) |

Las operaciones largas, como un escaneo completo del modelo, pueden ocupar Revit
varios minutos. Si tu cliente tiene un tiempo de espera por herramienta, súbelo
(la [guía de clientes](CLIENTS.md) muestra cómo en Codex y otros); si no, el
cliente deja de esperar mientras Revit sigue trabajando.
