// Execute Local in a disposable mission with the marker panel open and a shared channel available.
disableSerialization;
private _display = findDisplay 12;
private _panel = _display displayCtrl 81001;
private _channels = _panel controlsGroupCtrl 81017;
if (lbSize _channels < 2 || {(_display getVariable ["mplus_selectedMarker",""]) != ""}) exitWith {
    hint "Open the marker panel without selecting a marker. Enable a shared channel first."
};
private _failures = [];
private _row = lbCurSel _channels;
private _last = missionNamespace getVariable ["mplus_lastChannel",-99];
private _marker = createMarkerLocal [[-2] call mplus_fnc_newMarkerName,getPosATL player];
if (_marker == "") exitWith {hint "Could not create test marker."};
_marker setMarkerTypeLocal "mplus_aapoint";
_channels lbSetCurSel 1;
[_display,_marker] call mplus_fnc_selectMarker;
if (lbCurSel _channels != 0) then {_failures pushBack "Personal channel during edit"};
[_display,_marker] call mplus_fnc_selectMarker;
[_display,""] call mplus_fnc_selectMarker;
if (lbCurSel _channels != 1) then {_failures pushBack "Restore placement channel"};
_channels lbSetCurSel _row;
missionNamespace setVariable ["mplus_lastChannel",if (_last == -99) then {nil} else {_last}];
_marker setMarkerTextLocal _marker;
{
    _x params ["_alpha","_all","_expected"];
    _marker setMarkerAlphaLocal _alpha;
    ([_all] call mplus_fnc_capturePlan) params ["_error","_entries"];
    private _included = _entries findIf {(_x select 9) == _marker} >= 0;
    if (_included != _expected) then {_failures pushBack format ["Capture alpha %1, all %2: %3",_alpha,_all,_error]};
} forEach [[1,true,true],[0,true,false],[0,false,true]];
deleteMarkerLocal _marker;
// Simulate a teammate and a mission icon without broadcasting either one.
{
    _x params ["_name","_visible"];
    private _other = createMarkerLocal [_name,getPosATL player];
    if (_other == "") exitWith {_failures pushBack "Could not create scope test marker"};
    _other setMarkerTypeLocal "mil_dot";
    _other setMarkerTextLocal _name;
    {
        private _entries = ([_x] call mplus_fnc_capturePlan) select 1;
        private _included = _entries findIf {(_x select 9) == _name} >= 0;
        if (_included != (_visible && _x)) then {_failures pushBack ["scope",_name,_x]};
    } forEach [false,true];
    deleteMarkerLocal _other;
} forEach [["_USER_DEFINED #987654321/9000123/1",true],["mplus_test_mission_icon",false]];
hint format ["Placement failures: %1",_failures];
diag_log format ["MarkersPlus placement failures: %1",_failures];
_failures
