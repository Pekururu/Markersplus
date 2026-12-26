#include "\markersplus_ui\script_component.hpp"
// Network and clipboard data remain plain text. Reject unknown or malformed graphics.
params ["_type","_color","_text","_points",["_preview",false]];
if (count _text > 90) exitWith {[]};
private _fields = _text splitString "|";
if (count _fields != 6 || {_fields joinString "|" != _text}) exitWith {[]};
_fields params ["_version","_kind","_planned","_level","_name","_time"];
if (_version != "M+1" || {!(_kind in MP_OV_KINDS)} || {!(_planned in ["0","1"])} ||
    {!(_level in ["0","1","2","3","4","5","6","7","8"])} || {count _name > 52} || {count _time > 5}) exitWith {[]};
if (!_preview && {_time != "-"} && {!(_time regexMatch "^([01][0-9]|2[0-3]):[0-5][0-9]$")}) exitWith {[]};
private _layer = switch (_kind) do {case "UNIT": {1}; case "NOTE": {2}; default {0}};
private _area = _kind in ["OBJ","AO"];
private _min = if (_layer > 0) then {1} else {[2,3] select _area};
if (count _points > 64 || {!_preview && {count _points < _min}} || {_layer > 0 && {count _points != 1}}) exitWith {[]};
private _label = if (_layer == 0) then {_kind + " " + _name} else {_name};
if (_time != "-") then {_label = _label + "  " + _time};
if (_planned == "1") then {_label = _label + "  (" + localize "STR_mplus_ov_Planned" + ")"};
private _icon = if (_layer == 0) then {""} else {getText (configFile >> "CfgMarkers" >> _type >> "icon")};
[_kind,_points,_label,[_color] call mplus_fnc_markerColor,_planned == "1",parseNumber _level,_icon,_layer]
