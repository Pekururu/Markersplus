params ["_class"];
private _cache = missionNamespace getVariable ["mplus_colorCache",createHashMap];
if (_class in _cache) exitWith {+(_cache get _class)};
// Some colours contain profile expressions instead of literal numbers.
private _rgba = getArray (configFile >> "CfgMarkerColors" >> _class >> "color") apply {
    if (_x isEqualType "") then {call compile _x} else {_x}
};
if (count _rgba != 4 || {_rgba findIf {!(_x isEqualType 0)} >= 0}) exitWith {[1,1,1,1]};
_cache set [_class,+_rgba];
missionNamespace setVariable ["mplus_colorCache",_cache];
_rgba
