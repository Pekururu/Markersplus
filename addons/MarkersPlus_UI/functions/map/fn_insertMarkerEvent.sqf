// RscDisplayInsertMarker events. Config cannot chain to the handler it replaces, so
// pass every dialog we do not route on to ACE, or to the vanilla script if ACE ever
// renames these functions.
params ["_event","_args"];
private _loading = _event == "onLoad";
if (_loading && {_args call mplus_fnc_routeMarkerDialog}) exitWith {};
if (!_loading && {(_args select 0) getVariable ["mplus_routed",false]}) exitWith {};
private _handler = missionNamespace getVariable [["ace_markers_fnc_placeMarker","ace_markers_fnc_initInsertMarker"] select _loading,{}];
if (_handler isNotEqualTo {}) exitWith {_args call _handler};
[_event,_args,"RscDisplayInsertMarker","GUI"] call (uiNamespace getVariable "BIS_fnc_initDisplay");
