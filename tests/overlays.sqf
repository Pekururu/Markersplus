// Execute Local in a disposable mission with the map open and no panels.
disableSerialization;
private _d = call mplus_fnc_mapDisplay;
if (isNull _d || {!isNull (_d displayCtrl 81401)}) exitWith {["Open map, close overlays"]};
private _map = _d displayCtrl 51;
private _failures = [];
private _before = keys mplus_overlays;
if (_before isNotEqualTo []) exitWith {["Run in a mission without existing overlays"]};
private _layers = +mplus_layers;
private _lastLoad = missionNamespace getVariable ["mplus_lastPlanLoad",[]];
[] call mplus_fnc_openOverlay;
private _panel = _d displayCtrl 81401;
if (isNull _panel) exitWith {["No overlay panel"]};
private _click = {
    params ["_xPos","_yPos"];
    private _event = [_map,0,_xPos,_yPos,false,false,false];
    ["down",_event] call mplus_fnc_handleMapInput;
    ["up",_event] call mplus_fnc_handleMapInput;
};
(_d displayCtrl 81403) ctrlSetText "BLUE";
(_d displayCtrl 81405) ctrlSetText "09:05";
(_d displayCtrl 81404) lbSetCurSel 1;
(_d displayCtrl 81408) lbSetCurSel 4;
for "_i" from 0 to 6 do {
    (_d displayCtrl 81402) lbSetCurSel _i;
    [_d,"reset"] call mplus_fnc_overlayAction;
    [0.20,0.35] call _click;
    if (_i < 5) then {[0.32,0.45] call _click};
    if (_i in [3,4]) then {[0.20,0.55] call _click};
    private _count = count mplus_overlays;
    [_d,"save"] call mplus_fnc_overlayAction;
    if (count mplus_overlays != _count + 1) then {_failures pushBack [_i,ctrlText (_d displayCtrl 81414)]};
};
private _created = (keys mplus_overlays) - _before;
private _capture = {(([true] call mplus_fnc_capturePlan) select 1) select {(_x select 9) find "M+1|" == 0}};
private _entries = call _capture;
if (count _entries < 7) then {_failures pushBack "Visible capture"};
(_d displayCtrl 81415) cbSetChecked false;
[_d,"layers"] call mplus_fnc_overlayAction;
if (count (call _capture) != count _entries - 5) then {_failures pushBack "Layer visibility"};
private _plan = [2,worldName,"Overlay test",_entries];
private _error = [_plan,true] call mplus_fnc_validatePlan;
if (_error != "") then {_failures pushBack _error} else {
    _error = [_plan,-2] call mplus_fnc_loadPlan;
    if (_error != "") then {_failures pushBack _error} else {
        if (count mplus_overlays != count _before + count _created + count _entries) then {_failures pushBack "Reload"};
        call mplus_fnc_undoPlan;
    };
};
{deleteMarkerLocal _x} forEach _created;
if ((keys mplus_overlays) - _before isNotEqualTo []) then {_failures pushBack "Deletion"};
mplus_lastPlanLoad = _lastLoad;
mplus_layers = _layers;
[_d] call mplus_fnc_closeOverlay;
diag_log format ["MarkersPlus overlay failures: %1",_failures];
_failures
