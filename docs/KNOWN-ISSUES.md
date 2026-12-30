# Horizun Revit MCP known issues: check models imported from IFC with Pro 6.0.11 or earlier

If you imported an IFC into Autodesk Revit with Horizun Revit MCP Pro 6.0.11 or an earlier version, check the columns and beams of that model: some could end up out of place while the reply counted them as verified. Pro 6.0.13 fixed this for new imports, with limits that Pro 6.0.14 reports. Updating does not repair a model that was already imported, and importing the IFC again does not either. The Community edition has no IFC-to-BIM import and is not affected.

*Last updated: December 2026.* · [Back to the README](../README.md) · [Español](KNOWN-ISSUES.es.md)

The complete and current notice, with the release notes of each version, is on the
[Pro product page](https://horizunhub.com/en/apps/horizun-revit-mcp-pro/#ifc-known-issue).
This page is the summary for people who arrive from GitHub.

## IFC import: columns and beams out of place (Pro 6.0.11 and earlier)

**Tools involved:** `horizun_plan_from_ifc` and `horizun_apply_ifc_plan` (Pro only).

**Who is affected:** columns imported with versions 6.0.6 to 6.0.11, and beams
imported with any version up to 6.0.11. It was measured in 6.0.11; for the other
versions the scope comes from the code history.

| Element | What was measured in 6.0.11 |
|---|---|
| Columns cut by a wall | Shifted by up to 81 mm; rotated ones lost their rotation; a round one landed at the project origin |
| Columns from an eccentric family (section drawn away from its origin) | Shifted by 144 mm |
| Beams with an offset, or with a justification other than top center | Up to 300 mm too high or too low, and 100 mm to one side |

Walls, floors, uncut columns with a centered section and beams with top center
justification came out right in that test.

### How to check a model you already imported

1. Link the same IFC into the model, origin to origin.
2. In plan, compare the columns with the ones in the link. Start with those that
   touch a wall and those from eccentric families, and look for columns piled up
   at the project origin.
3. In a section, compare the height of the beams and check whether they are
   shifted to one side.
4. Check that no opening is missing. If you imported the walls first and the
   openings later, 6.0.11 planned none and said nothing was left out. In walls
   that are not parallel to the project's X or Y axis, compare the width of the
   openings too.

### How to fix what does not match

- **By hand:** move the element, rotate it or adjust its offset until it sits on
  the link. You keep tags, dimensions and joins.
- **By importing again with 6.0.14:** delete those elements and import them
  again. 6.0.14 creates them and measures them against the IFC with a 5 mm
  tolerance. You lose their tags, their dimensions and any change you made to them.

When you finish, compare with the link again and remove it.

### What 6.0.14 leaves out of the plan, and says so

- Some columns cut by another element, in an IFC exported from Revit. The reply
  counts the missing ones and gives the reason. Model them by hand over the
  linked IFC, or export the IFC again from a copy of the model with those columns
  unjoined from the walls.
- Openings in walls that are not parallel to the project's X or Y axis, some
  slanted columns and columns whose position cannot be worked out.
- Some columns whose section is not the same size as the type assigned to them.
  Assign a type of the right size and plan again.

Anything that does not match the IFC, or could not be checked, no longer counts
as verified. Doors and windows are always reported as not checked.

## IFC delivery: your own property set may be incomplete (Pro)

When you deliver an IFC with `horizun_deliver_ifc` and your own property set,
that set may be missing or only partly written in the file. Since 6.0.13 the
reply no longer says "ready" when the set named by the export setup is missing;
it gives a delivery state and says how much is missing. Before you deliver, open
the IFC and check that the set is there.
[Details and the two remaining cases](https://horizunhub.com/en/apps/horizun-revit-mcp-pro/#ifc-psets-known-issue).

## Where to report a problem

Open an [issue](https://github.com/HorizunGroup/horizun-revit-mcp/issues) for the
Community edition. Security
reports follow [SECURITY.md](../SECURITY.md).
