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

- **Markers:** 50 symbols, a searchable icon grid, favorites and quick editing.
- **Overlays** draw control measures, build unit symbols and add time-stamped notes.
- **Contact reports:** record identification, unit type, counts, activity and notes.
- **Saved plans:** save markers, reports, lines and areas for reuse on the same terrain.

Subscribe on the Workshop and enable **CBA_A3 and ACE3** alongside the mod. The [Steam guide](https://steamcommunity.com/sharedfiles/filedetails/?id=3365010538) covers the tools and explains each symbol.

Open the map and use the pin button for markers or the crosshair for contact reports. **Ctrl+Shift+M** opens the marker panel. Reports, the contact list and saved plans are also available through **M+** in ACE self-interaction.

Change preferences under **Addon Options → MarkersPlus** and shortcuts under **Controls → Configure Addons → MarkersPlus**. Hover **Controls** in a panel for your current bindings and mouse gestures.

Under **Appearance**, choose Amber (default), Olive, Steel, Violet, Mono or Custom. Custom uses your background, accent and text colors. Background transparency starts at 0% and leaves controls and text solid. Reopen the panel to apply changes. These preferences affect only your interface. Marker colors and shared reports stay the same.

For full shared contact reports in multiplayer, install MarkersPlus on the server and clients. On a dedicated server, the report relay itself needs only `markersplus_MarkersPlus_Sync.pbo` and CBA_A3.

### Map overlays

Open **Overlays** from the map toolbar or marker panel. Choose a type, enter a designation and select a channel. Placement starts local. Click two or more points for phase lines, boundaries and axes of advance. Click three or more for objectives and areas of operations. The preview closes the outline for you. Use **Undo point** to correct a mistake. Select **Place** to finish.

Click once for a note or unit. For units, choose affiliation, role and echelon. Set present or planned status and optionally enter a time in HH:MM format. **Now** uses mission time.

Toggle **Graphics**, **Units** and **Notes** independently on your map. Saved Plans includes your own hidden overlays when saving your markers. Saving all visible markers respects the layer switches. Shared overlays require the updated mod on each viewer's client and appear on the briefing and main maps.

Found a problem or have a suggestion? [Open an issue](https://github.com/Pekururu/Markersplus/issues).

## License

Copyright 2026 Pek. [Arma Public License Share Alike](https://www.bohemia.net/en/licenses/arma-public-license-share-alike) (APL-SA).
