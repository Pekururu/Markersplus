#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_map"];
private _boxes = [];
private _display = ctrlParent _map;
private _panel = _display displayCtrl MP_OVERLAY;
if (isNull _panel && {count mplus_overlays == 0}) exitWith {};
// Reject offscreen geometry before projecting dashes and unit frames.
private _nw = _map ctrlMapScreenToWorld [safeZoneX - 0.15 * safeZoneW,safeZoneY - 0.1 * safeZoneH];
private _se = _map ctrlMapScreenToWorld [safeZoneX + 1.15 * safeZoneW,safeZoneY + 1.1 * safeZoneH];
private _edit = if (isNull _panel) then {""} else {_panel getVariable ["mplus_edit",""]};
{
    if (_x != _edit && {mplus_layers select (_y select 7)}) then {
        (_y select 13) params ["_west","_south","_east","_north"];
        if (_west > (_se select 0) || {_east < (_nw select 0)} || {_north < (_se select 1)} || {_south > (_nw select 1)}) then {continue};
        private _prefs = mplus_layerPrefs getOrDefault [_y select 8,[true,false,1]];
        if (_prefs select 0) then {[_map,_y,_prefs select 2,false,_boxes] call mplus_fnc_drawGraphic};
    };
} forEach mplus_overlays;
if (isNull _panel || {!ctrlShown _panel}) exitWith {};
private _points = +(_panel getVariable ["mplus_points",[]]);
private _mouse = getMousePosition;
private _over = [MP_OVERLAY,MP_OV_DETAILS] findIf {
    private _c = _display displayCtrl _x;
    (ctrlPosition _c) params ["_l","_t","_w","_h"];
    ctrlShown _c && {(_mouse select 0) >= _l && {(_mouse select 0) <= _l + _w} && {(_mouse select 1) >= _t} && {(_mouse select 1) <= _t + _h}}
} >= 0;
private _kind = lbCurSel (_display displayCtrl MP_OV_KIND);
if (_kind < 0) exitWith {};
private _single = (MP_OV_KINDS select _kind) in ["UNIT","NOTE"];
private _down = _panel getVariable ["mplus_down",[]];
private _drag = _down isNotEqualTo [] && {(_down select 1) >= 0 || {_down select 2}} && {!(_down select 3)};
if (_drag && {!_over}) then {_points = [_map,_points,_down,_mouse,mplus_overlaySnap] call mplus_fnc_overlayDrag};
if (!_over && {!_drag} && {_edit == ""} && {count _points < 64} && {!_single || {_points isEqualTo []}}) then {
    _points pushBack (_map ctrlMapScreenToWorld _mouse);
};
if (_points isEqualTo []) exitWith {};
private _spec = [_display] call mplus_fnc_overlaySpec;
if (_spec isNotEqualTo (_panel getVariable ["mplus_lastSpec",[]])) then {
    _panel setVariable ["mplus_lastSpec",_spec];
    private _preview = (_spec + [[_points select 0],true]) call mplus_fnc_readOverlay;
    _panel setVariable ["mplus_preview",_preview];
};
private _graphic = _panel getVariable ["mplus_preview",[]];
if (_graphic isNotEqualTo []) then {
    _graphic set [1,_points];
    [_map,_graphic,1,true,_boxes] call mplus_fnc_drawGraphic;
};
{
    _map drawIcon ["\a3\ui_f\data\map\markers\military\dot_ca.paa",[MP_PREVIEW,1],_x,9,9,0];
} forEach (_panel getVariable ["mplus_points",[]]);
