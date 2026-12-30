# Códigos de error y estados de health de Horizun Revit MCP

Cada llamada fallida de Horizun Revit MCP devuelve un `error_code` estable y legible por máquina, y `horizun_health` siempre responde con uno de siete estados. Esta página lista cada código y cada estado de la edición Community, qué significa y qué debe hacer el agente de IA o la persona. Una prueba mantiene esta tabla al día con el código.

*Última actualización: diciembre de 2026.* · [Volver al README](../README.es.md) · [English](ERROR-CODES.md)

## Códigos de error y estados de health

Toda llamada fallida trae un `error_code` estable y legible por máquina (snake_case, nunca datos del proyecto) en `structuredContent` y, como última línea, en el texto. Donde aplica se agregan `exception_type` (solo el nombre del tipo, p. ej. `InvalidOperationException`) y `limite_ms` (el límite que se alcanzó); el mensaje y los diagnósticos originales no cambian. Decide por el código, no por la redacción. `error_no_clasificado` es el código genérico y debe ser raro. Los errores de protocolo JSON-RPC (petición mal formada, herramienta desconocida) conservan su código numérico JSON-RPC; la tabla cubre los fallos de llamadas a herramientas.

| `error_code` | Significado | Qué hacer |
|---|---|---|
| `revit_no_disponible` | Revit no responde: no está abierto, el puente quedó obsoleto o la tubería se cerró. | Pide a la persona que abra Revit con el complemento cargado; no reintentes en bucle. |
| `revit_sin_documento` | Revit está abierto pero no hay documento activo. | Pide que abran el modelo y vuelve a llamar a `horizun_health`. |
| `revit_ocupado` | Revit está dentro de un comando o un diálogo modal y no atiende al puente. | Pide que cierren el diálogo; reintenta una vez tras `retry_after_ms`. |
| `cancelado` | Se canceló la solicitud o la operación. | Lee la evidencia de ejecución y transacción antes de repetir una escritura; la cancelación sola no prueba rollback. |
| `sin_vista` | La operación necesita una vista activa y no hay ninguna disponible. | Activa una vista apropiada y reintenta. |
| `documento_no_activo` | El documento indicado existe pero no está activo para esta operación. | Activa el documento previsto y repite el ensayo. |
| `documento_objetivo_ambiguo` | El destino es ambiguo o falta: varias instancias de Revit, o `target_document` ausente, sin coincidencia o cambiado. | Elige con `horizun_target` y manda el `target_document` exacto; no adivines. |
| `python_error_sintaxis` | El script de `horizun_execute_python` no compila. Se rechazó antes de abrir ninguna transacción; el modelo no se tocó. | Corrige la línea que indica el mensaje y reenvía; no hay nada que deshacer. |
| `python_excepcion` | El propio script lanzó una excepción (`exception_type`: ValueError, NameError, ...). | Lee el traceback, corrige el script y revisa el modelo antes de reintentar. |
| `api_revit_excepcion` | La API de Revit lanzó una excepción (`exception_type`: InvalidOperationException, ...), en un comando tipado o en un script. | Lee el mensaje; casi siempre el elemento, la vista o el estado no permite la operación. No la repitas igual. |
| `family_document_open` | La familia de origen está abierta en Revit; la recarga se rechazó antes de escribir. | Cierra la familia, guarda los cambios si hace falta o usa una copia y vuelve a intentar. |
| `transaccion_revertida` | La transacción se revirtió y el modelo conserva su estado anterior (`causa_error_code` nombra la causa original en scripts). | Corrige la causa y vuelve a ejecutar; mira antes `changes_applied` y `transaction_status`. |
| `elemento_no_encontrado` | Una vista, elemento, tipo o nivel que la llamada nombra no existe (o ya no). | Vuelve a listar (`horizun_list_elements`, `horizun_query_model`) y usa los ids o nombres vigentes. |
| `esquema_invalido` | Los argumentos incumplen el contrato de la herramienta (faltan, tipo o rango incorrecto, argumento desconocido). | Lee `schema_help` o `horizun://contract/tools/{tool}` y reenvía argumentos válidos. |
| `confirmacion_requerida` | Se envió una escritura sin el `confirmation_token` de su ensayo. | Ejecuta la misma llamada con `dry_run=true`, revisa el plan y aplica con su token. |
| `token_invalido_o_vencido` | El token no existe, venció, ya se usó, o el plan o el modelo cambiaron tras el ensayo. | Repite el ensayo con la solicitud que de verdad quieres y usa el token nuevo una sola vez. |
| `tiempo_agotado` | La llamada superó su límite (`limite_ms`). Puede seguir corriendo dentro de Revit. | Revisa `never_started` y el consejo de reintento del detalle; no reenvíes una escritura sin su idempotency key. |
| `annotation_budget_exhausted` | Annotate se detuvo en un punto de control al agotar su presupuesto de 120 segundos en Revit. El detalle incluye `budget_ms`, `elapsed_ms` y `rows_attempted`. | Si se abrió una transacción, revisa `rollback_confirmed`. Confirma el estado del modelo antes de reintentar con un lote más pequeño. |
| `permiso_python_requerido` | `horizun_execute_python` está apagado en esta máquina; solo el dueño lo puede habilitar. | Usa herramientas tipadas, o pide al dueño que lo habilite (botón Python ON/OFF en Revit). |
| `contrato_incompatible` | Servidor y complemento se compilaron con contratos o versiones distintas; no se envió nada. | Actualiza o redespliega el complemento y reinicia Revit. |
| `herramienta_desactivada` | La herramienta está apagada por la configuración o por su conjunto. | Pide al dueño que la habilite; usa otra herramienta mientras tanto. |
| `permiso_insuficiente` | El perfil de permisos no permite esta escritura. | Pide al dueño el perfil necesario; no lo rodees. |
| `llamada_en_cuarentena` | La misma llamada ya falló de una forma que una persona marcó como no reintentable. | Cambia la llamada o consulta a quien la puso en cuarentena. |
| `adjunto_imagen_fallido` | Revit produjo la imagen pero el servidor no pudo adjuntarla. | Lee `image_path` en el resultado, o captura con un `pixel_size` menor. |
| `respuesta_demasiado_grande` | La respuesta superó el límite de bytes; el comando corrió pero su respuesta se descartó. | Pide menos (categoría más estrecha, menos ids, una vista) en vez de repetir. |
| `transporte_fallido` | La tubería hacia Revit falló por una razón que no es timeout ni Revit cerrado. | Lee `phase` y `retry` del detalle antes de decidir reenvíar. |
| `captura_sin_resultado` | `horizun_capture_view` no exportó nada utilizable (sin archivo, vacío, o mayor que `pixel_size`). | No des la vista por vista; encuadra menos elementos o cambia la vista y reintenta. |
| `precondicion_no_cumplida` | La llamada es válida pero el modelo, el plan o el destino no la permite; el comando declinó antes de actuar (no se cambió nada). | Lee el mensaje para ver la condición que falta (archivo existente con `overwrite=false`, tipo de vista incorrecto, documento de solo lectura, plan inutilizable), corrígela y reenvía. |
| `entrada_invalida` | La entrada tiene forma válida pero un valor no se puede resolver o no es válido para la operación, por ejemplo un nivel inexistente en un filtro de tabla. | Lee los errores por acción y los candidatos, corrige el valor y repite el ensayo; consulta `transaction_status` para saber si comenzó una transacción. |
| `verificacion_fallida` | La escritura corrió pero la verificación posterior no la pudo confirmar; no se declara éxito y el estado puede ser incierto. | Relee el modelo (`horizun_verify_changes`, una consulta) antes de reintentar; no repitas la escritura a ciegas. |
| `archivo_no_accesible` | Un archivo que la llamada necesita no se puede leer, interpretar o escribir (ruta, permisos, formato). | Revisa la ruta y que el archivo esté cerrado y sea válido, y reenvía. |
| `familia_version_mas_nueva` | Una familia (.rfa) está guardada en un Revit más nuevo que el que corre; Revit no la carga y la API no la baja de versión. Se revisa antes de abrir nada. | Usa una de las `alternates` que trae la respuesta (la misma familia guardada en este año o antes) o pide una copia guardada en el año de este Revit. |
| `miembro_de_grupo` | Un elemento que se pidió mover, girar o cambiar de línea es miembro de un grupo de modelo. Revit deja quieto un miembro de grupo sin dar error (MoveElement vuelve y luego el commit falla si el grupo tiene varias instancias). Se rechaza antes de escribir nada. | `horizun_manage_groups` con `operation=edit_type_members` y `scope=type` (todas las instancias, verificadas una a una, con las conexiones MEP externas), u `operation=ungroup` si solo debe cambiar esa copia. |
| `documentacion_violada` | `horizun_execute_python` con `documentation_only=true` cambió algo fuera de vistas, láminas, anotación y elementos propios de vista (un muro movido, un tipo editado) o no pudo demostrar que no lo hizo; toda la corrida se revirtió y se releyó. La respuesta nombra cada id ofensor en `documentation_only_check.offending_ids`. | Usa la herramienta tipada para ese cambio, o quita `documentation_only` si el cambio al modelo es intencional. |
| `error_interno` | Una excepción fuera de la API de Revit (un fallo del puente); `exception_type` la nombra. | Repórtala con `exception_type` y el nombre de la herramienta; no la repitas en bucle. |
| `error_no_clasificado` | Nada de lo anterior aplicó. Debe ser rara; cada caso es un hueco del catálogo. | Lee el mensaje y repórtalo para añadirle un código. |

