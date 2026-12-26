// Remove the markers created by the last plan load. Returns an error, or "" when done.
private _batch = missionNamespace getVariable ["mplus_lastPlanLoad",[]];
if (_batch isEqualTo []) exitWith {"No load to undo in this mission."};
if (_batch findIf {(_x select 0) in allMapMarkers && {!([_x select 1] call mplus_fnc_channelAvailable)}} >= 0) exitWith {"The loaded channel is currently unavailable. Undo when it is available again."};
{
    _x params ["_marker","_channel"];
    if (_marker in allMapMarkers) then {
        if (_channel == -2) then {deleteMarkerLocal _marker} else {deleteMarker _marker};
    };
    [_marker,_channel] call mplus_fnc_forgetContact;
    [_marker] call mplus_fnc_untrackMarker;
} forEach _batch;
missionNamespace setVariable ["mplus_lastPlanLoad",[]];
""
