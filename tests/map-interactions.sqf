// Execute Local in a disposable mission, map open and panels closed.
// Creates two personal icons and one temporary shared Side icon.
disableSerialization;
private _display = call mplus_fnc_mapDisplay;
if (isNull _display || {!isNull (_display displayCtrl 81001)} || {!isNull (_display displayCtrl 81201)}) exitWith {["Open the map and close all panels first"]};
private _map = _display displayCtrl 51;
private _failures = [];
private _pos = _map ctrlMapScreenToWorld [0.4,0.5];
private _marker = createMarkerLocal [[-2] call mplus_fnc_newMarkerName,_pos];
_marker setMarkerTypeLocal "mplus_aapoint";
private _mouse = {[_this,[_map,0,0.4,0.5,false,false,false]] call mplus_fnc_handleMapInput};
if ("down" call _mouse) then {_failures pushBack "Consumed pan"};
["up",[_map,0,0.6,0.6,false,false,false]] call mplus_fnc_handleMapInput;
if (!isNull (_display displayCtrl 81001)) then {_failures pushBack "Drag opened editor"};
"down" call _mouse;
"up" call _mouse;
if ((_display getVariable ["mplus_selectedMarker",""]) != _marker) then {_failures pushBack "Click missed marker"};
[_display,""] call mplus_fnc_selectMarker;
deleteMarkerLocal _marker;
private _panel = _display displayCtrl 81001;
private _expectedWidth = 0.24 * ((safeZoneW / pixelW) min (safeZoneH / pixelH * 16 / 9));
if (abs ((ctrlPosition _panel select 2) / pixelW - _expectedWidth) > 1) then {_failures pushBack "Panel width"};
if (abs ((ctrlPosition (_panel controlsGroupCtrl 81012) select 2) / pixelW) > _expectedWidth) then {_failures pushBack "Grid overflow"};
(_panel controlsGroupCtrl 81017) lbSetCurSel 0;
private _before = allMapMarkers;
private _keep = missionNamespace getVariable ["mplus_keepPlacing",false];
mplus_keepPlacing = true;
[_display,true] call mplus_fnc_setPlacement;
for "_i" from 1 to 2 do {
    if !([_display,_pos] call mplus_fnc_placeMarker && {_display getVariable ["mplus_placing",false]}) then {_failures pushBack "Keep placing"};
};
mplus_keepPlacing = _keep;
private _placed = (allMapMarkers - _before) select {[_x] call mplus_fnc_isLocalMarker && {[_x] call mplus_fnc_ownsMapMarker}};
if (count _placed != 2) then {_failures pushBack "Repeated placement count"};
{deleteMarkerLocal _x; [_x] call mplus_fnc_untrackMarker} forEach _placed;
if ([1] call mplus_fnc_channelAvailable) then {
    private _shared = createMarker [[1] call mplus_fnc_newMarkerName,_pos,1,player];
    _shared setMarkerTypeLocal "mplus_aapoint";
    _shared setMarkerSize [1,2];
    [_display,_shared] call mplus_fnc_selectMarker;
    {
        (_panel controlsGroupCtrl 81013) ctrlSetText _x;
        [_display] call mplus_fnc_liveEdit;
        [_display,false] call mplus_fnc_syncEdits;
        if ((_display getVariable ["mplus_pendingSync",""]) != _shared) then {_failures pushBack "Early flush"};
    } forEach ["A","AB"];
    if (markerSize _shared isNotEqualTo [1,2]) then {_failures pushBack "Label resized icon"};
    [_display,""] call mplus_fnc_selectMarker;
    if ((_display getVariable ["mplus_pendingSync",""]) != "" || {markerText _shared != "AB"}) then {_failures pushBack "Deselect flush"};
    deleteMarker _shared;
    [_shared] call mplus_fnc_untrackMarker;
};
[_display] call mplus_fnc_closePanel;
hint format ["Map failures: %1",_failures];
_failures
