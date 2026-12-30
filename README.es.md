# Horizun Revit MCP: el servidor MCP para que un agente de IA trabaje dentro de Autodesk Revit

**Horizun Revit MCP** es un servidor del Model Context Protocol (MCP) para
**Autodesk Revit 2023–2027**. Conecta Claude, ChatGPT Work, Codex o cualquier
cliente MCP con Revit en Windows, para que un agente de IA consulte, modele,
documente y audite el modelo abierto. De Horizun Group (Miami, USA), para
arquitectos, ingenieros y equipos BIM. La edición Community es gratuita y de
código abierto (Apache-2.0); la Pro agrega MEP, DWG, IFC y coordinación.

<a href="https://horizunhub.com/academia/revit-con-agentes/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp-thumbnail"><img src="docs/course-thumbnail.jpg" width="820" alt="Autodesk Revit con el modelo de la Casa Horizun abierto y Claude informando la revisión de sus 19 láminas con Horizun Revit MCP"></a>

**[Descargar la Community](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest)** ·
**[Curso: Opera agentes en Revit](https://horizunhub.com/academia/revit-con-agentes/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)** ·
**[Ver la Pro](https://horizunhub.com/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)** ·
[Video de demostración](https://www.youtube.com/watch?v=tlFs5p3EM4M) ·
[English](README.md)

[![release](https://img.shields.io/github/v/release/HorizunGroup/horizun-revit-mcp?label=release&color=0696D7)](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest) [![Revit 2023–2027](https://img.shields.io/badge/Revit-2023%E2%80%932027-0696D7)](#compatibilidad-versiones-de-revit-y-clientes-de-ia) [![licencia Apache-2.0](https://img.shields.io/badge/licencia-Apache--2.0-blue)](LICENSE) [![MCP registry](https://img.shields.io/badge/MCP%20registry-io.github.HorizunGroup%2Fhorizun--revit--mcp-6E56CF)](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.HorizunGroup%2Fhorizun-revit-mcp/versions/latest) [![GitHub stars](https://img.shields.io/github/stars/HorizunGroup/horizun-revit-mcp?label=GitHub%20stars)](https://github.com/HorizunGroup/horizun-revit-mcp/stargazers)

Pides el trabajo con tus palabras. El agente ensaya cada cambio, lo aplica
cuando lo confirmas y lo vuelve a leer del modelo antes de darlo por hecho.

## Qué le puedes pedir a un agente de IA en Revit

- «Lista las puertas del Nivel 2 sin Marca y numéralas por habitación».
- «Pon piso de acabado y guardaescobas en todas las habitaciones del Nivel 1».
- «Crea una lámina por cada planta, ubica la planta, etiqueta las puertas y numera las láminas desde A-101».
- «Audita el modelo antes de entregar: vistas sin nombre, marcas duplicadas, habitaciones sin área, advertencias».
- «Compara las cantidades de concreto con este presupuesto y lista lo que difiere más del 5 %».
- Pro: «Modela los ductos de suministro desde este DWG y conéctalos a la manejadora».

## Instalar el MCP para Revit en tres pasos

1. **Descarga** `horizun-mcp-<version>-setup.exe` de la
   [última versión](https://github.com/HorizunGroup/horizun-revit-mcp/releases/latest)
   y ejecútalo con Revit cerrado. No necesitas Git, Visual Studio ni el SDK de
   .NET, ni permisos de administrador.
2. **Conecta tu cliente de IA** (tabla de abajo).
3. **Abre un modelo en Revit** y pídele al agente que llame `horizun_health`.
   Responde con la versión, el año de Revit y el documento activo.

| Cliente de IA | Cómo se conecta |
|---|---|
| Claude Code, Codex | El Setup registra el servidor. Vuelve a abrir el cliente. |
| Claude Desktop | En **Configuración → Extensiones**, agrega el `.mcpb` que el Setup deja en `Documentos\Horizun-Revit-MCP`. |
| ChatGPT Work | Por el Secure MCP Tunnel de OpenAI hacia el servidor instalado. |
| Cursor, Cline, Windsurf y otros clientes MCP | Registra el `horizun-mcp.exe` instalado con su ruta completa. |

<details><summary>Instalar desde PowerShell en una línea</summary>

Solo ejecuta el Setup si el SHA-256 y la firma Authenticode de la versión coinciden.

```powershell
$s = irm https://raw.githubusercontent.com/HorizunGroup/horizun-revit-mcp/main/install-release.ps1; & ([scriptblock]::Create($s))
```

</details>

Cada paso en detalle: [guía de instalación](docs/INSTALL-STEP-BY-STEP.es.md) · [guía de clientes](docs/CLIENTS.md) · [video](https://www.youtube.com/watch?v=3kp-we7MIvk).
La Pro se instala con [Horizun Suite](https://horizunhub.com/apps/horizun-suite/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp).

## Compatibilidad: versiones de Revit y clientes de IA

A diciembre de 2026:

| | |
|---|---|
| Autodesk Revit | 2023, 2024, 2025, 2026 y 2027 |
| Sistema operativo | Windows 10 u 11, 64 bits |
| Clientes de IA | Claude Desktop, Claude Code, Codex, ChatGPT Work, Cursor, Cline, Windsurf y cualquier cliente MCP por stdio |
| Protocolo MCP | 2025-11-25 |
| Versiones vigentes | Community 6.0.0 · Pro 6.0.14 |

## Ediciones Community y Pro

La Community tiene **110 herramientas** <!--inventory:tools--> y **573 operaciones** <!--inventory:operations-->; la Pro, 152 herramientas y 706 operaciones (diciembre de 2026).

| | Community | Pro |
|---|---|---|
| Precio | Gratis, código abierto (Apache-2.0) | [Plan anual](https://horizunhub.com/precios/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) |
| Arquitectura y estructura: muros, losas, cubiertas, escaleras, vigas, columnas, terreno | Sí | Sí |
| Vistas, láminas, tablas, etiquetas y cotas | Sí | Sí |
| Auditorías, cantidades, comparación con presupuesto, Excel y Power BI | Sí | Sí |
| Exportar a PDF, DWG, IFC, NWC e imágenes | Sí | Sí |
| Redes MEP: trazado y conexiones | — | Sí |
| De DWG a BIM y de IFC a BIM | — | Sí |
| Refuerzo, nubes de puntos y creación de familias | — | Sí |
| Coordinación: vínculos, interferencias y el ciclo con Navisworks | — | Sí |
| Se instala con | El Setup de este repositorio | Horizun Suite |

La Community 6.0.0 sigue disponible; lo nuevo sale en la Pro. Área por área: [ediciones y versiones](docs/EDITIONS.es.md).

## Un agente entre Revit, Navisworks, Civil 3D, MS Project y Power BI

<img src="docs/img/horizun-ecosystem-overview.es.svg" width="980" alt="Horizun Revit MCP en el centro, conectado con NavisCoord Pro para Navisworks (choques y su estado), Horizun Civil 3D MCP Pro (terreno en LandXML), Horizun MS Project MCP Pro (cronograma y cantidades) y Horizun Power BI MCP Pro (datos del modelo)">

Horizun hace un servidor MCP para cada programa. Se pasan el trabajo con archivos
que el agente lleva de uno al siguiente: choques entre Navisworks y Revit, terreno
de Civil 3D como Toposolid, cronograma de MS Project para el 4D y datos del modelo
hacia Power BI.

[NavisCoord Pro](https://horizunhub.com/apps/naviscoord-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) ·
[Civil 3D MCP Pro](https://horizunhub.com/apps/horizun-civil3d-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) ·
[MS Project MCP Pro](https://horizunhub.com/apps/horizun-msproject-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) ·
[Power BI MCP Pro](https://horizunhub.com/apps/horizun-pbi-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) ·
[Horizun Connector](https://horizunhub.com/apps/horizun-connector/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp) para ACC y BIM 360 ·
[cada conexión y sus herramientas](docs/ECOSYSTEM.es.md)

## Seguridad y privacidad

- **Tu modelo se queda en tu computador.** El servidor y el add-in corren en local; Horizun no recibe modelos, pedidos ni telemetría.
- **Tú apruebas los cambios.** Las escrituras tipadas se ensayan primero y se aplican con un token de confirmación. Ejecutar Python dentro de Revit viene apagado hasta que el dueño del equipo lo enciende.
- **Versiones firmadas.** El Setup y los binarios van firmados con Authenticode por HORIZUN GROUP S.A.S. ([política de firma](CODE-SIGNING-POLICY.md)).

Detalle: [resumen de seguridad y privacidad](docs/SECURITY-AND-PRIVACY.es.md) · [modelo de seguridad](docs/security-model.md) · [política de privacidad](docs/PRIVACY.md).

## Cursos: aprende a dirigir un agente de IA en Revit

[Opera agentes en Revit](https://horizunhub.com/academia/revit-con-agentes/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)
es el curso en español de la Academia de Horizun, con certificado verificable.
En inglés y gratis está
[Horizun Revit MCP Pro: Advanced](https://horizunhub.com/en/academy/revit-mcp-pro-advanced/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp):
17 lecciones cortas, una hora en total, sin cuenta. [Todos los cursos](docs/COURSES.es.md).

## Preguntas frecuentes

### ¿Qué es un MCP para Revit?

Un MCP para Revit es un programa que conecta un asistente de IA con Autodesk
Revit por el Model Context Protocol (MCP), el estándar abierto con el que los
clientes de IA usan herramientas externas. Con uno instalado, Claude o ChatGPT
leen el modelo abierto y trabajan sobre él, en vez de solo responder preguntas.
Horizun Revit MCP es uno, para Revit 2023–2027.

### ¿Cómo conectar Claude con Revit?

Instala Horizun Revit MCP en el computador con Windows donde corre Revit. Claude
Code queda registrado por el Setup. En Claude Desktop agregas la extensión `.mcpb`
que el Setup deja en Documentos, también con el plan gratuito de Claude. Después
abres un modelo y le pides a Claude que llame `horizun_health`.

### ¿Se puede usar ChatGPT o Codex con Revit?

Sí. Codex queda registrado por el Setup, igual que Claude Code. ChatGPT Work se
conecta por el Secure MCP Tunnel de OpenAI hacia el servidor instalado en tu
computador. Cursor, Cline, Windsurf y otros clientes MCP registran el
`horizun-mcp.exe` con su ruta completa. Todos usan las mismas herramientas.

### ¿Hay un MCP de Revit gratis?

Sí. Horizun Revit MCP Community 6.0.0 es gratuito y de código abierto, con
licencia Apache-2.0 y 110 herramientas para arquitectura, estructura, planos,
láminas, auditorías, cantidades, Excel, Power BI y exportación. Se descarga de
este repositorio, sin límite de tiempo y sin cuenta. La edición
Pro, de pago, tiene 152 herramientas (diciembre de 2026).

### ¿La IA puede modelar y modificar el modelo de Revit, o solo consultarlo?

Puede modificarlo. Horizun Revit MCP crea y edita muros, losas, cubiertas,
habitaciones, vistas, láminas, tablas, etiquetas, cotas y parámetros con
herramientas tipadas. Cada escritura tipada corre primero como ensayo, se aplica
con un token de confirmación y se vuelve a leer del modelo después de guardarla.
Horizun publica una [comparativa de MCP para Revit](https://horizunhub.com/revit-mcp/comparativa/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)
con sus fuentes.

### ¿Con qué versiones de Revit funciona?

Horizun Revit MCP funciona con Autodesk Revit 2023, 2024, 2025, 2026 y 2027 en
Windows 10 u 11 de 64 bits, a diciembre de 2026. El Setup instala un add-in por
cada año de Revit que encuentra, compilado contra la API de ese año. Revit LT no
sirve, porque no carga add-ins.

### ¿Funciona con Navisworks, Civil 3D, MS Project y Power BI?

Sí, con los otros servidores MCP de Horizun: NavisCoord Pro para Navisworks,
Horizun Civil 3D MCP Pro, Horizun MS Project MCP Pro y Horizun Power BI MCP Pro.
Se pasan choques, terreno, cronogramas y datos del modelo con Revit por archivos
que el agente lleva de un programa a otro. Se instalan con Horizun Suite. [Cada conexión](docs/ECOSYSTEM.es.md).

### ¿Mi modelo de Revit se sube a la nube?

Horizun no lo recibe: el servidor y el add-in corren en tu computador y se hablan
por un canal local de Windows, sin telemetría. Lo que devuelve una herramienta va al cliente de IA que elegiste, que lo envía a
su modelo de lenguaje con las condiciones de ese proveedor. La Pro solo comprueba
su licencia en línea, sin datos del modelo.

### ¿Quién hace Horizun Revit MCP?

Horizun Group, firma de ingeniería digital para construcción con sede en Miami,
USA, desde 2018. También hace los servidores MCP de Navisworks, Civil 3D,
Microsoft Project y Power BI, Horizun Suite y la Academia, todo en [horizunhub.com](https://horizunhub.com/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp).

## Documentación

| Tema | Documento |
|---|---|
| Todas las herramientas y operaciones | [Catálogo de herramientas](docs/TOOL-CATALOG.es.md) |
| Instalar y conectar clientes | [Guía de instalación](docs/INSTALL-STEP-BY-STEP.es.md) · [clientes](docs/CLIENTS.md) |
| Ediciones y versiones | [Community y Pro, área por área](docs/EDITIONS.es.md) · [cambios por versión](CHANGELOG.md) |
| **Si importaste un IFC con la Pro 6.0.11 o anterior** | [Problemas conocidos: revisa columnas y vigas](docs/KNOWN-ISSUES.es.md) |
| Permisos y descubrimiento de herramientas | [Perfiles de permisos](docs/PERMISSIONS-AND-DISCOVERY.es.md) · [grupos de herramientas](docs/TOOL-GROUPS.md) |
| Códigos de error | [Códigos de error y estados de health](docs/ERROR-CODES.es.md) |
| Modelos locales pequeños | [Ollama y qwen3:8b](docs/LOCAL-MODELS.es.md) |
| Pruebas y evidencia de versiones | [Pruebas y evidencia](docs/TESTS-AND-EVIDENCE.es.md) |
| Ecosistema | [Conexiones con Navisworks, Civil 3D, MS Project y Power BI](docs/ECOSYSTEM.es.md) |
| Para agentes de IA y para quien contribuye | [AGENTS.md](AGENTS.md) · [llms.txt](llms.txt) · [compilar desde fuente](docs/BUILDING.md) · [contribuir](CONTRIBUTING.md) |

## Licencia y marcas

**Apache-2.0:** [LICENSE](LICENSE), [NOTICE](NOTICE), [avisos de terceros](THIRD-PARTY-NOTICES.md).
La API de Revit no se redistribuye. Autodesk y Revit son marcas de Autodesk;
este proyecto no está afiliado, avalado ni patrocinado por Autodesk.
