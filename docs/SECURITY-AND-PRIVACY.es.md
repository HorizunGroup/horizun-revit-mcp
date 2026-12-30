# Seguridad y privacidad de Horizun Revit MCP: qué se queda en tu computador y qué sale

Horizun Revit MCP corre completo en tu computador con Windows: el servidor MCP y el add-in de Revit se hablan por un canal local, y Horizun no recibe modelos, pedidos, rutas de archivos ni telemetría. Esta página lista cada llamada de red que el producto puede hacer, cuándo ocurre y qué se envía, y los permisos predeterminados. El modelo de amenazas completo está en [security-model.md](security-model.md) y la política en [PRIVACY.md](PRIVACY.md).

*Última actualización: diciembre de 2026.* · [Volver al README](../README.es.md) · [English](SECURITY-AND-PRIVACY.md)

## Seguridad y privacidad

**Tu modelo se queda en tu computador.** El servidor y el add-in corren en
local. Se comunican por una canalización con nombre (named pipe) de Windows que
no es accesible desde la red, y con tu cliente MCP por entrada y salida
estándar. Horizun no tiene telemetría, analítica ni reporte de fallos, y no
recibe tus modelos, tus pedidos ni tus rutas de archivo.

**Lo que ve el proveedor de IA.** Lo que devuelve cada herramienta (datos de
elementos, nombres, cantidades, imágenes) llega a tu cliente MCP, que lo envía al
modelo de lenguaje que elegiste, con las condiciones de ese proveedor. Horizun no
elige ese proveedor y no recibe copia.

**Conexiones de red.** Solo la revisión de licencia de la Pro corre sola; lo demás ocurre únicamente cuando llamas esa herramienta o ejecutas ese script:

| Cuándo | A dónde | Qué se envía |
|---|---|---|
| Licencia de la Pro (solo Pro): al activar y luego en cualquier llamada a una herramienta cuando la última revisión tiene 24 horas o más | horizunhub.com | El token de licencia, un identificador del equipo tomado de Windows (MachineGuid), el nombre del computador y el nombre del producto. Ningún dato del modelo. La Pro sigue funcionando hasta 72 horas sin conexión. |
| `horizun_power_bi_push`, y `horizun_budget_compare` con salida a Power BI | Microsoft Power BI, y Microsoft Entra ID cuando hay un service principal configurado | Las filas y el conjunto de datos que elegiste |
| `horizun_cde_cloud` | Autodesk Construction Cloud, o el servidor OpenCDE que configuraste | Consultas de los proyectos, carpetas y versiones de documentos que pediste leer; en incidencias de ACC, las que pediste crear o actualizar. Usa la credencial de Autodesk u OpenCDE configurada en este computador. |
| `horizun_catalog_lookup` (búsqueda de clasificaciones) | buildingSMART bSDD | El texto de búsqueda y el diccionario o la clase que nombraste |
| El arranque con PowerShell | GitHub | La descarga de la release y su suma de verificación |
| `horizun_execute_python` (apagado por defecto) | Lo que llame el script que aprobaste | Lo decide ese script, no Horizun |

**Permisos.** Una instalación nueva usa el perfil `safe_write`: cambios tipados
que se ensayan, se confirman con un token y se releen después del commit. Esa
relectura compara el modelo con lo pedido, no con el archivo de origen: en la Pro
6.0.11 y en las versiones anteriores que importan IFC, algunas columnas y vigas
pueden quedar fuera de su sitio y aparecer como verificadas ([fallo conocido](https://horizunhub.com/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#fallo-ifc)).
Ejecutar Python dentro de Revit está apagado hasta que el dueño del computador lo
encienda en Revit (**Python ON/OFF**); un cliente de IA no puede encenderlo.
Sincronizar con el central necesita un perfil más alto y la aprobación del dueño.
Los cambios sobre elementos existentes pueden llevar su `unique_id`, y la
llamada completa se rechaza, sin escribir nada, si un elemento no es el que se
ensayó.

Una organización puede activar además un reenvío opcional a Application
Insights en su propio Azure; viene apagado (ver la política de privacidad).

Más detalle: [modelo de seguridad](security-model.md) ·
[política de privacidad](PRIVACY.md) · [reportar una vulnerabilidad](../SECURITY.md).
