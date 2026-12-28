#include "\markersplus_ui\script_component.hpp"
// One screen-space occupancy list per map draw. Keep symbols even when text overlaps.
params ["_map","_pos","_text","_color","_draft","_boxes",["_align","center"],["_size",0.045]];
if (_text == "" || {mplus_overlayLabels == 2 && {!_draft}}) exitWith {};
if (!_draft && {mplus_overlayLabels == 0}) then {
    private _screen = _map ctrlMapWorldToScreen _pos;
    private _w = 0.14 * count _text * _size * pixelW / pixelH;
    private _cx = (_screen select 0) + (switch (_align) do {case "left": {-_w}; case "right": {_w}; default {0}});
    private _cy = _screen select 1;
    if (ctrlMapScale _map > 0.65 || {_boxes findIf {abs (_cx - (_x select 0)) < _w + (_x select 2) && {abs (_cy - (_x select 1)) < 0.5 * _size}} >= 0}) exitWith {_text = ""};
    _boxes pushBack [_cx,_cy,_w];
};
if (_text != "") then {_map drawIcon [MP_OV_BLANK,_color,_pos,0,0,0,_text,0,_size,"RobotoCondensedBold",_align]};
