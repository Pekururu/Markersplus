#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display"];
private _list = _display displayCtrl MP_OV_LIST;
if (isNull _list) exitWith {};
private _selected = _list lbData (lbCurSel _list);
lbClear _list;
private _rows = [];
{
    if (mplus_layers select (_y select 7)) then {_rows pushBack [_y select 2,_x]};
} forEach mplus_overlays;
_rows sort true;
{
    _x params ["_label","_marker"];
    private _row = _list lbAdd _label;
    _list lbSetData [_row,_marker];
    if (_marker == _selected) then {_list lbSetCurSel _row};
} forEach _rows;
if (lbCurSel _list < 0 && {_rows isNotEqualTo []}) then {_list lbSetCurSel 0};
{(_display displayCtrl _x) ctrlEnable (_rows isNotEqualTo [])} forEach [MP_OV_CENTER,MP_OV_DELETE];
