# Horizun Revit MCP tests and release evidence

This page collects Horizun's own tests of Horizun Revit MCP: the 101-task test taken from client projects (November 2026), the 30-task test graded by a second AI agent (December 2026) and the historical release-gate reports of v1.3.3 for Revit 2023–2027. They are Horizun's tests, not third-party ones. Current results for Pro 6.0.14, task by task, are published at [horizunhub.com/en/revit-mcp-tests](https://horizunhub.com/en/revit-mcp-tests/). Limits found in testing are in [Known issues](KNOWN-ISSUES.md).

*Last updated: December 2026.* · [Back to the README](../README.md) · [Español](TESTS-AND-EVIDENCE.es.md)

## Horizun's own tests

**Tested on 101 tasks from client projects** (same tasks and pass criterion for
every version, Revit 2025 and 2026, November 2026): Pro 6.0.1 completed 99, and
Community 6.0.0, which lacks the Pro tools for MEP routing, DWG and IFC to BIM,
reinforcement, point clouds, families and coordination, completed 49
([details](#101-real-client-tasks)). On 30 tasks on
one model in Revit 2025, graded by a second, read-only AI agent (December 2026),
Pro 6.0.6 passed 29 of 30 (the first pass had 3 failures; 4 tasks were re-run
after fixes to the tools and, in two of them, to the pass criterion; one of
those, wall finishes by room, was finally passed by the automatic checker, not
by the grader). Pro 6.0.11 also passed 29 of 30
([tasks and results](https://horizunhub.com/en/revit-mcp-tests/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp)).
Both are Horizun's own tests, not independent ones.

The task that did not pass is building a model from an IFC. In the 6.0.6 run the
agent modeled 10 of 12 floors, 17 % fewer, and the criterion allows 10 %. The IFC
marks the other two as roofs and the agent asked what to do with them, so the
grader marked it "justified question"; read strictly, it does not pass, and that
is how it is counted here. A later check found 5 of the 16 columns 11 to 53 mm
off their place, in 6.0.6 and in 6.0.11, which the criterion did not measure (2
steel columns could not be compared, and the saved model was not measured again).
It is a [known issue](https://horizunhub.com/en/apps/horizun-revit-mcp-pro/?utm_source=github&utm_medium=readme&utm_campaign=horizun-revit-mcp#ifc-known-issue).

## 101 real client tasks

Horizun's own test: the same 101 tasks taken from client projects and the same criterion in every version, measured in Revit 2025 and 2026 (November 2026). Pro 6.0.1 completes 99 of 101; the free Community 6.0.0, which lacks the Pro tools for MEP routing, DWG and IFC to BIM, reinforcement, point clouds, families and coordination, completes 49. Point cloud to model: 91 % fidelity on visible faces (Pro), measured in Revit on a real industrial plant.

![How much can AI really do in Revit? Horizun MCP capability by area, Community vs Pro](benchmarks/clientes/capacidad-por-area.png)

## Tested in Revit: published release evidence

The set below is **historical** (v1.3.3). Current evidence is the 101-task test above
(Pro 6.0.1 and Community 6.0.0, November 2026) and the internal test of Pro 6.0.6 (December 2026).
Pro product page: [horizunhub.com](https://horizunhub.com/en/revit-mcp-pro/).

**v1.3.3**, published on **2026-09-15**, includes live release-gate reports for
the installed server and all five supported Revit years. The reports total
**1,230 passed probe executions**: 246 in each year, with zero failed, unverified
or not-covered probes in that suite. Each report identifies the release commit,
binary hashes and harness. [Release assets](https://github.com/HorizunGroup/horizun-revit-mcp/releases/tag/v1.3.3).

| Revit | Passed | Failed | Unverified | Not covered in this suite | Report |
|---|---:|---:|---:|---:|---|
| 2023 | 246 | 0 | 0 | 0 | [JSON](https://github.com/HorizunGroup/horizun-revit-mcp/releases/download/v1.3.3/live-2023.json) |
| 2024 | 246 | 0 | 0 | 0 | [JSON](https://github.com/HorizunGroup/horizun-revit-mcp/releases/download/v1.3.3/live-2024.json) |
| 2025 | 246 | 0 | 0 | 0 | [JSON](https://github.com/HorizunGroup/horizun-revit-mcp/releases/download/v1.3.3/live-2025.json) |
| 2026 | 246 | 0 | 0 | 0 | [JSON](https://github.com/HorizunGroup/horizun-revit-mcp/releases/download/v1.3.3/live-2026.json) |
| 2027 | 246 | 0 | 0 | 0 | [JSON](https://github.com/HorizunGroup/horizun-revit-mcp/releases/download/v1.3.3/live-2027.json) |

This is one release suite executed across five Revit versions. It is maintainer
evidence for those cases, not 1,230 different features or a comparison against
another product. The [machine-readable evidence index](release-evidence.json)
records the source URLs and hashes. Ongoing GitHub CI checks core/server behavior,
Windows deployment, inventory/documentation consistency and CodeQL.

Public release history starts with
[v0.5.0 on 2026-08-02](https://github.com/HorizunGroup/horizun-revit-mcp/releases/tag/v0.5.0),
includes [v1.0.0 on 2026-08-26](https://github.com/HorizunGroup/horizun-revit-mcp/releases/tag/v1.0.0),
and contains **16 published non-prerelease releases as of 2026-09-15**.
The GitHub stars badge above shows the current community count; the public
[release history](https://github.com/HorizunGroup/horizun-revit-mcp/releases)
and [commit history](https://github.com/HorizunGroup/horizun-revit-mcp/commits/main/)
show maintenance directly.
