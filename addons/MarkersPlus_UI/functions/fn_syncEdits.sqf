// Broadcast pending live edits once. Without force, wait for a pause in editing.
params ["_display",["_force",true]];
private _marker = _display getVariable ["mplus_pendingSync",""];
if (_marker == "" || {!_force && {diag_tickTime < (_display getVariable ["mplus_syncDue",0])}}) exitWith {};
_display setVariable ["mplus_pendingSync",""];
if !(_marker in allMapMarkers) exitWith {};
// One global command sends the marker's complete local state.
_marker setMarkerText markerText _marker;
[_marker] call mplus_fnc_syncAceMarker;
