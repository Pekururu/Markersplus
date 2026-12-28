<p align="center">
  <img src=".github/assets/markersplus-logo.png" alt="MarkersPlus logo" width="240">
</p>

<h1 align="center">MarkersPlus</h1>

<p align="center">Tactical map symbols, contact reports and saved plans for Arma 3.</p>

<p align="center">
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3364990415"><strong>Steam Workshop</strong></a>
  &nbsp;·&nbsp;
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3365010538"><strong>User guide</strong></a>
  &nbsp;·&nbsp;
  <a href="https://github.com/Pekururu/Markersplus/issues">Issues and suggestions</a>
</p>

<p align="center">
  <img src=".github/assets/ai-assisted-badge.svg" alt="AI-assisted" title="AI-assisted dev. Cope accordingly." height="20">
</p>

- **Markers:** 50 symbols, a searchable icon grid, favorites and quick editing.
- **Draw on the map:** add lines, areas, unit symbols and notes in four guided steps.
- **Sightings:** report what you saw, where and what it was doing.
- **Saved plans:** save markers, reports, lines and areas for reuse on the same terrain.

Subscribe on the Workshop and enable **CBA_A3 and ACE3** alongside the mod. The [Steam guide](https://steamcommunity.com/sharedfiles/filedetails/?id=3365010538) covers the tools and explains each symbol.

**New here?** Open the map and press **?** on the right edge. Choose what you want to do and it opens the right tool. This guide also appears by itself the first time you open the map.

| I want to... | Use |
| --- | --- |
| Show where to meet, get ammo or find a medic | **Mark a place** (pin button) |
| Tell others about an enemy I saw | **Report a sighting** (crosshair button) |
| Show people where to go | **Draw on the map** (map button) |
| Keep my map for next time | **Plans** |

Markers open on a small set of common symbols. Point at one to see what it means, or search with everyday words such as "medic", "ammo" or "meet". Choose **All markers** for all 50. **Ctrl+Shift+M** opens the marker panel. Reports, the sightings list and saved plans are also available through **M+** in ACE self-interaction.

Check **Who can see it?** before placing: **Only me** stays private, **My group** and **My side** share it.

Change preferences under **Addon Options → MarkersPlus** and shortcuts under **Controls → Configure Addons → MarkersPlus**. Hover **Controls** in a panel for your current bindings and mouse gestures.

Under **Interface**, set **Wording** to **Beginner friendly** (default) or **Milsim**. Milsim brings back terms such as Affiliation, Echelon, Phase line and Contact report. It affects only your interface, so players using different wording can share the same map. Reopen the panel to apply it.

Under **Appearance**, choose Amber (default), Olive, Steel, Violet, Mono or Custom. Custom uses your background, accent and text colors. Background transparency starts at 0% and leaves controls and text solid. Reopen the panel to apply changes. These preferences affect only your interface. Marker colors and shared reports stay the same.

For full shared contact reports in multiplayer, install MarkersPlus on the server and clients. On a dedicated server, the report relay itself needs only `markersplus_MarkersPlus_Sync.pbo` and CBA_A3.

### Draw on the map

Open **Draw** from the map toolbar or marker panel and follow the four steps:

1. **Pick what to add.** Line, Boundary, Arrow, Objective, Area, Unit or Note. Hover a button for its military name and use.
2. **Describe it.** Only the fields that type needs are shown. Names are optional, except for the text of a note.
3. **Choose who can see it.** It starts as local, so only you see it until you pick a shared channel.
4. **Click the map, then press Place.** The text above the buttons tells you what to do next. **Undo** corrects a mistake.

Everything you can see is listed under **Already on the map**. Select an entry to go to it, edit, duplicate or delete it. While editing, drag a point to move it, Shift+click to add one, Ctrl+click to remove one and Shift+drag to move the whole drawing. **Apply** saves the changes and **Cancel** discards them.

#### More options

You can ignore these until you need them.

- **This drawing:** mark it as planned, add a time (HH:MM or a date-time group such as `041430ZJUL35`) and choose its layer. Units add a parent unit, headquarters or task force indicator, strength and direction of movement, clockwise from north. Lines and areas add line width and area fill. Custom widths require Arma 3 2.18 or newer.
- **My map view:** show or hide drawings, units and notes. Change name labels and symbol size, switch to black and white or snap points to existing drawings. **Show summary** counts what is on the map. Only your own map changes.
- **Layers:** hide, fade or lock a layer, or add your own. This lasts for the mission and affects only you. Locks prevent your own edits and placements.

In Saved Plans, choose a layer as the save scope to capture your drawings on it, including hidden ones. Load the plan on a shared channel to place a copy for other players. Everyone viewing new drawings needs the updated mod.

Found a problem or have a suggestion? [Open an issue](https://github.com/Pekururu/Markersplus/issues).

## License

Copyright 2026 Pek. [Arma Public License Share Alike](https://www.bohemia.net/en/licenses/arma-public-license-share-alike) (APL-SA).
