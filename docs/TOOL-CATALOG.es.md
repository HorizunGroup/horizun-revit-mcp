# Catálogo de herramientas de Horizun Revit MCP: todas las herramientas y operaciones de la Community

Horizun Revit MCP Community 6.0.0, el servidor MCP gratuito y de código abierto (Apache-2.0) para Autodesk Revit 2023–2027, le ofrece a un cliente MCP como Claude, Codex o ChatGPT Work **110 herramientas** <!--inventory:tools--> y **573 suboperaciones y modos nombrados** <!--inventory:operations-->. Esta página las lista todas, agrupadas por el trabajo que hacen. Las cifras salen del servidor compilado ([inventory.json](inventory.json)) y se comprueban en la CI. La edición Pro (6.0.14, diciembre de 2026) tiene 152 herramientas y 706 operaciones; sus herramientas adicionales no están en este repositorio.

*Última actualización: diciembre de 2026.* · [Volver al README](../README.es.md) · [English](TOOL-CATALOG.md)

## El producto en cifras

| Superficie | Qué ofrece | Dónde comprobarlo |
|---|---|---|
| Entradas MCP | **110 herramientas** <!--inventory:tools-->, incluidas **38 de solo lectura** <!--inventory:reads--> y **72 con posibles efectos** <!--inventory:writes--> | [Inventario generado](inventory.json) y catálogo completo más abajo |
| Acciones internas | **573 suboperaciones y modos de despacho nombrados** <!--inventory:operations--> dentro de herramientas compuestas | Valores exactos de los selectores más abajo |
| Cobertura Revit | 2023, 2024, 2025, 2026 y 2027 | Cinco add-ins y sus informes de pruebas versionados |
| Contenido nuevo | 37 clases de elementos en lotes tipados; planificación estructural | [Creación de arquitectura](ARCHITECTURE-CREATION.md) |
| Planos y entregables | 24 acciones de vistas/láminas, 10 acciones de anotación, tablas nativas y distribución de láminas | [Producción de planos](PLANIMETRY-PRODUCTION.md) |
| Formatos de exportación | PDF, DWG, DGN, DWFx, IFC, NWC, FBX, gbXML, COBie, familias RFA, imágenes y CSV de tablas | `horizun_export` |
| Evidencia de versiones | Informes de la validación en vivo por año de Revit (conjunto histórico: **v1.3.3**; evidencia vigente de la Pro en [horizunhub.com](https://horizunhub.com/apps/horizun-revit-mcp-pro/)) | [Informes publicados](TESTS-AND-EVIDENCE.es.md#probado-en-revit-evidencia-publicada) |
| Instalación | Setup de Windows con runtime incluido; sin Git, Visual Studio ni SDK de .NET para el usuario | [Pasos finales por cliente](CLIENTS.md) |

Los recuentos describen la superficie completa de Community. El perfil de
permisos y los paquetes elegidos determinan qué herramientas anuncia una sesión.

## Demostración: de un PDF de planos a un modelo Revit

[![Ver la demostración de Horizun: de planos PDF a un modelo Revit con IA](https://i.ytimg.com/vi/tlFs5p3EM4M/hqdefault.jpg)](https://www.youtube.com/watch?v=tlFs5p3EM4M)

**[Planos PDF → modelo Revit con IA — ver en YouTube](https://www.youtube.com/watch?v=tlFs5p3EM4M)**
es una demostración publicada en español por el canal Horizun Hub. Presenta un
flujo de PDF a Revit dirigido por un cliente de IA. La interpretación del PDF
corresponde al cliente/modelo; Horizun aporta las operaciones ejecutadas en
Revit. El flujo tipado DWG a BIM, que consulta geometría CAD y reglas
versionadas, está en la edición Pro.

## Qué puedes crear y entregar

### Modelado arquitectónico y estructural

`horizun_create_elements` admite lotes con dependencias de niveles, ejes, muros,
suelos, cielos, cubiertas, habitaciones, instancias de familia, vigas y columnas,
sistemas de vigas, cimentaciones de muro, conductos, tuberías, conduit,
bandejas, accesorios, sistemas MEP, aperturas, huecos verticales, separadores de
habitación, muros por perfil, conjuntos de desplazamiento y escaleras soportadas.

El desglose lista las 37 clases de creación y ocho opciones de accesorios MEP.
`horizun_transform_elements` permite mover, copiar, rotar, gestionar uniones de
muros, cambiar tipos/curvas y ajustar etiquetas. El planificador estructural
genera peticiones para esos mismos creadores. El trazado, las uniones, las
conexiones, los tipos de sistema y el planificador MEP están en la edición Pro.

### Planos, anotación automática y producción de láminas

Crea plantas arquitectónicas/de cielos/estructurales/de áreas, secciones,
elevaciones, llamadas, vistas de dibujo y 3D. Gestiona plantillas, fases,
recortes, rangos y cajas de referencia; crea, duplica y llena láminas; coloca
tablas y alinea ventanas gráficas. Anota textos, etiquetas, cotas lineales,
angulares, radiales, diametrales o de arco y cotas de elevación, coordenadas o
pendiente.

Planea cotas y etiquetas con criterios explícitos, consulta referencias
geométricas, crea detalles 2D, audita planimetría, corrige hallazgos y distribuye
zonas de láminas. `horizun_plan_views` y el prompt `deliverable-production`
coordinan etapas de entrega y estados de aprobación.
[Flujos de planos](PLANIMETRY-PRODUCTION.md).

### Auditoría, cantidades e intercambio de datos

Consulta anfitrión y vínculos cargados por categoría, familia/tipo, nivel,
parámetros y límites espaciales. Diagnostica salud del modelo, audita requisitos
proporcionados y corrige parámetros con verificación.

Obtén cómputos de materiales, compáralos con una base presupuestal Excel,
lee o añade filas XLSX sin Excel/COM, envía datos aprobados a Power BI y exporta
entregables verificados. [Cantidades](QUANTITIES-AND-BUDGET.md),
[Power BI](POWER-BI.md), [primera auditoría](QUICK-START-BIM.md).

### Transformaciones especializadas y terreno

Separa capas de muros o losas, divide suelos por bucles, rectangulariza geometría
de muros soportada, desagrupa conservando el origen y reagrupa por parámetro.
Transfiere elevaciones entre losas, integra suelos en sólidos topográficos y
conforma terreno con líneas de quiebre y taludes definidos. La descomposición de
muros conserva la identidad del muro del núcleo y sus elementos hospedados.
Las recetas incluidas usan Python distribuido para geometría bajo control del
host para ensayo, transacciones y sus comprobaciones declaradas; el Python
arbitrario generado por el cliente tiene un contrato de permisos/evidencia aparte.

### En la edición Pro

Las familias paramétricas nuevas con conectores MEP, DWG a BIM con seguimiento de
revisiones, el modelado MEP, la coordinación y resolución de interferencias, el
refuerzo, IFC a BIM y la entrega IFC, y las nubes de puntos están en Horizun Revit
MCP Pro ([Community frente a Pro](EDITIONS.es.md#community-frente-a-pro)).

## Catálogo completo de herramientas

Aquí aparece cada herramienta MCP de la edición Community, agrupada por el trabajo que realiza. Estos
grupos facilitan la lectura; los **paquetes de sesión** configurables están
implementados en [ToolPacks.cs](../src/Horizun.Revit/Core/ToolPacks.cs). Las
descripciones se mantienen en el [catálogo bilingüe](readme-catalog.json);
los recuentos y los nombres se comprueban contra el
[inventario generado por el servidor](inventory.json).
La [referencia detallada](TOOLS.md) documenta argumentos y límites.

<!-- BEGIN TOOL CATALOG -->
### Conexión, documentos y trabajos en segundo plano

| Herramienta | Capacidad |
|---|---|
| `get_document_info` | Consultar identidad y cantidades de elementos del documento abierto. |
| `horizun_document_session` | Inspeccionar, abrir, guardar, guardar como y cerrar documentos, o crear un proyecto en blanco desde una plantilla, mediante operaciones explícitas. |
| `horizun_file_info` | Leer cabeceras RVT/RFA, versión y datos de trabajo compartido sin abrirlos ni actualizarlos. |
| `horizun_health` | Consultar estado del puente, documento activo, versión, commit y estado de Python. |
| `horizun_job_status` | Consultar progreso y estado de recuperación mientras Revit está ocupado o después de reiniciar un proceso. |
| `horizun_open_document` | Abrir modelos comprobando actualización de versión y archivos centrales compartidos. |
| `horizun_relinquish_all` | Liberar elementos prestados y reportar los que siguen perteneciendo al usuario. |
| `horizun_repair_memory` | Reportar y recuperar el estado durable de este puente cuando un registro no se puede leer. |
| `horizun_save_document` | Guardar y comprobar fecha y tamaño del archivo resultante. |
| `horizun_selection_exchange` | Leer lo que una persona seleccionó en Revit y ofrecerle un conjunto para seleccionar. |
| `horizun_submit_job` | Enviar operaciones largas de Revit con un identificador de trabajo persistente. |
| `horizun_target` | Seleccionar la instancia de Revit cuando hay varias sesiones o versiones abiertas. |

### Consultas, auditoría y corrección de modelos

| Herramienta | Capacidad |
|---|---|
| `horizun_apply_corrections` | Ensayar y aplicar correcciones de auditoría soportadas, verificando sus resultados. |
| `horizun_selection_context` | Leer el contexto de la selección o de ids dados, fotografiarlo y compararlo, y revalidar ids tras sincronizar. |
| `horizun_audit_access` | Reportar qué puede hacer este puente en esta máquina y quién lo decidió. |
| `horizun_audit_model` | Evaluar requisitos proporcionados del modelo con hallazgos, cobertura y evidencia de controles previos. |
| `horizun_capture_view` | Exportar una vista como imagen para que el cliente pueda revisarla visualmente. |
| `horizun_verify_changes` | Revisar lo que cambió la última escritura en busca de conflictos espaciales y devolver una imagen con ellos resaltados. |
| `horizun_delete_verified` | Eliminar IDs explícitos o purgar contenido sin uso; anticipar dependencias y verificar eliminaciones. |
| `horizun_list_elements` | Listar y paginar elementos del anfitrión y vínculos cargados, identificando su modelo. |
| `horizun_model_scan` | Medir salud del modelo, advertencias, worksets, vínculos, familias, vistas y candidatos de limpieza. |
| `horizun_navigate` | Seleccionar elementos, limpiar la selección, encuadrar y abrir vistas. |
| `horizun_query_model` | Filtrar por categoría, tipo, nivel, parámetros y límites espaciales; seleccionar campos y obtener resúmenes agrupados o compactos. |
| `horizun_validate_ids` | Comprobar un modelo contra una especificación IDS y reportar cada requisito que incumple. |
| `horizun_query_classification` | Leer las tablas de keynotes y códigos de ensamble, su uso en el modelo, códigos faltantes y sin uso, y las tablas de búsqueda de familias. |
| `horizun_model_diff` | Tomar instantáneas y comparar entregas: elementos añadidos, borrados y modificados con parámetros, vista coloreada, resumen y historial de calidad. |
| `horizun_code_check` | Revisar el modelo contra conjuntos de requisitos declarativos, incluidas reglas colombianas de accesibilidad, evacuación e iluminación, con not_decidable en vez de suposiciones. |
| `horizun_undo` | Listar y deshacer el último lote verificado de Horizun, negándose si el modelo o el archivo cambiaron desde entonces. |
| `horizun_measure_geometry` | Medir volumen sólido, perfil de sección, caja envolvente, puntos extremos y normales de caras de ids o de un selector; lo ilegible se nombra, nunca es cero. |
| `horizun_query_relations` | Leer a qué están unidos los elementos, qué los corta, qué cortan, quién los aloja, qué alojan y qué hay cerca, con categoría y tipo de relación. |
| `horizun_audit_support` | Encontrar elementos en el aire, vigas sin apoyo en sus extremos, recintos sin piso debajo y un modelo corrido frente a su vínculo (solo lectura). |

### Creación de modelos, parámetros y familias

| Herramienta | Capacidad |
|---|---|
| `horizun_bind_shared_param` | Vincular parámetros compartidos a categorías y comprobar su comportamiento entre grupos. |
| `horizun_create_elements` | Crear niveles, ejes, muros, losas, cubiertas, habitaciones, instancias, estructura, redes MEP, aperturas y escaleras en lotes tipados. |
| `horizun_template_kit` | Cargar, consultar y auditar plantillas de proyecto mediante un kit reutilizable. |
| `horizun_manage_materials` | Leer, crear y asignar materiales con sus datos de apariencia e identidad. |
| `horizun_manage_classification_table` | Consultar y gestionar tablas de clasificación usadas por tipos y familias del modelo. |
| `horizun_set_keynote` | Asignar notas clave con alcance explícito sobre instancias y tipos. |
| `horizun_wall_sweep` | Crear y verificar molduras y ranuras en muros explícitos. |
| `horizun_join_geometry` | Unir, desunir y cambiar quién corta entre muros, losas, vigas, columnas y cimentaciones con una prioridad dicha; el volumen compartido se relee en cero. Encuentra y cierra esquinas L/T de muros abiertas; auto_priority une un nivel completo. |
| `horizun_room_finishes` | Crear pisos de acabado y guardaescobas por recinto: contorno desde las caras de acabado, tipo según su uso, área releída y sin traslapo con muros. |
| `horizun_wall_finish` | Emparejar muros de ARQ con los núcleos de EST de un vínculo y poner muros de acabado en sus caras sin volumen compartido. |
| `horizun_transform_elements` | Mover, copiar, rotar, fijar, cambiar tipos o curvas y ajustar etiquetas sobre elementos explícitos. |
| `horizun_write_params_verified` | Escribir parámetros por lotes y releer cada valor solicitado. |
| `horizun_manage_parameters` | Leer el mapa completo de bindings, crear y bindear parámetros compartidos, reasignarlos o quitarlos, y gestionar parámetros globales. |
| `horizun_manage_curtain` | Leer y editar muros cortina: líneas de rejilla, montantes y tipos de panel, remedidos tras cada cambio. |
| `horizun_slab_shape` | Editar la forma de losas y cubiertas: puntos, líneas de división y elevación de vértices, con restablecimiento. |
| `horizun_create_railing` | Crear barandas sobre escaleras o rampas, o desde un recorrido dibujado en un nivel. |
| `horizun_manage_phases` | Leer fases, filtros y opciones de diseño; asignar fases a elementos y crear o editar filtros de fase. |
| `horizun_manage_assemblies_parts` | Crear, dividir, excluir y disolver partes; crear ensamblajes con sus vistas y desensamblarlos. |
| `horizun_manage_styles` | Leer y ajustar estilos de objeto, subcategorías, estilos de línea, patrones de línea y de relleno. |
| `horizun_manage_units` | Leer y ajustar unidades del proyecto, información del proyecto y los puntos base y de reconocimiento (con consentimiento explícito). |

### Planos, cotas, láminas y tablas

| Herramienta | Capacidad |
|---|---|
| `horizun_manage_views` | Crear y configurar plantas, secciones, elevaciones, llamadas, vistas 3D, láminas, ventanas gráficas y ubicación de tablas. |
| `horizun_view_crop` | Ajustar y verificar recortes de vistas a partir de elementos o habitaciones. |
| `horizun_sheet_layout` | Consultar, mover y distribuir ventanas gráficas según la geometría de sus recortes. |
| `horizun_view_visibility` | Controlar la visibilidad en vistas propias y verificar el resultado. |
| `horizun_plan_views` | Planear vistas por habitación y conjuntos de entrega; seguir estados, aprobaciones e invalidaciones. |
| `horizun_planimetry_ops` | Ajustar ejes y niveles por vista, llevar viewports dentro del marco, separar etiquetas y textos superpuestos y armar una leyenda con las familias usadas. |
| `horizun_query_planimetry` | Consultar láminas, vistas, ubicaciones, anotaciones y referencias de planos con geometría y cobertura. |
| `horizun_room_boundaries` | Leer contornos nativos de habitaciones y sus referencias de modelo. |
| `horizun_audit_planimetry` | Auditar requisitos de planos y devolver hallazgos con evidencia para corregirlos. |
| `horizun_fix_planimetry` | Corregir hallazgos de vistas, láminas, rótulos, ventanas gráficas, tablas y recortes. |
| `horizun_pack_sheets` | Distribuir vistas y tablas en zonas definidas de las láminas y comprobar su ubicación. |
| `horizun_plan_annotations` | Planear etiquetas y cotas automáticas para ejes, niveles, muros cortina y aperturas con criterios explícitos. |
| `horizun_annotate` | Crear textos, etiquetas, cotas lineales/angulares/radiales/diametrales/de arco y cotas de elevación, coordenadas o pendiente. |
| `horizun_get_dimension_references` | Descubrir referencias geométricas utilizables para acotación. |
| `horizun_query_dimensions` | Consultar cotas existentes, segmentos, referencias y valores medidos. |
| `horizun_edit_dimensions` | Aplicar cambios soportados a cotas y verificar su estado resultante. |
| `horizun_query_detail_2d` | Leer geometría de detalle, estilos de línea, tipos de región y símbolos colocables de una vista. |
| `horizun_detail_2d` | Crear líneas/arcos/polilíneas de detalle, regiones rellenas/de máscara y componentes en lotes atómicos verificados. |
| `horizun_manage_revisions` | Crear y actualizar registros de revisión de planos. |
| `horizun_create_schedule` | Crear una tabla nativa con campos, ordenación y elementos vinculados opcionales. |
| `horizun_manage_schedules` | Crear, duplicar y configurar tablas, cómputos de materiales, listas de planos/vistas, revisiones y leyendas de notas clave. |
| `horizun_list_schedules` | Listar tablas y consultar campos, configuración de vínculos y dimensiones mostradas. |
| `horizun_get_schedule_data` | Leer celdas mostradas en tablas con límites explícitos de filas/columnas e información de truncamiento. |

### Estructura, despieces y estado de ACC

| Herramienta | Capacidad |
|---|---|
| `horizun_acc_upload_status` | Leer evidencia de los registros de Desktop Connector sobre asignación de archivos locales a carpetas ACC. |
| `horizun_read_schedule` | Leer hojas de despiece (PDF vectorial, entidades DWG) en filas de barras y autocomprobaciones con nombre, y proponer las cartillas de vigas como un conjunto de requisitos por marca; rechazar lo que no se lee con certeza. |
| `horizun_plan_structure` | Planear columnas en intersecciones de ejes y vigas entre cruces consecutivos. |
| `horizun_query_structure` | Consultar miembros, anfitriones, recubrimientos, barras, sistemas de refuerzo, conexiones y cantidades. |
| `horizun_structural_connections` | Leer y aplicar tipos de conexión estructural entre elementos de estructura. |

### Capas, grupos y terreno

| Herramienta | Capacidad |
|---|---|
| `horizun_split_floor_loops` | Separar un suelo por bucles de boceto conservando desfases de altura. |
| `horizun_split_multilayer_walls` | Separar capas de muros conservando la identidad del muro original del núcleo y sus elementos hospedados. |
| `horizun_framing` | Construir estructura de perfilería liviana dentro de una capa de muro y la estructura de cielo suspendido (principales, omegas, perimetral y cuelgues a la estructura) desde un spec de detalle, verificada, legible y removible. |
| `horizun_split_multilayer_slabs` | Separar capas de materiales de suelos/cielos, conservando perfiles y con reversión por losa. |
| `horizun_rectangularize_walls` | Descomponer geometría ortogonal soportada de muros en fragmentos rectangulares. |
| `horizun_ungroup_and_mark` | Desagrupar grupos del modelo registrando el grupo original de cada miembro. |
| `horizun_regroup_by_param` | Reconstruir grupos del modelo mediante un parámetro de agrupación. |
| `horizun_copy_slab_elevations` | Transferir la superficie de un suelo modificado a suelos destino explícitos. |
| `horizun_embed_floors_in_toposolid` | Integrar contornos y elevaciones de suelos en un sólido topográfico. |
| `horizun_grade_toposolid_around_floors` | Conformar terreno alrededor de suelos con desfases, líneas de quiebre y taludes definidos. |
| `horizun_manage_groups` | Gestionar grupos, hallar duplicados, anticipar anotaciones y conservar la colocación patrón. |
| `horizun_manage_worksets` | Listar, crear y renombrar worksets, mover elementos entre ellos y ajustar su visibilidad por vista. |
| `horizun_split_by_level` | Partir un muro, columna o tramo MEP vertical en cada nivel que cruza y verificar las piezas. |

### Cantidades, Excel, Power BI y entregables

| Herramienta | Capacidad |
|---|---|
| `horizun_quantities` | Medir volúmenes y cómputos de materiales con unidades, agrupación y procedencia del modelo. |
| `horizun_budget_compare` | Comparar cantidades del modelo con una base Excel; escribir salidas aprobadas a Excel/Power BI de forma opcional. |
| `horizun_catalog_lookup` | Resolver elementos de un catálogo proporcionado con estado de hoja y hash del archivo de origen. |
| `horizun_excel_read_rows` | Leer filas XLSX, tipos y valores de fórmulas en caché sin Excel ni COM. |
| `horizun_excel_write_rows` | Añadir filas XLSX (o crear un libro nuevo), guardar un respaldo en la carpeta de estado de Horizun y releer las celdas escritas sin Excel ni COM. |
| `horizun_power_bi_push` | Enviar filas a una tabla de un modelo semántico push de Power BI con protección frente a reintentos y recibos de destino. |
| `horizun_export` | Exportar PDF, DWG, IFC, NWC, FBX, imágenes y CSV de tablas verificando los archivos resultantes. |
| `horizun_link_schedule` | Importar cronogramas de MS Project, Primavera o CSV, vincular actividades a elementos, escribir fechas y colorear una vista de estado 4D. |

### Flujos componibles y automatización personalizada de la API

| Herramienta | Capacidad |
|---|---|
| `horizun_execute_plan` | Componer hasta 100 acciones tipadas con dependencias, referencias a resultados previos y reversión del grupo de transacciones. |
| `horizun_execute_python` | Ejecutar Python generado por el cliente contra la API de Revit, con preflight y evidencia del script; requiere habilitación del propietario. |
| `horizun_promote_script` | Promover un script verificado a procedimiento nombrado para que deje de ser código improvisado. |
| `horizun_request_python_access` | Mostrar en Revit una solicitud de aprobación al propietario para ejecutar Python personalizado. |
| `horizun_run_procedure` | Ejecutar un procedimiento nombrado y versionado guardado en esta máquina, con su propio consentimiento. |
| `horizun_api_help` | Describir miembros de la API de Revit y comprobar firmas de llamada reflejando la API que este Revit cargó. |

### Gestión de información ISO 19650 y entrega openBIM

| Herramienta | Capacidad |
|---|---|
| `horizun_project_context` | Validar, preguntar y redactar el contexto ISO 19650 del proyecto: designación, EIR/BEP/MIDP, estados del CDE, nomenclatura, entrega; registrar sus modelos por evidencia fuerte de identidad. |
| `horizun_exchange` | Envolver un salto entre apps en un manifiesto horizun.exchange/0 verificado, comprobarlo antes de consumirlo y conciliar un plan de correcciones de revisión. |
| `horizun_information_container` | Nombrar, sellar, verificar, inspeccionar y promover contenedores de información entre carpetas WIP, Compartido, Publicado y Archivado. |
| `horizun_cde_cloud` | Leer un CDE en la nube (Autodesk Construction Cloud o un servidor OpenCDE) por estado y cruzarlo con el MIDP; crear y actualizar incidencias de ACC. |

<!-- END TOOL CATALOG -->

## Suboperaciones y modos

Una herramienta MCP puede ejecutar muchas acciones. Crear un muro, una tubería
y una escalera son opciones de `horizun_create_elements`; crear una sección y
colocar una tabla son acciones diferentes de `horizun_manage_views`.

La tabla contiene **573 suboperaciones y modos de despacho nombrados** <!--inventory:operations-->
en herramientas compuestas. Cada opción se cuenta una vez por herramienta,
propiedad selectora y valor, incluidos selectores anidados. Las rutas repetidas
del esquema `oneOf` se cuentan una sola vez. Algunos selectores afinan otra
acción: estas cifras describen el vocabulario operativo expuesto, no
herramientas MCP adicionales de primer nivel.

<!-- BEGIN SUBOPERATIONS -->
| Herramienta | Selector | Suboperaciones y modos nombrados |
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

Otras opciones tipadas incluyen los dieciséis valores de `horizun_export.format`:
`pdf`, `pdf_qa`, `dwg`, `dgn`, `dwfx`, `ifc`, `nwc`, `fbx`, `image`, `schedule_csv`, `dwg_layers`, `ifc_setup`, `gbxml`, `rfa`, `cobie`, `mesh_json`. El inventario también
registra **1971 apariciones de valores de argumentos enumerados** <!--inventory:enumerated_variants-->
entre todas las propiedades y rutas; incluye configuraciones y rutas repetidas,
por lo que esa cifra no se utiliza como número de herramientas.
