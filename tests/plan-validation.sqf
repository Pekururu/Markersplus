// Execute Local in a running mission. Checks saved plan validation without saving anything.
private _failures = [];
private _icon = [1,"Solid","ColorBlack",0,[],[100,100,0],false,"ICON",[1,1],"CP 1","mplus_aapoint"];
private _contact = [1,"Infantry","8","Moving","Hostile","Precise","NE","","09:05","Tester",[0,0,0],[2035,7,4,9,5]];
private _with = {
    params ["_index","_value"];
    private _entry = +_icon;
    _entry set [_index,_value];
    _entry
};
private _line = [7,"POLYLINE"] call _with;
_line set [4,[0,0,100,100]];
private _oddLine = +_line;
_oddLine set [4,[0,0,100,100,200]];
private _tooMany = [];
_tooMany resize [5001,_icon];
{
    _x params ["_label","_plan","_valid",["_checkAssets",false]];
    private _error = [_plan,_checkAssets] call mplus_fnc_validatePlan;
    if ((_error == "") isNotEqualTo _valid) then {_failures pushBack format ["%1: '%2'",_label,_error]};
} forEach [
    ["icon",[1,worldName,"Test",[_icon]],true,true],
    ["line",[1,worldName,"Test",[_line]],true],
    ["plan with report",[2,worldName,"Test",[_icon + [[]],_icon + [_contact]]],true,true],
    ["not a plan","text",false],
    ["missing entries",[1,worldName,"Test"],false],
    ["future version",[3,worldName,"Test",[_icon]],false],
    ["empty terrain",[1,"","Test",[_icon]],false],
    ["empty name",[1,worldName,"",[_icon]],false],
    ["no markers",[1,worldName,"Test",[]],false],
    ["too many markers",[1,worldName,"Test",_tooMany],false],
    ["report field in version 1",[1,worldName,"Test",[_icon + [[]]]],false],
    ["invalid report",[2,worldName,"Test",[_icon + [[1,"Infantry"]]]],false],
    ["report on a line",[2,worldName,"Test",[_line + [_contact]]],false],
    ["alpha out of range",[1,worldName,"Test",[[0,2] call _with]],false],
    ["position as text",[1,worldName,"Test",[[5,"here"] call _with]],false],
    ["negative size",[1,worldName,"Test",[[8,[-1,1]] call _with]],false],
    ["unknown shape",[1,worldName,"Test",[[7,"STAR"] call _with]],false],
    ["odd line coordinates",[1,worldName,"Test",[_oddLine]],false],
    ["missing marker type",[1,worldName,"Test",[[10,"mplus_does_not_exist"] call _with]],false,true],
    ["missing colour",[1,worldName,"Test",[[2,"mplus_does_not_exist"] call _with]],false,true]
];
hint format ["Plan failures: %1",_failures];
diag_log format ["Markersplus plan failures: %1",_failures];
_failures
