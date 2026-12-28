#include "\markersplus_ui\script_component.hpp"
// Network and clipboard data remain plain text. Reject unknown or malformed graphics.
params ["_type","_color","_text","_points",["_preview",false]];
if (count _text > 160) exitWith {[]};
private _fields = _text splitString "|";
if (!(count _fields in [6,14]) || {_fields joinString "|" != _text}) exitWith {[]};
_fields params ["_version","_kind","_planned","_level","_name","_time"];
if (!([_version,count _fields] in [["M+1",6],["M+2",14]]) || {!(_kind in MP_OV_KINDS)} || {!(_planned in ["0","1"])} ||
    {!(_level in ["0","1","2","3","4","5","6","7","8"])} || {count _name > 52} || {count _time > 12}) exitWith {[]};
if (!_preview && {_time != "-"} && {!(_time regexMatch MP_OV_CLOCK || {_time regexMatch MP_OV_DTG})}) exitWith {[]};
private _layer = switch (_kind) do {case "UNIT": {1}; case "NOTE": {2}; default {0}};
private _area = _kind in ["OBJ","AO"];
private _min = if (_layer > 0) then {1} else {[2,3] select _area};
if (count _points > 64 || {!_preview && {count _points < _min}} || {_layer > 0 && {count _points != 1}}) exitWith {[]};
private _side = ["b_","o_","n_"] find toLower (_type select [0,2]);
private _role = toLower (_type select [2]);
if (_layer == 1 && {_side < 0 || {!(_role in mplus_unitRoles)}}) exitWith {[]};
private _key = switch (_layer) do {case 1: {["FR","EN","INT"] select _side}; case 2: {"ANN"}; default {"MAN"}};
// Old plans carry only the first six fields.
private _extra = if (_version == "M+1") then {[_key,str (_side max 0),"~","0","0","~","1","0"]} else {_fields select [6]};
_extra params ["_target","_aff","_formation","_mod","_strength","_direction","_width","_fill"];
if ([_aff,_mod,_strength,_width,_fill] findIf {!(_x in ["0","1","2","3"])} >= 0 ||
    {!(_target in mplus_layerKeys) && {!(_target regexMatch "^@[^|\x00-\x1F]{1,20}$")}} ||
    {_formation find "~" != 0 || {count _formation > 15}} ||
    {!(_direction regexMatch "^~([0-9]{1,3})?$") || {parseNumber (_direction select [1]) >= 360}}) exitWith {[]};
private _label = _name;
// Beginner wording drops the abbreviation. A bare number still needs its type.
if (_layer == 0) then {
    if (mplus_terms == 1) then {_label = _kind + " " + _name} else {
        if (_name regexMatch "^[0-9]+$") then {_label = localize ("STR_mplus_ov_" + _kind) + " " + _name};
    };
};
if (_time != "-") then {_label = _label + "  " + _time};
if (_planned == "1") then {_label = _label + "  (" + localize "STR_mplus_ov_Planned" + ")"};
private _icon = if (_layer == 2) then {getText (configFile >> "CfgMarkers" >> "mil_dot" >> "icon")} else {""};
private _unit = [parseNumber _aff,_role,_name,_formation select [1],parseNumber _mod,parseNumber _strength,_direction select [1],_time];
private _alpha = [0,0.10,0.20,0.35] select parseNumber _fill;
private _triangles = if (_area && {_alpha > 0} && {!_preview}) then {[_points] call mplus_fnc_overlayTriangles} else {[]};
[_kind,_points,_label,[_color] call mplus_fnc_markerColor,_planned == "1",parseNumber _level,_icon,_layer,_target,_unit,3 + 2 * parseNumber _width,_alpha,_triangles]
