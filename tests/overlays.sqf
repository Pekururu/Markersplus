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
// Each type shows only its own fields: side, size, color, width, fill.
{
    (_d displayCtrl 81402) lbSetCurSel _forEachIndex;
    private _shown = [81406,81408,81409,81434,81435] apply {ctrlShown (_d displayCtrl _x)};
    if (_shown isNotEqualTo _x) then {_failures pushBack ["Fields",_forEachIndex,_shown]};
} forEach [[false,false,true,true,false],[false,true,true,true,false],[false,false,true,true,false],[false,false,true,true,true],
    [false,false,true,true,true],[true,true,false,false,false],[false,false,true,false,false]];
// Opening More options must not bring back fields the note type hides.
[_d,"toggle"] call mplus_fnc_overlayOptions;
if ([81430,81462,81434,81466,81435,81467,81431,81463] findIf {ctrlShown (_d displayCtrl _x)} >= 0) then {_failures pushBack "More options fields"};
[_d,"toggle"] call mplus_fnc_overlayOptions;
// Unnamed notes are refused. Other unnamed graphics get a number.
[0.20,0.35] call _click;
[_d,"save"] call mplus_fnc_overlayAction;
if (count mplus_overlays != 0) then {_failures pushBack "Empty note"};
[_d,"type",0] call mplus_fnc_overlayAction;
[_d,"reset"] call mplus_fnc_overlayAction;
[0.20,0.35] call _click;
[0.32,0.45] call _click;
[_d,"save"] call mplus_fnc_overlayAction;
if (((values mplus_overlays) apply {_x select 2}) isNotEqualTo [["Line 1","PL 1"] select mplus_terms] || {ctrlText (_d displayCtrl 81403) != ""}) then {_failures pushBack "Automatic name"};
{
    deleteMarkerLocal _x;
    [_x,true] call mplus_fnc_indexOverlay;
} forEach keys mplus_overlays;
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
private _old = ["b_inf","ColorBLUFOR","M+1|UNIT|1|4|A|09:00",[[10,20]]] call mplus_fnc_readOverlay;
if (_old isEqualTo [] || {(_old select 8) != "FR"}) then {_failures pushBack "Legacy unit"};
private _concave = [[[0,0],[6,0],[6,6],[3,2],[0,6]]] call mplus_fnc_overlayTriangles;
if (count _concave != 9) then {_failures pushBack "Concave area fill"};
if (count (([false,"MAN"] call mplus_fnc_capturePlan) select 1) != 5) then {_failures pushBack "Layer capture"};
private _list = _d displayCtrl 81418;
private _select = {
    params ["_kind"];
    for "_index" from 0 to (lbSize _list - 1) do {
        if (((mplus_overlays get (_list lbData _index)) select 0) == _kind) exitWith {_list lbSetCurSel _index};
    };
    _list lbData (lbCurSel _list)
};
private _line = ["PL"] call _select;
private _original = markerPolyline _line;
[_d,"legend"] call mplus_fnc_overlayAction;
if (lbSize _list == 0 || {ctrlEnabled (_d displayCtrl 81441)}) then {_failures pushBack "Legend"};
[_d,"legend"] call mplus_fnc_overlayAction;
["PL"] call _select;
[_d,"edit"] call mplus_fnc_overlayAction;
private _gesture = {
    params ["_from","_to",["_shift",false],["_ctrl",false]];
    ["down",[_map,0,_from select 0,_from select 1,_shift,_ctrl,false]] call mplus_fnc_handleMapInput;
    ["up",[_map,0,_to select 0,_to select 1,_shift,_ctrl,false]] call mplus_fnc_handleMapInput;
};
[[0.20,0.35],[0.12,0.33]] call _gesture;
private _moved = +(_panel getVariable ["mplus_points",[]]);
if (count _moved != 2 || {(_moved select 0) distance2D (_map ctrlMapScreenToWorld [0.12,0.33]) > 1}) then {_failures pushBack "Drag vertex"};
[[0.22,0.38],[0.22,0.38],true] call _gesture;
if (count (_panel getVariable ["mplus_points",[]]) != 3) then {_failures pushBack "Insert vertex"};
[[0.22,0.38],[0.22,0.38],false,true] call _gesture;
if ((_panel getVariable ["mplus_points",[]]) isNotEqualTo _moved) then {_failures pushBack "Remove vertex"};
[[0.2,0.4],[0.24,0.45],true] call _gesture;
private _shifted = +(_panel getVariable ["mplus_points",[]]);
[_d,"undo"] call mplus_fnc_overlayAction;
if ((_panel getVariable ["mplus_points",[]]) isNotEqualTo _moved) then {_failures pushBack "Undo"};
[_d,"redo"] call mplus_fnc_overlayAction;
if (_shifted isEqualTo _moved || {(_panel getVariable ["mplus_points",[]]) isNotEqualTo _shifted}) then {_failures pushBack "Move and redo"};
if (markerPolyline _line isNotEqualTo _original) then {_failures pushBack "Draft changed original"};
[_d,"save"] call mplus_fnc_overlayAction;
if (count mplus_overlays != 7 || {markerPolyline _line isEqualTo _original}) then {_failures pushBack "Apply in place"};
private _unit = ["UNIT"] call _select;
[_d,"edit"] call mplus_fnc_overlayAction;
(_d displayCtrl 81406) lbSetCurSel 3;
(_d displayCtrl 81430) ctrlSetText "1 BDE";
(_d displayCtrl 81431) lbSetCurSel 3;
(_d displayCtrl 81432) lbSetCurSel 2;
(_d displayCtrl 81433) ctrlSetText "360";
private _oldText = markerText _unit;
[_d,"save"] call mplus_fnc_overlayAction;
if (markerText _unit != _oldText) then {_failures pushBack "Invalid bearing"};
(_d displayCtrl 81433) ctrlSetText "270";
(_d displayCtrl 81405) ctrlSetText "040905ZJUL35";
(_d displayCtrl 81426) ctrlSetText "Test section";
[_d,"add"] call mplus_fnc_overlayOptions;
[_d,"save"] call mplus_fnc_overlayAction;
private _updated = mplus_overlays get _unit;
if ((_updated select 8) != "@Test section" || {(_updated select 9) isNotEqualTo [3,"inf","BLUE","1 BDE",3,2,"270","040905ZJUL35"]}) then {_failures pushBack ["Unit data",_updated select 9]};
private _scope = ([false,"@Test section"] call mplus_fnc_capturePlan) select 1;
if (count _scope != 1) then {_failures pushBack "Custom layer"};
(_d displayCtrl 81427) cbSetChecked false;
(_d displayCtrl 81428) cbSetChecked true;
(_d displayCtrl 81429) lbSetCurSel 2;
[_d,"prefs"] call mplus_fnc_overlayOptions;
if (count (([true,"@Test section"] call mplus_fnc_capturePlan) select 1) != 0) then {_failures pushBack "Hidden named layer"};
if (mplus_layerPrefs get "@Test section" isNotEqualTo [false,true,0.5]) then {_failures pushBack "Layer settings"};
if (([[2,worldName,"Locked",_scope],-2] call mplus_fnc_loadPlan) == "") then {_failures pushBack "Lock bypass"};
(_d displayCtrl 81427) cbSetChecked true;
(_d displayCtrl 81428) cbSetChecked false;
[_d,"prefs"] call mplus_fnc_overlayOptions;
["UNIT"] call _select;
[_d,"copy"] call mplus_fnc_overlayAction;
[_d,"save"] call mplus_fnc_overlayAction;
private _copies = (keys mplus_overlays) - _created;
if (count _copies != 1) then {_failures pushBack "Duplicate"};
{deleteMarkerLocal _x} forEach _copies;
private _invalid = +_scope;
if (_invalid isNotEqualTo []) then {
    (_invalid select 0) set [9,"M+2|UNIT|0|4|bad"];
    if (([[2,worldName,"Invalid",_invalid],-2] call mplus_fnc_loadPlan) == "") then {_failures pushBack "Malformed data"};
};
private _capture = {(([true] call mplus_fnc_capturePlan) select 1) select {((_x select 9) select [0,4]) in ["M+1|","M+2|"]}};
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
mplus_layerPrefs deleteAt "@Test section";
private _index = mplus_layerKeys find "@Test section";
if (_index >= 0) then {mplus_layerKeys deleteAt _index; mplus_layerNames deleteAt _index};
[_d] call mplus_fnc_closeOverlay;
diag_log format ["MarkersPlus overlay failures: %1",_failures];
_failures
