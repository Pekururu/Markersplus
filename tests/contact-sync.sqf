// Execute Local in a disposable mission. No server events or shared markers.
private _failures = [];
private _cache = createHashMapFromArray [["old",1],["a",3],["b",4],["deleted",5]];
// Three slots after five revisions. The last three changes are a, b and deleted.
{
    _x params ["_since","_expected"];
    private _actual = [_since,5,_cache,["b","deleted","a"],3] call mplus_fnc_changedContacts;
    _actual sort true;
    if (_actual isNotEqualTo _expected) then {_failures pushBack ["cursor",_since,_actual]};
} forEach [[-1,["a","b","deleted","old"]],[1,["a","b","deleted","old"]],[2,["a","b","deleted"]],[4,["deleted"]],[5,[]]];
if (([0,3,_cache,["a","a","a"],3] call mplus_fnc_changedContacts) isNotEqualTo ["a"]) then {_failures pushBack "Repeated edit"};

private _name = [-2,true] call mplus_fnc_newMarkerName;
private _record = [1,"Infantry","2","Moving","Hostile","Precise","NE","","09:05","Tester",[0,0,0],[2035,7,4,9,5]];
private _scope = [4,side group player,grpNull,objNull,clientOwner];
[_name,_record,_scope,2] call mplus_fnc_receiveContact;
[_name,[],_scope,1,true] call mplus_fnc_receiveContact;
if (_name in mplus_contactRecords) then {
    mplus_contactPending set [_name,+_record];
    [_name,[],_scope,4,true] call mplus_fnc_receiveContact;
    if !(_name in mplus_contactRecords) then {_failures pushBack "Snapshot replaced pending edit"};
    [_name,_record,_scope,3] call mplus_fnc_receiveContact;
    [_name,_record,_scope,2,true] call mplus_fnc_receiveContact;
    if (_name in mplus_contactRecords || {mplus_contactRevisions get _name != 4}) then {_failures pushBack "Stale edit resurrected report"};
} else {_failures pushBack "Older snapshot or creator access"};
{_x deleteAt _name} forEach [mplus_contactRecords,mplus_contactScopes,mplus_contactRevisions,mplus_contactPending,mplus_contactDeferred];
hint format ["Sync failures: %1",_failures];
_failures
