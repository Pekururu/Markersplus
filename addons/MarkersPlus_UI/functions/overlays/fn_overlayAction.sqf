#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display","_action"];
private _panel = _display displayCtrl MP_OVERLAY;
if (isNull _panel) exitWith {};
private _hint = _display displayCtrl MP_OV_HINT;
private _points = _panel getVariable ["mplus_points",[]];
private _kind = MP_OV_KINDS select lbCurSel (_display displayCtrl MP_OV_KIND);
private _unit = _kind == "UNIT";
private _single = _kind in ["UNIT","NOTE"];
private _area = _kind in ["OBJ","AO"];
private _need = if (_single) then {1} else {[2,3] select _area};
if (_action != "delete") then {_panel setVariable ["mplus_confirm",nil]};
if (_action == "layers") exitWith {
    mplus_layers = [MP_OV_LINES,MP_OV_UNITS,MP_OV_NOTES] apply {cbChecked (_display displayCtrl _x)};
    [_display] call mplus_fnc_refreshOverlays;
};
if (_action == "now") exitWith {
    (_display displayCtrl MP_OV_TIME) ctrlSetText format ["%1:%2",[date select 3,2] call CBA_fnc_formatNumber,[date select 4,2] call CBA_fnc_formatNumber];
};
if (_action in ["center","delete"]) exitWith {
    private _list = _display displayCtrl MP_OV_LIST;
    private _marker = _list lbData (lbCurSel _list);
    if !(_marker in mplus_overlays && {_marker in allMapMarkers}) exitWith {};
    if (_action == "center") exitWith {
        private _map = _display displayCtrl 51;
        _map ctrlMapAnimAdd [0.25,ctrlMapScale _map,((mplus_overlays get _marker) select 1) select 0];
        ctrlMapAnimCommit _map;
    };
    if !([_marker] call mplus_fnc_ownsMapMarker) exitWith {_hint ctrlSetText localize "STR_mplus_ov_CannotDelete"};
    (_panel getVariable ["mplus_confirm",["",-10]]) params ["_target","_when"];
    if (_target != _marker || {diag_tickTime - _when >= 5}) exitWith {
        _panel setVariable ["mplus_confirm",[_marker,diag_tickTime]];
        _hint ctrlSetText localize "STR_mplus_ov_Confirm";
    };
    if ([_marker] call mplus_fnc_isLocalMarker) then {deleteMarkerLocal _marker} else {deleteMarker _marker};
    [_marker,true] call mplus_fnc_indexOverlay;
    [_marker] call mplus_fnc_untrackMarker;
    _hint ctrlSetText localize "STR_mplus_ov_Removed";
};
if (_action == "save") exitWith {
    if (count _points < _need) exitWith {};
    private _name = trim ctrlText (_display displayCtrl MP_OV_NAME);
    if (_name == "" || {_name find "|" >= 0}) exitWith {_hint ctrlSetText localize "STR_mplus_ov_Missing"};
    private _time = ctrlText (_display displayCtrl MP_OV_TIME);
    if (_time != "" && {!(_time regexMatch "^([01][0-9]|2[0-3]):[0-5][0-9]$")}) exitWith {_hint ctrlSetText localize "STR_mplus_ov_BadTime"};
    private _channels = _display displayCtrl MP_OV_CHANNEL;
    private _channel = _channels lbValue (lbCurSel _channels);
    ([_display] call mplus_fnc_overlaySpec) params ["_type","_color","_text"];
    if (!([_channel] call mplus_fnc_channelAvailable) || {!isClass (configFile >> "CfgMarkers" >> _type)} ||
        {!isClass (configFile >> "CfgMarkerColors" >> _color)}) exitWith {_hint ctrlSetText localize "STR_mplus_ov_Unavailable"};
    private _id = [_channel] call mplus_fnc_newMarkerName;
    private _pos = _points select 0;
    private _marker = if (_channel == -2) then {createMarkerLocal [_id,_pos]} else {createMarker [_id,_pos,_channel,player]};
    if (_marker == "") exitWith {_hint ctrlSetText localize "STR_mplus_ov_Error"};
    // One invisible native marker carries the complete graphic through channel replication and Saved Plans.
    _marker setMarkerAlphaLocal 0;
    _marker setMarkerTypeLocal _type;
    _marker setMarkerColorLocal _color;
    if (!_single) then {
        _marker setMarkerShapeLocal "POLYLINE";
        private _line = [];
        {_line append (_x select [0,2])} forEach _points;
        _marker setMarkerPolylineLocal _line;
    };
    if (_channel == -2) then {_marker setMarkerTextLocal _text} else {_marker setMarkerText _text};
    [_marker] call mplus_fnc_indexOverlay;
    private _layer = [MP_OV_LINES,MP_OV_UNITS,MP_OV_NOTES] select (if (_single) then {[2,1] select _unit} else {0});
    (_display displayCtrl _layer) cbSetChecked true;
    [_display,"layers"] call mplus_fnc_overlayAction;
    [_display,"reset"] call mplus_fnc_overlayAction;
    _hint ctrlSetText format [localize "STR_mplus_ov_Placed",_name];
};
if (_action == "kind") then {
    {(_display displayCtrl _x) ctrlEnable _unit} forEach [MP_OV_SIDE,MP_OV_ROLE];
    (_display displayCtrl MP_OV_LEVEL) ctrlEnable (_unit || {_kind == "BND"});
    (_display displayCtrl MP_OV_COLOR) ctrlEnable (!_unit);
    if (_single && {count _points > 1}) then {_points = []};
    _panel setVariable ["mplus_down",[]];
};
if (_action == "reset") then {_points = []};
if (_action == "undo" && {_points isNotEqualTo []}) then {_points deleteAt (count _points - 1)};
_panel setVariable ["mplus_points",_points];
(_display displayCtrl MP_OV_UNDO) ctrlEnable (_points isNotEqualTo []);
(_display displayCtrl MP_OV_RESET) ctrlEnable (_points isNotEqualTo []);
(_display displayCtrl MP_OV_SAVE) ctrlEnable (count _points >= _need);
(_display displayCtrl MP_OV_COUNT) ctrlSetText format [localize "STR_mplus_ov_Count",count _points];
_hint ctrlSetText ([localize "STR_mplus_ov_NeedPoint",localize "STR_mplus_ov_NeedLine",localize "STR_mplus_ov_NeedArea"] select (_need - 1));
