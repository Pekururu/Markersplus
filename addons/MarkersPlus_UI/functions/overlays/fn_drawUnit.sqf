#include "\markersplus_ui\script_component.hpp"
// Frame coordinates in pixels, independent of terrain and map zoom.
params ["_map","_anchor","_unit","_rgba","_planned","_level","_draft","_boxes"];
_unit params ["_side","_role","_name","_parent","_mod","_strength","_bearing","_time"];
private _screen = _map ctrlMapWorldToScreen _anchor;
private _sx = pixelW * mplus_overlayScale;
private _sy = pixelH * mplus_overlayScale;
private _at = {
    params ["_dx","_dy"];
    _map ctrlMapScreenToWorld [(_screen select 0) + _dx * _sx,(_screen select 1) + _dy * _sy]
};
private _frame = [
    [[-17,-11],[17,-11],[17,11],[-17,11]],
    [[0,-18],[18,0],[0,18],[-18,0]],
    [[-13,-13],[13,-13],[13,13],[-13,13]],
    [[-9,-9],[-6,-15],[0,-18],[6,-15],[9,-9],[15,-6],[18,0],[15,6],[9,9],[6,15],[0,18],[-6,15],[-9,9],[-15,6],[-18,0],[-15,-6]]
] select _side;
private _outline = _frame apply {_x call _at};
private _ink = [0.04,0.04,0.04,_rgba select 3];
private _fill = if (mplus_overlayMono) then {[1,1,1,_rgba select 3]} else {+_rgba};
// Light fills keep black role glyphs legible on dark profile colours.
for "_i" from 0 to 2 do {_fill set [_i,0.42 + 0.58 * (_fill select _i)]};
private _tri = [];
{
    private _b = _outline select ((_forEachIndex + 1) % count _outline);
    _tri append [_anchor,_x,_b];
} forEach _outline;
_map drawTriangle [_tri,_fill,"#(rgb,1,1,1)color(1,1,1,1)"];
{
    private _b = _outline select ((_forEachIndex + 1) % count _outline);
    if (_planned) then {
        private _steps = [4,1] select (_side == 3);
        private _step = (_b vectorDiff _x) vectorMultiply (1 / _steps);
        for "_i" from 0 to (_steps - 1) do {
            _map drawLine [_x vectorAdd (_step vectorMultiply _i),_x vectorAdd (_step vectorMultiply (_i + 0.62)),_ink];
        };
    } else {_map drawLine [_x,_b,_ink]};
} forEach _outline;
private _line = {params ["_a","_b"]; _map drawLine [_a call _at,_b call _at,_ink]};
private _glyph = "";
switch (_role) do {
    case "inf"; case "mech_inf"; case "motor_inf": {
        [[-9,-6],[9,6]] call _line;
        [[-9,6],[9,-6]] call _line;
        if (_role == "motor_inf") then {[[ -7,8],[7,8]] call _line};
    };
    case "armor": {};
    case "med": {[[0,-7],[0,7]] call _line; [[-7,0],[7,0]] call _line};
    case "recon": {[[-9,6],[9,-6]] call _line};
    case "mortar": {[[0,-7],[0,7]] call _line; [[-5,7],[5,7]] call _line; _glyph = "•"};
    case "antiair": {
        [[-10,4],[-6,-3]] call _line; [[-6,-3],[0,-5]] call _line;
        [[0,-5],[6,-3]] call _line; [[6,-3],[10,4]] call _line;
    };
    case "art": {_glyph = "●"};
    case "unknown": {_glyph = "?"};
    default {_glyph = mplus_unitRoles get _role};
};
if (_role in ["armor","mech_inf"]) then {
    private _oval = [[-6,-5],[6,-5],[10,0],[6,5],[-6,5],[-10,0],[-6,-5]];
    for "_i" from 0 to 5 do {[_oval select _i,_oval select (_i+1)] call _line};
};
private _font = 0.042 * mplus_overlayScale;
if (_glyph != "") then {
    _map drawIcon [MP_OV_BLANK,_ink,_anchor,0,0,0,_glyph,0,((0.029 * mplus_overlayScale) min ((0.072 * mplus_overlayScale) / count _glyph)),"RobotoCondensedBold","center"];
};
if (_mod in [1,3] || {_role == "hq"}) then {
    private _base = _frame select ([3,3,3,12] select _side);
    [_base,[_base select 0,37]] call _line;
};
if (_mod in [2,3]) then {
    [[-13,-17],[-13,-34]] call _line;
    [[-13,-34],[13,-34]] call _line;
    [[13,-34],[13,-17]] call _line;
};
if (_level > 0) then {_map drawIcon [MP_OV_BLANK,_ink,[0,-25] call _at,0,0,0,["","Ø","•","••","•••","I","II","III","X"] select _level,0,_font,"RobotoCondensedBold","center"]};
if (_bearing != "") then {
    private _angle = parseNumber _bearing;
    private _tip = [53 * sin _angle,-53 * cos _angle] call _at;
    _map drawLine [[19 * sin _angle,-19 * cos _angle] call _at,_tip,_ink];
    {
        _map drawLine [_tip,[53 * sin _angle - 9 * sin _x,-53 * cos _angle + 9 * cos _x] call _at,_ink];
    } forEach [_angle - 30,_angle + 30];
};
[_map,[-22,0] call _at,_name,_ink,_draft,_boxes,"left",_font] call mplus_fnc_overlayLabel;
[_map,[22,0] call _at,_parent,_ink,_draft,_boxes,"right",_font] call mplus_fnc_overlayLabel;
[_map,[22,-23] call _at,["","(+)","(−)","(±)"] select _strength,_ink,_draft,_boxes,"right",_font] call mplus_fnc_overlayLabel;
if (_time != "-") then {[_map,[-22,-23] call _at,_time,_ink,_draft,_boxes,"left",_font] call mplus_fnc_overlayLabel};
