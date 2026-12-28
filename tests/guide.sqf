// Execute Local with the map open and no panels. Checks the guide, common symbols and everyday search words.
disableSerialization;
private _d = call mplus_fnc_mapDisplay;
if (isNull _d || {!isNull (_d displayCtrl 81001)} || {!isNull (_d displayCtrl 81501)}) exitWith {["Open map, close panels"]};
private _failures = [];
[] call mplus_fnc_guide;
if (!ctrlShown (_d displayCtrl 81501)) then {_failures pushBack "Guide did not open"};
private _last = missionNamespace getVariable "mplus_lastOptions";
mplus_lastOptions = nil;
["markers"] call mplus_fnc_guide;
if (ctrlShown (_d displayCtrl 81501)) then {_failures pushBack "Guide stayed open"};
private _panel = _d displayCtrl 81001;
if (isNull _panel) exitWith {_failures + ["Marker panel did not open"]};
if (count (_d getVariable ["mplus_gridTiles",[]]) != 15) then {_failures pushBack "Common symbols"};
private _search = _panel controlsGroupCtrl 81010;
{
    _x params ["_word","_class"];
    _search ctrlSetText _word;
    [_d] call mplus_fnc_filterMarkers;
    private _found = (_d getVariable ["mplus_gridTiles",[]]) apply {_x getVariable ["mplus_type",""]};
    if !(_class in _found) then {_failures pushBack [_word,_found]};
} forEach [["medic","mplus_ccppoint"],["ammo","mplus_ammopoint"],["meet","mplus_rallypoint"],["prisoners","mplus_detaineepoint"]];
_search ctrlSetText "";
[_d] call mplus_fnc_closePanel;
mplus_lastOptions = if (isNil "_last") then {nil} else {_last};
diag_log format ["MarkersPlus guide failures: %1",_failures];
_failures
