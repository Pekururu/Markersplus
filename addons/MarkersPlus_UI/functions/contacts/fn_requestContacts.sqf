// Ask the server for reports newer than the last snapshot, or for everything.
params [["_full",false]];
if (_full) then {missionNamespace setVariable ["mplus_contactSynced",-1]};
// Opening the map, report and list can all request the same cursor in one frame.
private _request = [diag_frameNo,mplus_contactSynced];
if (!_full && {_request isEqualTo (missionNamespace getVariable ["mplus_lastRequest",[]])}) exitWith {};
mplus_lastRequest = _request;
["mplus_contactRequest",[player,mplus_contactSynced]] call CBA_fnc_serverEvent;
