#include "\markersplus_ui\script_component.hpp"
params ["_mode","_event"];
_event params ["_map","_button","_x","_y","_shift","_ctrl","_alt"];
private _display = ctrlParent _map;
private _panel = _display displayCtrl MP_OVERLAY;
(ctrlPosition _panel) params ["_left","_top","_width","_height"];
if (_button != 0 || {_shift || _ctrl || _alt} || {_x >= _left && {_x <= _left + _width} && {_y >= _top} && {_y <= _top + _height}}) exitWith {
    _panel setVariable ["mplus_down",[]];
    false
};
if (_mode == "down") exitWith {_panel setVariable ["mplus_down",[_x,_y]]; false};
private _down = _panel getVariable ["mplus_down",[]];
_panel setVariable ["mplus_down",[]];
if (_mode == "double") exitWith {
    _display setVariable ["mplus_numberedDialogUntil",diag_tickTime + 0.25];
    call mplus_fnc_suppressMarkerDialog;
    true
};
if (_down isEqualTo [] || {_down distance2D [_x,_y] >= .008 * MP_UI_W}) exitWith {false};
private _pos = _map ctrlMapScreenToWorld [_x,_y];
private _points = _panel getVariable ["mplus_points",[]];
private _kind = MP_OV_KINDS select lbCurSel (_display displayCtrl MP_OV_KIND);
if (_kind in ["UNIT","NOTE"]) then {_points = []};
if (count _points >= 64) exitWith {(_display displayCtrl MP_OV_HINT) ctrlSetText localize "STR_mplus_ov_Limit"; true};
if (_points findIf {_x distance2D _pos < 0.1} >= 0) exitWith {(_display displayCtrl MP_OV_HINT) ctrlSetText localize "STR_mplus_ov_Distinct"; true};
_points pushBack _pos;
_panel setVariable ["mplus_points",_points];
[_display,"point"] call mplus_fnc_overlayAction;
true
