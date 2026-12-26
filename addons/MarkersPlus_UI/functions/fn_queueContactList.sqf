// Refresh the open contact list once after a burst of report or marker changes.
if (!hasInterface || {missionNamespace getVariable ["mplus_contactListQueued",false]}) exitWith {};
missionNamespace setVariable ["mplus_contactListQueued",true];
[{
    missionNamespace setVariable ["mplus_contactListQueued",false];
    [findDisplay 12] call mplus_fnc_refreshContactList;
}] call CBA_fnc_execNextFrame;
