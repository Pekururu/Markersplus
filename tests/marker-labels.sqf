// Execute Local in a running mission. Checks marker numbering and naming.
private _failures = [];
{
    _x params ["_label","_expected"];
    private _actual = [_label] call mplus_fnc_nextMarkerLabel;
    if (_actual isNotEqualTo _expected) then {_failures pushBack format ["'%1' gave %2",_label,_actual]};
} forEach [
    ["",["1"]],
    ["9",["10"]],
    ["CP 01",["CP 02"]],
    ["CP 09",["CP 10"]],
    ["CP 99",["CP 100"]],
    ["CP 000",["CP 001"]],
    ["A1 B",[]],
    ["CP",[]],
    ["16777217",["16777218"]]
];
// A carry may not push the label past the 100-character limit.
private _long = "";
for "_i" from 1 to 100 do {_long = _long + "9"};
if (([_long] call mplus_fnc_nextMarkerLabel) isNotEqualTo []) then {_failures pushBack "Overlong label accepted"};

private _first = [1] call mplus_fnc_newMarkerName;
private _second = [1] call mplus_fnc_newMarkerName;
private _contact = [1,true] call mplus_fnc_newMarkerName;
private _personal = [-2] call mplus_fnc_newMarkerName;
if (_first == _second) then {_failures pushBack "Marker names repeat"};
if ([_first] call mplus_fnc_isContactName) then {_failures pushBack "Marker named as contact"};
if !([_contact] call mplus_fnc_isContactName) then {_failures pushBack "Contact name not recognised"};
if ([_first] call mplus_fnc_isLocalMarker) then {_failures pushBack "Shared marker named as personal"};
if !([_personal] call mplus_fnc_isLocalMarker) then {_failures pushBack "Personal name not recognised"};
{
    _x params ["_name","_expected"];
    if (([_name] call mplus_fnc_isContactName) isNotEqualTo _expected) then {_failures pushBack format ["Contact name: %1",_name]};
} forEach [
    ["_USER_DEFINED #2/2000001/1",true],
    ["_USER_DEFINED #2/2000001/-2",true],
    ["_USER_DEFINED #2/2999999/0",true],
    ["_USER_DEFINED #2/7/1/MP_CONTACT",true],
    ["_USER_DEFINED #2/1999999/1",false],
    ["_USER_DEFINED #2/3000000/1",false],
    ["_USER_DEFINED #2/20000a1/1",false],
    ["_USER_DEFINED #2/2000001/5",false],
    ["_USER_DEFINED #2/MP_CONTACT",false],
    ["_USER_DEFINED #2/7/9/MP_CONTACT",false],
    ["_USER_DEFINED #2//2000001/1",false],
    ["mission_marker",false]
];
hint format ["Label failures: %1",_failures];
diag_log format ["Markersplus label failures: %1",_failures];
_failures
