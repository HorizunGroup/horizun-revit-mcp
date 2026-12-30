# Pruebas y evidencia de versiones de Horizun Revit MCP

Esta página reúne las pruebas propias de Horizun sobre Horizun Revit MCP: la de 101 tareas tomadas de proyectos de clientes (noviembre de 2026), la de 30 encargos calificada por un segundo agente de IA (diciembre de 2026) y los informes históricos de la v1.3.3 para Revit 2023–2027. Son pruebas de Horizun, no de terceros. Los resultados vigentes de la Pro 6.0.14, encargo por encargo, están en [horizunhub.com/revit-mcp/pruebas](https://horizunhub.com/revit-mcp/pruebas/). Los límites encontrados están en [Problemas conocidos](KNOWN-ISSUES.es.md).

*Última actualización: diciembre de 2026.* · [Volver al README](../README.es.md) · [English](TESTS-AND-EVIDENCE.md)

## Pruebas propias de Horizun

En la prueba propia de Horizun con 101 tareas tomadas de proyectos de clientes
(mismas tareas y mismo criterio en cada versión, en Revit 2025 y 2026, noviembre de 2026), la Pro
6.0.1 completó 99 y la Community 6.0.0 completó 49 ([detalle](#101-tareas-reales-de-clientes)).
La Pro vigente (6.0.11) tiene 152 herramientas y está firmada por HORIZUN GROUP S.A.S. En la
prueba interna de Horizun con 30 encargos sobre un solo modelo en Revit 2025, calificada por otro
agente de IA que solo lee (diciembre de 2026), la Pro 6.0.6 aprobó 29 de 30 (la primera pasada tuvo
3 fallos; 4 encargos se repitieron después de arreglar las herramientas y, en dos de ellos, también
el criterio; uno, el de acabados por habitación, lo aprobó al final el verificador automático, no el
calificador). La Pro 6.0.11 también aprobó 29 de 30
([encargos y resultados](https://horizunhub.com/revit-mcp/pruebas/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)).
Las dos son pruebas de Horizun, no independientes.

El encargo no aprobado es armar un modelo desde un IFC. En la corrida de la 6.0.6, el agente modeló
10 de 12 losas, un 17 % menos, y el criterio admite 10 %. El IFC marca las otras dos como cubierta y
el agente preguntó qué hacer con ellas, así que el calificador lo marcó «preguntó con razón»; con la
lectura estricta no se aprueba, y así se cuenta aquí. Una revisión posterior encontró 5 de las 16
columnas corridas entre 11 y 53 mm, en la 6.0.6 y en la 6.0.11, algo que el criterio no medía (2
columnas de acero no se pudieron comparar y no se volvió a medir el modelo guardado). Es un
[fallo conocido](https://horizunhub.com/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#fallo-ifc).

## 101 tareas reales de clientes

Prueba propia de Horizun: mismas 101 tareas tomadas de proyectos de clientes y mismo criterio en cada versión, medidas en Revit 2025 y 2026 (noviembre de 2026). La edición Pro 6.0.1 resuelve 99 de 101; la Community 6.0.0, gratuita y con menos herramientas, resuelve 49. Nube de puntos a modelo: 91 % de fidelidad en caras visibles (Pro), medido en Revit sobre una planta industrial real.

![Evolución del MCP de Horizun en 101 tareas reales de Revit](benchmarks/clientes/grafica-clientes-6.0.1.png)

## Probado en Revit: evidencia publicada

El conjunto de abajo es **histórico** (v1.3.3). La evidencia vigente es la prueba de 101 tareas de arriba
(Pro 6.0.1 y Community 6.0.0, noviembre de 2026) y la prueba interna de la Pro 6.0.6 (diciembre de 2026).
Los resultados por versión de la Pro vigente, con sus fallos, se publicarán en
[horizunhub.com](https://horizunhub.com/apps/horizun-revit-mcp-pro/).

**v1.3.3**, publicada el **2026-09-15**, incluye informes de la validación de
release sobre el servidor instalado y los cinco años de Revit soportados.
Suman **1.230 ejecuciones de pruebas aprobadas**: 246 por año, con cero pruebas
fallidas, sin verificar o sin cubrir en esa suite. Cada informe identifica
commit, hashes de binarios y harness.
[Archivos de la release](https://github.com/HorizunGroup/horizun-revit-mcp/releases/tag/v1.3.3).

| Revit | Aprobadas | Fallidas | Sin verificar | Sin cubrir en esta suite | Informe |
|---|---:|---:|---:|---:|---|
| 2023 | 246 | 0 | 0 | 0 | [JSON](https://github.com/HorizunGroup/horizun-revit-mcp/releases/download/v1.3.3/live-2023.json) |
| 2024 | 246 | 0 | 0 | 0 | [JSON](https://github.com/HorizunGroup/horizun-revit-mcp/releases/download/v1.3.3/live-2024.json) |
| 2025 | 246 | 0 | 0 | 0 | [JSON](https://github.com/HorizunGroup/horizun-revit-mcp/releases/download/v1.3.3/live-2025.json) |
| 2026 | 246 | 0 | 0 | 0 | [JSON](https://github.com/HorizunGroup/horizun-revit-mcp/releases/download/v1.3.3/live-2026.json) |
| 2027 | 246 | 0 | 0 | 0 | [JSON](https://github.com/HorizunGroup/horizun-revit-mcp/releases/download/v1.3.3/live-2027.json) |

Es una suite de release ejecutada en cinco versiones de Revit. Es evidencia del
mantenedor para esos casos; no son 1.230 funciones diferentes ni una comparación
contra otro producto. El [índice legible por máquina](release-evidence.json)
registra enlaces y hashes de origen. GitHub CI comprueba continuamente el núcleo
y servidor, instalación Windows, consistencia del inventario/documentación y CodeQL.

El historial público comienza con
[v0.5.0 del 2026-08-02](https://github.com/HorizunGroup/horizun-revit-mcp/releases/tag/v0.5.0),
incluye [v1.0.0 del 2026-08-26](https://github.com/HorizunGroup/horizun-revit-mcp/releases/tag/v1.0.0)
y contiene **16 releases públicas sin marca de prerelease al 2026-09-15**.
La insignia de estrellas de GitHub muestra el recuento actual de la comunidad;
el [historial de releases](https://github.com/HorizunGroup/horizun-revit-mcp/releases)
y el [historial de commits](https://github.com/HorizunGroup/horizun-revit-mcp/commits/main/)
permiten comprobar el mantenimiento directamente.
