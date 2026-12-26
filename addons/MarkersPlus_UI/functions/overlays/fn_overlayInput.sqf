#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_mode","_event"];
_event params ["_map","_button","_x","_y","_shift","_ctrl","_alt"];
private _display = ctrlParent _map;
private _panel = _display displayCtrl MP_OVERLAY;
private _mouse = [_x,_y];
private _down = _panel getVariable ["mplus_down",[]];
_panel setVariable ["mplus_down",[]];
if (_button != 0 || {_alt} || {[MP_OVERLAY,MP_OV_DETAILS] findIf {
    private _c = _display displayCtrl _x;
    (ctrlPosition _c) params ["_l","_t","_w","_h"];
    ctrlShown _c && {(_mouse select 0) >= _l && {(_mouse select 0) <= _l + _w} && {_y >= _t} && {_y <= _t + _h}}
} >= 0}) exitWith {false};
if (_mode == "double") exitWith {
    _display setVariable ["mplus_numberedDialogUntil",diag_tickTime + 0.25];
    call mplus_fnc_suppressMarkerDialog;
    true
};
private _points = _panel getVariable ["mplus_points",[]];
private _pos = _map ctrlMapScreenToWorld _mouse;
private _kind = MP_OV_KINDS select lbCurSel (_display displayCtrl MP_OV_KIND);
private _single = _kind in ["UNIT","NOTE"];
if (_mode == "down") exitWith {
    private _radius = _pos distance2D (_map ctrlMapScreenToWorld [_x + 10 * pixelW,_y]);
    private _index = _points findIf {_x distance2D _pos <= _radius};
    private _all = _shift && {_points isNotEqualTo []};
    _panel setVariable ["mplus_down",[_mouse,_index,_all,_ctrl]];
    _index >= 0 || _all || _ctrl
};
if (_down isEqualTo []) exitWith {false};
_down params ["_start","_index","_all","_remove"];
private _drag = _start distance2D _mouse >= .005 * MP_UI_W;
if (_drag && {_index == -1} && {!_all}) exitWith {false};
private _next = +_points;
if (_remove) then {
    if (_index >= 0) then {_next deleteAt _index};
} else {
    if (_single) then {_points = []; _down = [_start,-1,false]};
    if (_all && {!_drag} && {!_single} && {count _points > 1}) then {
        // Insert beside the closest segment, including the closing edge.
        private _best = 1e20;
        private _at = 1;
        private _edges = count _points - parseNumber !(_kind in ["AO","OBJ"]);
        for "_i" from 0 to (_edges - 1) do {
            private _a = _points select _i;
            private _ab = (_points select ((_i + 1) % count _points)) vectorDiff _a;
            private _t = (((_pos vectorDiff _a) vectorDotProduct _ab) / ((_ab vectorDotProduct _ab) max 0.001)) max 0 min 1;
            private _dist = _pos distance2D (_a vectorAdd (_ab vectorMultiply _t));
            if (_dist < _best) then {_best = _dist; _at = _i + 1};
        };
        _next insert [_at,[_pos]];
    } else {
        _next = [_map,_points,_down,_mouse,mplus_overlaySnap] call mplus_fnc_overlayDrag;
    };
};
if (count _next > 64) exitWith {(_display displayCtrl MP_OV_HINT) ctrlSetText localize "STR_mplus_ov_Limit"; true};
private _seen = [];
if (_next findIf {private _p = _x; private _duplicate = _seen findIf {_x distance2D _p < 0.1} >= 0; _seen pushBack _p; _duplicate} >= 0) exitWith {
    (_display displayCtrl MP_OV_HINT) ctrlSetText localize "STR_mplus_ov_Distinct"; true
};
[_panel,"change",_next] call mplus_fnc_overlayHistory;
[_display,"point"] call mplus_fnc_overlayAction;
true
