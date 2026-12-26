// Build every shade from the background, accent and text colors of the selected palette.
private _colors = if (mplus_palette < count mplus_presets) then {
    (mplus_presets select mplus_palette) select [1, 3]
} else {
    [mplus_colorBackground, mplus_colorAccent, mplus_colorText]
};
_colors params ["_main", "_accent", "_text"];
private _mix = {
    params ["_from", "_to", "_part"];
    _from vectorAdd ((_to vectorDiff _from) vectorMultiply _part)
};
// Order matches the indices in palette.hpp.
private _palette = [
    _main,
    [_main, _text, 0.06] call _mix,
    [_main, _text, 0.125] call _mix,
    [_main, _text, 0.23] call _mix,
    _accent,
    _text,
    [_main, _text, 0.74] call _mix,
    [_accent, [1, 1, 1], 0.56] call _mix,
    [_main, _accent, 0.25] call _mix // Keep favorite icons legible on selected tiles.
];

// Cache structured text colors outside report refreshes.
_palette pushBack (((_palette select 6) + [1]) call BIS_fnc_colorRGBAtoHTML);
_palette pushBack ((_text + [1]) call BIS_fnc_colorRGBAtoHTML);
_palette
