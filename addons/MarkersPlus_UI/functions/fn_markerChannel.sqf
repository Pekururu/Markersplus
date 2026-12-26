// The marker's sharing channel, with -2 for personal markers.
params ["_marker"];
if ([_marker] call mplus_fnc_isLocalMarker) then {-2} else {markerChannel _marker}
