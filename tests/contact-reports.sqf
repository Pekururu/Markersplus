// Execute Local in a running mission. Checks contact validation, wording and access.
private _failures = [];
private _base = [1,"Infantry","8","Moving","Hostile","Precise","NE","","09:05","Tester",[0,0,0],[2035,7,4,9,5]];
private _with = {
    params ["_index","_value"];
    private _record = +_base;
    _record set [_index,_value];
    _record
};
{
    _x params ["_label","_record","_expected"];
    if (([_record] call mplus_fnc_validateContact) isNotEqualTo _expected) then {_failures pushBack ("Validation: " + _label)};
} forEach [
    ["base record",_base,true],
    ["blank count",[2,""] call _with,true],
    ["disabled record",([0,2] call _with) + [true],true],
    ["estimated record",([0,3] call _with) + [false,true],true],
    ["empty record",[],false],
    ["version without its fields",[0,2] call _with,false],
    ["unknown type",[1,"Dragon"] call _with,false],
    ["non-numeric count",[2,"8a"] call _with,false],
    ["count too long",[2,"12345"] call _with,false],
    ["unknown activity",[3,"Dancing"] call _with,false],
    ["unknown identification",[4,"Neutral"] call _with,false],
    ["hour out of range",[8,"24:00"] call _with,false],
    ["minute out of range",[8,"09:60"] call _with,false],
    ["time without padding",[8,"9:05"] call _with,false],
    ["origin as text",[10,"here"] call _with,false],
    ["short date",[11,[2035,7,4]] call _with,false]
];
{
    _x params ["_record","_expected"];
    private _label = ([_record,[0,100,0]] call mplus_fnc_formatContact) select 0;
    if (_label != _expected) then {_failures pushBack format ["Label '%1' instead of '%2'",_label,_expected]};
} forEach [
    [_base,"8 INF | MOV NE | 09:05"],
    [[2,""] call _with,"? INF | MOV NE | 09:05"],
    [[7,"Near bridge"] call _with,"8 INF* | MOV NE | 09:05"],
    [[3,"Unknown"] call _with,"8 INF | 09:05"],
    [[4,"Civilians"] call _with,"8 PERS | MOV NE | 09:05"],
    [([0,2] call _with) + [true],"8 INF | MOV NE | 09:05 | DISABLED"],
    [([0,3] call _with) + [false,true],"~8 INF | MOV NE | 09:05"]
];
private _report = ([_base,[0,100,0]] call mplus_fnc_formatContact) select 1;
{
    if (_report find _x < 0) then {_failures pushBack ("Report lacks " + _x)};
} forEach ["2035-07-04","000","100 m"];

// Access for this player. The creator number below never matches a real client.
private _otherSide = [east,west] select (side group player == east);
private _leads = leader group player == player;
{
    _x params ["_label","_scope","_expected"];
    if (([player,_scope] call mplus_fnc_contactAudience) isNotEqualTo _expected) then {_failures pushBack ("Access: " + _label)};
} forEach [
    ["global",[0,_otherSide,grpNull,objNull,-99],true],
    ["own side",[1,side group player,grpNull,objNull,-99],true],
    ["other side",[1,_otherSide,grpNull,objNull,-99],false],
    ["command",[2,side group player,grpNull,objNull,-99],_leads],
    ["own group",[3,side group player,group player,objNull,-99],true],
    ["other group",[3,side group player,grpNull,objNull,-99],false],
    ["own vehicle",[4,side group player,grpNull,vehicle player,-99],true],
    ["no vehicle",[4,side group player,grpNull,objNull,-99],false],
    ["creator without other access",[4,_otherSide,grpNull,objNull,if (isServer) then {owner player} else {clientOwner}],true]
];
hint format ["Contact failures: %1",_failures];
diag_log format ["Markersplus contact failures: %1",_failures];
_failures
