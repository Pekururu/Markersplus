# Developing MarkersPlus

Use HEMTT 1.24.0 from the project root. Run `hemtt check` and `hemtt build`. Load `.hemttout/build` as a local mod alongside CBA_A3 and ACE3. Disable the Workshop copy. The PBO prefixes must remain `markersplus`, `markersplus_sync` and `markersplus_ui`.

## Text and translations

Player-facing text lives in the `stringtable.xml` of each addon. To translate, add a language element such as `<German>` next to `<English>`. Text with a separate Milsim version has a second key ending in `_ms`. Read those keys with `mplus_fnc_text` instead of `localize`, and translate both. Contact types, activities and other stored values keep their English keys in scripts and network messages; translate only their displayed names. Map label abbreviations such as `INF` stay untranslated because labels are shared as plain text.

## Marker icons

Edit the SVG masters in [artwork/icons](artwork/icons), then run `python tools/build_icons.py`. It renders all icons with Edge or Chrome and writes the `_ca.paa` textures. It needs Python with Pillow and HEMTT. To choose another browser, pass the path to its executable, for example `python tools/build_icons.py "C:\Tools\chrome-headless-shell.exe"`. Run `./tests/assets.ps1` to check icon references, SVG masters, texture names and PBO prefixes.

## PBO prefixes

Keep the short prefixes. The CBA convention (`z\markersplus\addons\...`) would avoid name clashes, but `markersplus` is already distinctive, and changing it breaks every external reference to our textures and functions by path. HEMTT's `INVALID-PBOPREFIX` warning is expected. Reconsider only for a v2.0 that breaks compatibility for another reason.

## In-game tests

Use a disposable multiplayer session. Run the SQF scripts in [tests](tests) with Execute Local. Start the map interaction and contact action tests with the map open and both panels closed. The interaction test creates temporary markers. Run the appearance test with panels closed. The label, contact and plan tests need no open map. For the rotation test, open the map and marker panel and release the mouse. Run the slider and UI control tests with the marker panel open, no selection and an empty search. Run the guide and terminology tests with the map open and all panels closed. Run the overlay test in a fresh mission with the map open, all panels closed and no overlays. It exercises vertex gestures, unit details, layer filters, locks and plan round trips. Check the RPT for empty failure lists. Verify shared edits with a second player.

GitHub Actions checks all addons and compiles the test scripts separately after the build. It does not launch Arma or sign files.

## Signed releases

1. Update the version in [project.toml](.hemtt/project.toml) and the [changelog](CHANGELOG.md). Commit, push and wait for Validate to pass on that commit.
2. On the signing machine, run `powershell -NoProfile -ExecutionPolicy Bypass -File ./tools/release.ps1`. The script expects Arma 3 Tools and the established key pair under `Documents/Arma 3 Signing Keys/MarkersPlus`. Override the paths with `-Signer` and `-KeyDirectory`. Keep the private key outside Git and back it up securely.
3. Test the signed `.hemttout/release` folder in Arma. The script checks the public key fingerprint and verifies each PBO before writing `releases/MarkersPlus-<version>.zip`. A rebuild replaces the local ZIP for that version. Use a new version for any change after publication.
4. After testing, create a GitHub Release at the tested commit with a matching `v<version>` tag, changelog notes and that exact ZIP. Upload the same tested mod folder to the existing Steam Workshop item. Keep its visibility unchanged.

Use the script for distribution. Plain `hemtt release` produces unsigned staging files and replaces the release folder. Neither command publishes anything.
