// Ask the server for reports newer than the last snapshot, or for everything.
params [["_full",false]];
if (_full) then {missionNamespace setVariable ["mplus_contactSynced",-1]};
["mplus_contactRequest",[player,missionNamespace getVariable ["mplus_contactSynced",-1]]] call CBA_fnc_serverEvent;
