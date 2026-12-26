// The server stores contact reports and sends each one to players with access.
#define MP_CHANGE_LIMIT 512
if (!isServer) exitWith {};
missionNamespace setVariable ["mplus_contactServer",createHashMap];
missionNamespace setVariable ["mplus_contactServerRevision",0];
missionNamespace setVariable ["mplus_contactChanges",[]];
["mplus_contactPublish",{
    params ["_unit","_marker","_record","_channel"];
    if (isNull _unit || {!isPlayer _unit} || {!(_channel in [0,1,2,3,4])}) exitWith {};
    if !([_marker] call mplus_fnc_isContactName) exitWith {};
    private _cache = missionNamespace getVariable ["mplus_contactServer",createHashMap];
    private _previous = _cache getOrDefault [_marker,[]];
    private _creator = (_marker find format ["_USER_DEFINED #%1/",owner _unit]) == 0 || {
        (_marker find format ["_USER_DEFINED #%1/",getPlayerID _unit]) == 0
    };
    private _allowed = if (_previous isEqualTo []) then {_creator} else {
        [_unit,_previous select 1] call mplus_fnc_contactAudience
    };
    private _deleted = _previous isNotEqualTo [] && {(_previous select 0) isEqualTo []};
    private _valid = _record isEqualTo [] || {[_record] call mplus_fnc_validateContact};
    private _originalChannel = if (_previous isEqualTo []) then {
        parseNumber ((_marker splitString "/") select 2)
    } else {(_previous select 1) select 0};
    if (!_allowed || {!_valid} || {_channel != _originalChannel} || {_deleted && {_record isNotEqualTo []}}) exitWith {
        diag_log format ["[MarkersPlus] Contact publication rejected: %1; owner=%2; allowed=%3; valid=%4; channel=%5; deleted=%6",_marker,owner _unit,_allowed,_valid,_channel,_deleted];
        ["mplus_contactRejected",[_marker],_unit] call CBA_fnc_targetEvent;
    };
    private _scope = if (_previous isEqualTo []) then {
        [_channel,side group _unit,group _unit,vehicle _unit,owner _unit]
    } else {_previous select 1};
    private _revision = (missionNamespace getVariable ["mplus_contactServerRevision",0]) + 1;
    missionNamespace setVariable ["mplus_contactServerRevision",_revision];
    // Retain deletion tombstones so delayed updates cannot resurrect reports.
    _cache set [_marker,[_record,_scope,_revision]];
    // Keep only recent marker names. The cache holds the latest record or tombstone.
    mplus_contactChanges set [(_revision - 1) % MP_CHANGE_LIMIT,_marker];
    private _targets = allPlayers select {[_x,_scope] call mplus_fnc_contactAudience};
    ["mplus_contactReceive",[_marker,_record,_scope,_revision],_targets] call CBA_fnc_targetEvent;
}] call CBA_fnc_addEventHandler;
missionNamespace setVariable ["mplus_contactAccess",createHashMap];
["mplus_contactRequest",{
    params ["_unit",["_since",-1,[0]]];
    if (isNull _unit || {!isPlayer _unit}) exitWith {};
    // Access may have changed since this client's last request. It then lacks
    // older reports it could not read before, so send everything again.
    private _access = [side group _unit,group _unit,vehicle _unit,leader group _unit == _unit];
    private _known = missionNamespace getVariable ["mplus_contactAccess",createHashMap];
    if ((_known getOrDefault [owner _unit,[]]) isNotEqualTo _access) then {_since = -1};
    _known set [owner _unit,_access];
    private _current = missionNamespace getVariable ["mplus_contactServerRevision",0];
    if (_since == _current) exitWith {};
    if (_since > _current || {_since != floor _since}) then {_since = -1};
    private _cache = missionNamespace getVariable ["mplus_contactServer",createHashMap];
    private _markers = [];
    if (_since < 0 || {_current - _since > MP_CHANGE_LIMIT}) then {
        _markers = keys _cache;
    } else {
        for "_i" from _since to (_current - 1) do {
            _markers pushBack (mplus_contactChanges select (_i % MP_CHANGE_LIMIT));
        };
        _markers = _markers arrayIntersect _markers;
    };
    private _records = [];
    {
        (_cache get _x) params ["_record","_scope","_revision"];
        // A dedicated server's marker list is not a reliable deletion signal.
        if (_revision > _since && {[_unit,_scope] call mplus_fnc_contactAudience}) then {_records pushBack [_x,_record,_scope,_revision]};
    } forEach _markers;
    // Advance the cursor even when every change was outside this player's scope.
    ["mplus_contactSnapshot",[_records,_current],_unit] call CBA_fnc_targetEvent;
}] call CBA_fnc_addEventHandler;
