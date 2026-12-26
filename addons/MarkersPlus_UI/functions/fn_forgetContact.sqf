// Shared cleanup for report deletion, load rollback and Undo load.
params ["_marker","_channel"];
(missionNamespace getVariable ["mplus_contactRecords",createHashMap]) deleteAt _marker;
call mplus_fnc_queueContactList;
if (_channel != -2 && {[_marker] call mplus_fnc_isContactName}) then {
    [_marker,[],_channel] call mplus_fnc_publishContact;
};
