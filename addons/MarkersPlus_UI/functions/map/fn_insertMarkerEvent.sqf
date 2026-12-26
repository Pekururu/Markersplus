// RscDisplayInsertMarker events. Config cannot chain to the handler it replaces, so
// pass every dialog we do not route on to ACE, or to the vanilla script if ACE ever
// renames these functions.
params ["_event","_args"];
private _loading = _event == "onLoad";
if (_loading && {_args call mplus_fnc_routeMarkerDialog}) exitWith {};
if (!_loading && {(_args select 0) getVariable ["mplus_routed",false]}) exitWith {};
// Never mix ACE initialization with vanilla submission if one ACE hook disappears.
private _load = missionNamespace getVariable ["ace_markers_fnc_initInsertMarker",{}];
private _place = missionNamespace getVariable ["ace_markers_fnc_placeMarker",{}];
if ([_load,_place] findIf {!(_x isEqualType {}) || {_x isEqualTo {}}} == -1) exitWith {
    _args call ([_place,_load] select _loading)
};
[_event,_args,"RscDisplayInsertMarker","GUI"] call (uiNamespace getVariable ["BIS_fnc_initDisplay",{}]);
