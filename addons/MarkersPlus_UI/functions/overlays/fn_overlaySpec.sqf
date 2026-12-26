#include "\markersplus_ui\script_component.hpp"
// Native marker properties plus a versioned, plain text descriptor.
params ["_display"];
private _kind = MP_OV_KINDS select lbCurSel (_display displayCtrl MP_OV_KIND);
private _name = trim ctrlText (_display displayCtrl MP_OV_NAME);
if (_name == "") then {_name = "..."};
private _time = toUpper ctrlText (_display displayCtrl MP_OV_TIME);
private _planned = lbCurSel (_display displayCtrl MP_OV_STATUS);
private _level = if (_kind in ["UNIT","BND"]) then {lbCurSel (_display displayCtrl MP_OV_LEVEL)} else {0};
private _colors = _display displayCtrl MP_OV_COLOR;
private _color = _colors lbData (lbCurSel _colors);
private _type = "mil_dot";
private _side = 0;
private _parent = "";
private _bearing = "";
private _mod = 0;
private _strength = 0;
private _key = switch (_kind) do {case "NOTE": {"ANN"}; case "UNIT": {"FR"}; default {"MAN"}};
if (_kind == "UNIT") then {
    _side = lbCurSel (_display displayCtrl MP_OV_SIDE);
    private _role = _display displayCtrl MP_OV_ROLE;
    _type = (["b_","o_","n_","b_"] select _side) + (_role lbData (lbCurSel _role));
    _color = ["ColorBLUFOR","ColorOPFOR","ColorIndependent","ColorYellow"] select _side;
    _key = ["FR","EN","INT","INT"] select _side;
    _parent = trim ctrlText (_display displayCtrl MP_OV_PARENT);
    _bearing = trim ctrlText (_display displayCtrl MP_OV_BEARING);
    _mod = lbCurSel (_display displayCtrl MP_OV_MOD);
    _strength = lbCurSel (_display displayCtrl MP_OV_STRENGTH);
};
private _target = lbCurSel (_display displayCtrl MP_OV_LAYER);
if (_target > 0) then {_key = mplus_layerKeys select (_target - 1)};
private _width = lbCurSel (_display displayCtrl MP_OV_WIDTH);
private _fill = if (_kind in ["OBJ","AO"]) then {lbCurSel (_display displayCtrl MP_OV_FILL)} else {0};
private _text = ["M+2",_kind,str _planned,str _level,_name,[_time,"-"] select (_time == ""),_key,str _side,"~" + _parent,str _mod,str _strength,"~" + _bearing,str _width,str _fill] joinString "|";
[_type,_color,_text]
