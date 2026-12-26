// Client state and events. The server side lives in the MarkersPlus_Sync addon.
missionNamespace setVariable ["mplus_contactRecords",createHashMap];
missionNamespace setVariable ["mplus_contactScopes",createHashMap];
missionNamespace setVariable ["mplus_contactRevisions",createHashMap];
missionNamespace setVariable ["mplus_contactPending",createHashMap];
missionNamespace setVariable ["mplus_contactDeferred",createHashMap];
missionNamespace setVariable ["mplus_contactSynced",-1];
["mplus_contactReceive",{
    _this call mplus_fnc_receiveContact;
}] call CBA_fnc_addEventHandler;
["mplus_contactSnapshot",{
    params ["_snapshot",["_current",-1],["_full",true]];
    if (_current < mplus_contactSynced) exitWith {};
    private _records = missionNamespace getVariable ["mplus_contactRecords",createHashMap];
    private _scopes = missionNamespace getVariable ["mplus_contactScopes",createHashMap];
    // Only snapshots advance the synced revision. Live updates skip players without
    // access, so they cannot prove that nothing older is missing.
    missionNamespace setVariable ["mplus_contactSynced",_current];
    // Only full snapshots can change the audience. Keep the new cursor after revocation.
    if (_full) then {
        private _removed = false;
        {
            private _scope = _scopes getOrDefault [_x,[]];
            if (_scope isNotEqualTo [] && {!([player,_scope] call mplus_fnc_contactAudience)}) then {
                _records deleteAt _x;
                _removed = true;
            };
        } forEach keys _records;
        if (_removed) then {call mplus_fnc_queueContactList};
    };
    {
        _x params ["_marker","_record",["_scope",[]],["_revision",-1]];
        [_marker,_record,_scope,_revision,true] call mplus_fnc_receiveContact;
    } forEach _snapshot;
}] call CBA_fnc_addEventHandler;
["mplus_contactRejected",{
    params ["_marker"];
    (missionNamespace getVariable ["mplus_contactPending",createHashMap]) deleteAt _marker;
    (missionNamespace getVariable ["mplus_contactDeferred",createHashMap]) deleteAt _marker;
    // A rejected creation has no authoritative record in the full snapshot.
    if !(_marker in mplus_contactRevisions) then {mplus_contactRecords deleteAt _marker};
    call mplus_fnc_queueContactList;
    diag_log format ["[MarkersPlus] Server rejected contact change: %1. Requesting authoritative details.",_marker];
    [true] call mplus_fnc_requestContacts;
}] call CBA_fnc_addEventHandler;
[{!isNull player},{[true] call mplus_fnc_requestContacts}] call CBA_fnc_waitUntilAndExecute;
