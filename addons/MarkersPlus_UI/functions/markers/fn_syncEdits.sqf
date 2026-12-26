// Broadcast pending live edits once. Without force, wait for a pause in editing.
params ["_display",["_force",true]];
private _marker = _display getVariable ["mplus_pendingSync",""];
if (_marker == "" || {!_force && {diag_tickTime < (_display getVariable ["mplus_syncDue",0])}}) exitWith {};
_display setVariable ["mplus_pendingSync",""];
// Channel permissions can change while the edit is waiting to flush.
if !([_marker] call mplus_fnc_canEditMarker) exitWith {};
// One global command sends the marker's complete local state.
_marker setMarkerText markerText _marker;
[_marker] call mplus_fnc_syncAceMarker;
