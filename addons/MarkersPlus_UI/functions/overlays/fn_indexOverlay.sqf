#include "\markersplus_ui\script_component.hpp"
// Rebuild on marker events, keeping parsing, config reads and sorting out of Draw.
params ["_marker",["_deleted",false],["_batch",false]];
private _known = _marker in mplus_overlays;
private _graphic = [];
if (!_deleted && {_marker find "_USER_DEFINED #" == 0} && {markerAlpha _marker == 0} && {markerText _marker find "M+1|" == 0}) then {
    private _points = [];
    if (markerShape _marker == "POLYLINE") then {
        private _line = markerPolyline _marker;
        if (count _line <= 128 && {count _line % 2 == 0}) then {
            for "_i" from 0 to (count _line - 2) step 2 do {_points pushBack (_line select [_i,2])};
        };
    } else {
        if (markerShape _marker == "ICON") then {_points pushBack markerPos _marker};
    };
    _graphic = [markerType _marker,markerColor _marker,markerText _marker,_points] call mplus_fnc_readOverlay;
};
if (!_known && {_graphic isEqualTo []}) exitWith {};
if (_graphic isEqualTo []) then {mplus_overlays deleteAt _marker} else {mplus_overlays set [_marker,_graphic]};
if (_batch || {missionNamespace getVariable ["mplus_overlayRefresh",false]}) exitWith {};
mplus_overlayRefresh = true;
[{
    mplus_overlayRefresh = false;
    private _display = call mplus_fnc_mapDisplay;
    if (!isNull _display) then {[_display] call mplus_fnc_refreshOverlays};
}] call CBA_fnc_execNextFrame;
