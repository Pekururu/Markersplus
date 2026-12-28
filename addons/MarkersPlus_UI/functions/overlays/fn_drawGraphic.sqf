#include "\markersplus_ui\script_component.hpp"
// Points stay in world space. Label offsets and dashes stay in screen pixels.
params ["_map","_graphic","_opacity","_draft","_boxes"];
_graphic params ["_kind","_points","_label","_rgba","_planned","_level","_icon","_layer","","_unit","_width","_alpha","_triangles"];
_rgba = if (mplus_overlayMono) then {[0.04,0.04,0.04,1]} else {+_rgba};
_rgba set [3,(_rgba select 3) * _opacity];
if (_layer == 1) exitWith {[_map,_points select 0,_unit,_rgba,_planned,_level,_draft,_boxes] call mplus_fnc_drawUnit};
if (_alpha > 0 && {_triangles isNotEqualTo []}) then {
    private _fill = +_rgba;
    _fill set [3,_alpha * _opacity];
    _map drawTriangle [_triangles,_fill,"#(rgb,1,1,1)color(1,1,1,1)"];
};
// Arma 2.18 added the optional drawLine width.
private _stroke = [_rgba];
if (productVersion select 2 >= 218) then {_stroke pushBack _width};
private _first = _points select 0;
private _last = _points select -1;
private _area = _kind in ["OBJ","AO"];
private _anchor = _first;
private _offset = {
    params ["_pos","_pixels"];
    private _screen = _map ctrlMapWorldToScreen _pos;
    _map ctrlMapScreenToWorld [_screen select 0,(_screen select 1) - _pixels * pixelH]
};
if (_layer == 0) then {
    private _count = count _points;
    private _edges = _count - 1;
    if (_area && {_count >= 3}) then {
        _edges = _count;
        private _center = [0,0,0];
        {_center = _center vectorAdd [_x select 0,_x select 1,0]} forEach _points;
        _anchor = _center vectorMultiply (1 / _count);
    };
    for "_i" from 0 to (_edges - 1) do {
        private _a = _points select _i;
        private _b = _points select ((_i + 1) % _count);
        if (_planned) then {
            private _start = _map ctrlMapWorldToScreen _a;
            private _end = _map ctrlMapWorldToScreen _b;
            private _length = [((_end select 0) - (_start select 0)) / pixelW,((_end select 1) - (_start select 1)) / pixelH] distance2D [0,0];
            private _steps = (ceil (_length / 18) max 1) min 64;
            private _step = (_b vectorDiff _a) vectorMultiply (1 / _steps);
            for "_j" from 0 to (_steps - 1) do {
                _map drawLine ([_a vectorAdd (_step vectorMultiply _j),_a vectorAdd (_step vectorMultiply (_j + 0.65))] + _stroke);
            };
        } else {
            _map drawLine ([_a,_b] + _stroke);
        };
        if (_kind == "AXIS" && {_i == _edges - 1}) then {
            private _tip = _map ctrlMapWorldToScreen _b;
            private _angle = _a getDir _b;
            {
                private _wing = _map ctrlMapScreenToWorld [(_tip select 0) - 14 * pixelW * sin _x,(_tip select 1) + 14 * pixelH * cos _x];
                _map drawLine ([_b,_wing] + _stroke);
            } forEach [_angle - 30,_angle + 30];
        };
    };
    if (!_area) then {
        _anchor = [_first,12] call _offset;
        if (_count > 1) then {[_map,[_last,12] call _offset,_label,_rgba,_draft,_boxes,"center",0.045 * mplus_overlayScale] call mplus_fnc_overlayLabel};
    };
};
if (_layer == 2) then {_map drawIcon [_icon,_rgba,_anchor,24 * mplus_overlayScale,24 * mplus_overlayScale,0]; _anchor = [_anchor,14] call _offset};
[_map,_anchor,_label,_rgba,_draft,_boxes,"center",0.045 * mplus_overlayScale] call mplus_fnc_overlayLabel;
if (_level > 0) then {
    private _a = _points select floor ((count _points - 1) / 2);
    private _b = _points select floor (count _points / 2);
    private _pos = [(_a vectorAdd _b) vectorMultiply 0.5,10] call _offset;
    _map drawIcon [MP_OV_BLANK,_rgba,_pos,0,0,0,["","Ø","•","••","•••","I","II","III","X"] select _level,0,0.045,"RobotoCondensedBold","center"];
};
