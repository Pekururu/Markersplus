#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_map"];
{
    if (mplus_layers select (_y select 7)) then {[_map,_y] call mplus_fnc_drawGraphic};
} forEach mplus_overlays;
private _display = ctrlParent _map;
private _panel = _display displayCtrl MP_OVERLAY;
if (isNull _panel || {!ctrlShown _panel}) exitWith {};
private _points = +(_panel getVariable ["mplus_points",[]]);
private _mouse = getMousePosition;
(ctrlPosition _panel) params ["_left","_top","_width","_height"];
private _over = (_mouse select 0) >= _left && {(_mouse select 0) <= _left + _width} && {(_mouse select 1) >= _top} && {(_mouse select 1) <= _top + _height};
private _kind = lbCurSel (_display displayCtrl MP_OV_KIND);
if (_kind < 0) exitWith {};
private _single = (MP_OV_KINDS select _kind) in ["UNIT","NOTE"];
if (!_over && {count _points < 64} && {!_single || {_points isEqualTo []}}) then {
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
    [_map,_graphic] call mplus_fnc_drawGraphic;
};
{
    _map drawIcon ["\a3\ui_f\data\map\markers\military\dot_ca.paa",[MP_PREVIEW,1],_x,9,9,0];
} forEach (_panel getVariable ["mplus_points",[]]);
