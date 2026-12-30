# Problemas conocidos de Horizun Revit MCP: revisa los modelos importados desde IFC con la Pro 6.0.11 o anterior

Si importaste un IFC a Autodesk Revit con Horizun Revit MCP Pro 6.0.11 o una versión anterior, revisa las columnas y las vigas de ese modelo: algunas podían quedar fuera de su sitio y la respuesta las contaba como verificadas. La Pro 6.0.13 lo corrigió en las importaciones nuevas, con límites que la Pro 6.0.14 ya avisa. Actualizar no arregla un modelo ya importado, y volver a importar el IFC tampoco. La edición Community no importa IFC a BIM y no está afectada.

*Última actualización: diciembre de 2026.* · [Volver al README](../README.es.md) · [English](KNOWN-ISSUES.md)

El aviso completo y vigente, con las notas de cada versión, está en la
[página de la Pro](https://horizunhub.com/apps/horizun-revit-mcp-pro/#fallo-ifc).
Esta página es el resumen para quien llega desde GitHub.

## Importar IFC: columnas y vigas fuera de su sitio (Pro 6.0.11 y anteriores)

**Herramientas:** `horizun_plan_from_ifc` y `horizun_apply_ifc_plan` (solo Pro).

**A quién afecta:** las columnas importadas con las versiones 6.0.6 a 6.0.11 y
las vigas importadas con cualquier versión hasta la 6.0.11. Se midió en la
6.0.11; el alcance en las demás sale del historial del código.

| Pieza | Qué se midió en la 6.0.11 |
|---|---|
| Columnas cortadas por un muro | Corridas hasta 81 mm; las giradas perdieron el giro; una circular quedó en el origen del proyecto |
| Columnas de una familia excéntrica (la sección dibujada fuera de su origen) | Corridas 144 mm |
| Vigas con desfase o con una justificación distinta de la superior centrada | Hasta 300 mm más arriba o más abajo, y 100 mm hacia un lado |

En esa prueba quedaron bien los muros, la losa, las columnas sin cortar con la
sección centrada y la viga con justificación superior centrada.

### Cómo revisar un modelo que ya importaste

1. Vincula el mismo IFC en el modelo, de origen a origen.
2. En planta, compara las columnas con las del vínculo. Empieza por las que
   tocan un muro y las de familia excéntrica, y mira si hay columnas amontonadas
   en el origen del proyecto.
3. En un corte, compara la altura de las vigas y si están corridas hacia un lado.
4. Comprueba que no falte ningún vano. Si importaste primero los muros y después
   los vanos, la 6.0.11 no planeaba ninguno y decía que no faltaba nada. En los
   muros que no son paralelos a los ejes X o Y del proyecto, compara también el
   ancho de los vanos.

### Cómo corregir lo que no coincida

- **A mano:** mueve la pieza, gírala o ajusta su desfase hasta que quede sobre el
  vínculo. Conservas etiquetas, cotas y uniones.
- **Importando otra vez con la 6.0.14:** borra esas piezas e impórtalas de nuevo.
  La 6.0.14 las crea y las mide contra el IFC con una tolerancia de 5 mm. Pierdes
  sus etiquetas, sus cotas y los cambios que les hayas hecho.

Al final, compara otra vez con el vínculo y quítalo.

### Lo que la 6.0.14 deja fuera del plan, y lo dice

- Algunas columnas cortadas por otro elemento, en un IFC exportado desde Revit.
  La respuesta cuenta las que faltan y da el motivo. Modélalas a mano sobre el
  IFC vinculado, o exporta el IFC otra vez desde una copia del modelo con esas
  columnas sin unir a los muros.
- Los vanos en muros que no son paralelos a los ejes X o Y del proyecto, algunas
  columnas inclinadas y las que no dejan saber dónde están.
- Algunas columnas cuya sección no mide lo mismo que la del tipo asignado.
  Asígnales un tipo de su medida y vuelve a planear.

Lo que no coincide con el IFC, o no se pudo comprobar, ya no cuenta como
verificado. Las puertas y las ventanas quedan siempre como «no comprobadas».

## Entregar IFC: tu propio conjunto de propiedades puede salir incompleto (Pro)

Cuando entregas un IFC con `horizun_deliver_ifc` y un conjunto de propiedades
propio, ese conjunto puede faltar o salir a medias en el archivo. Desde la
6.0.13 la respuesta ya no dice «listo» si falta el conjunto que pide la
configuración de exportación; da un estado de entrega y dice cuánto falta. Antes
de entregar, abre el IFC y comprueba que el conjunto está.
[Detalle y los dos casos que quedan](https://horizunhub.com/apps/horizun-revit-mcp-pro/#fallo-psets).

## Dónde reportar un problema

Abre un [issue](https://github.com/HorizunGroup/horizun-revit-mcp/issues) para la
edición Community. Los
reportes de seguridad siguen [SECURITY.md](../SECURITY.md).
