#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display"];
private _list = _display displayCtrl MP_OV_LIST;
if (isNull _list) exitWith {};
[_display,"sync"] call mplus_fnc_overlayOptions;
private _selected = _list lbData (lbCurSel _list);
lbClear _list;
private _rows = [];
private _legend = (_display displayCtrl MP_OVERLAY) getVariable ["mplus_legend",false];
private _counts = createHashMap;
private _kinds = _display displayCtrl MP_OV_KIND;
private _sides = _display displayCtrl MP_OV_SIDE;
{
    private _key = _y select 8;
    if (mplus_layers select (_y select 7) && {(mplus_layerPrefs getOrDefault [_key,[true]]) select 0}) then {
        private _layer = mplus_layerNames select (mplus_layerKeys find _key);
        if (_legend) then {
            private _type = _kinds lbText (MP_OV_KINDS find (_y select 0));
            if ((_y select 0) == "UNIT") then {
                (_y select 9) params ["_side","_role"];
                _type = (_sides lbText _side) + " " + (mplus_unitRoles get _role);
            };
            if (_y select 4) then {_type = _type + " (" + localize "STR_mplus_ov_Planned" + ")"};
            private _label = _layer + " / " + _type;
            _counts set [_label,(_counts getOrDefault [_label,0]) + 1];
        } else {
            _rows pushBack [format ["%1  ·  %2",_layer,_y select 2],_x];
        };
    };
} forEach mplus_overlays;
{_rows pushBack [format ["%1  ×%2",_x,_y],""]} forEach _counts;
_rows sort true;
{
    _x params ["_label","_marker"];
    private _row = _list lbAdd _label;
    _list lbSetData [_row,_marker];
    if (!_legend && {_marker == _selected}) then {_list lbSetCurSel _row};
} forEach _rows;
if (lbCurSel _list < 0 && {_rows isNotEqualTo []}) then {_list lbSetCurSel 0};
{(_display displayCtrl _x) ctrlEnable (!_legend && {_rows isNotEqualTo []})} forEach [MP_OV_CENTER,MP_OV_DELETE,MP_OV_EDIT,MP_OV_COPY];
