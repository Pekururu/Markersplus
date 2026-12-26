#include "\markersplus_ui\script_component.hpp"
// Native marker properties plus a versioned, plain text descriptor.
params ["_display"];
private _kind = MP_OV_KINDS select lbCurSel (_display displayCtrl MP_OV_KIND);
private _name = trim ctrlText (_display displayCtrl MP_OV_NAME);
if (_name == "") then {_name = "..."};
private _time = ctrlText (_display displayCtrl MP_OV_TIME);
private _planned = lbCurSel (_display displayCtrl MP_OV_STATUS);
private _level = if (_kind in ["UNIT","BND"]) then {lbCurSel (_display displayCtrl MP_OV_LEVEL)} else {0};
private _colors = _display displayCtrl MP_OV_COLOR;
private _color = _colors lbData (lbCurSel _colors);
private _type = "mil_dot";
if (_kind == "UNIT") then {
    private _side = lbCurSel (_display displayCtrl MP_OV_SIDE);
    private _role = _display displayCtrl MP_OV_ROLE;
    _type = (["b_","o_","n_"] select _side) + (_role lbData (lbCurSel _role));
    _color = ["ColorBLUFOR","ColorOPFOR","ColorIndependent"] select _side;
};
private _text = ["M+1",_kind,str _planned,str _level,_name,[_time,"-"] select (_time == "")] joinString "|";
[_type,_color,_text]
