#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display","_copy"];
private _panel = _display displayCtrl MP_OVERLAY;
private _hint = _display displayCtrl MP_OV_HINT;
private _list = _display displayCtrl MP_OV_LIST;
private _marker = _list lbData (lbCurSel _list);
if !(_marker in mplus_overlays && {_marker in allMapMarkers}) exitWith {_hint ctrlSetText localize "STR_mplus_ov_Empty"};
private _graphic = mplus_overlays get _marker;
_graphic params ["_kind","_points","","","_planned","_level","","","_key","_details","_width","_alpha"];
_details params ["_side","_role","_name","_parent","_mod","_strength","_bearing","_time"];
if (!_copy && {!([_marker] call mplus_fnc_ownsMapMarker)}) exitWith {_hint ctrlSetText localize "STR_mplus_ov_NoEdit"};
if (!_copy && {(mplus_layerPrefs getOrDefault [_key,[true,false]]) select 1}) exitWith {_hint ctrlSetText localize "STR_mplus_ov_Locked"};
private _channel = if (_copy || {[_marker] call mplus_fnc_isLocalMarker}) then {-2} else {markerChannel _marker};
private _channels = _display displayCtrl MP_OV_CHANNEL;
private _row = -1;
for "_i" from 0 to (lbSize _channels - 1) do {if (_channels lbValue _i == _channel) then {_row = _i}};
if (_row < 0) exitWith {_hint ctrlSetText localize "STR_mplus_ov_Unavailable"};
[_display,"reset"] call mplus_fnc_overlayAction;
_panel setVariable ["mplus_loaded",true];
_channels lbSetCurSel _row;
_channels ctrlEnable _copy;
(_display displayCtrl MP_OV_KIND) lbSetCurSel (MP_OV_KINDS find _kind);
(_display displayCtrl MP_OV_KIND) ctrlEnable _copy;
(_display displayCtrl MP_OV_NAME) ctrlSetText _name;
(_display displayCtrl MP_OV_TIME) ctrlSetText (["",_time] select (_time != "-"));
(_display displayCtrl MP_OV_PARENT) ctrlSetText _parent;
(_display displayCtrl MP_OV_BEARING) ctrlSetText _bearing;
{
    _x params ["_id","_index"];
    (_display displayCtrl _id) lbSetCurSel _index;
} forEach [[MP_OV_SIDE,_side],[MP_OV_LEVEL,_level],[MP_OV_MOD,_mod],[MP_OV_STRENGTH,_strength],[MP_OV_STATUS,[0,1] select _planned],
    [MP_OV_WIDTH,(_width - 3) / 2],[MP_OV_FILL,[0,0.10,0.20,0.35] find _alpha],[MP_OV_LAYER,1 + (mplus_layerKeys find _key)]];
private _combo = _display displayCtrl ([MP_OV_COLOR,MP_OV_ROLE] select (_kind == "UNIT"));
private _value = if (_kind == "UNIT") then {_role} else {toLower markerColor _marker};
for "_i" from 0 to (lbSize _combo - 1) do {
    if (toLower (_combo lbData _i) == _value) exitWith {_combo lbSetCurSel _i};
};
if (!_copy) then {
    _panel setVariable ["mplus_edit",_marker];
    _panel setVariable ["mplus_original",+_graphic];
    (_display displayCtrl MP_OV_SAVE) ctrlSetText localize "STR_mplus_ov_Apply";
    (_display displayCtrl MP_OV_RESET) ctrlSetText localize "STR_mplus_ov_Cancel";
};
_panel setVariable ["mplus_points",+_points];
[_display,"point"] call mplus_fnc_overlayAction;
_hint ctrlSetText (if (_copy) then {localize "STR_mplus_ov_Copied"} else {format [localize "STR_mplus_ov_Editing",_name]});