Los códigos de error que solo levanta la edición Pro (`licencia_requerida`, `colision_tipos_destino`, `ifc_strict`, `ifc_strict_post`) se documentan con la edición Pro.

`horizun_execute_python` compila el script antes de que pueda abrirse una transacción: un error de sintaxis devuelve `python_error_sintaxis` y el modelo no se toca. Una ejecución fallida se distingue como `python_excepcion` (el script), `api_revit_excepcion` (la API de Revit) o `transaccion_revertida` (Revit descartó el trabajo).

`horizun_health` siempre responde, nunca con una excepción. Junto a sus campos de siempre informa `estado`, y `retry_after_ms` cuando lo correcto es esperar:

| `estado` | Significado | Qué hacer |
|---|---|---|
| `listo` | Revit respondió y hay documento activo. | Continúa. |
| `sin_documento` | Revit respondió; no hay documento abierto. | Pide que abran el modelo. |
| `arrancando` | Hay un proceso de Revit pero su puente aún no está arriba. | Espera `retry_after_ms` (5 s) y reintenta una vez. |
| `host_cerrado` | No hay un proceso de Revit abierto. | Pide a la persona abrir Revit con el complemento cargado. |
| `ocupado` | El puente existe pero Revit no respondió a tiempo o está en un diálogo. | Espera `retry_after_ms` (10 s), reintenta una vez y luego pregunta a la persona. |
| `puente_inaccesible` | No hay puente utilizable (por ejemplo, contrato distinto). | Espera `retry_after_ms` (15 s) una vez; si persiste, avisa a la persona con el `error_code`. |
| `varias_instancias` | Hay varios Revit con el puente y ninguno elegido; `instances` trae pid, año, build y documento activo, y `target_required` es true. | Llama `horizun_target` con el pid de la instancia que tiene el modelo y luego `horizun_health` otra vez. |
