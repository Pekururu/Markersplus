#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display","_action",["_index",0]];
private _panel = _display displayCtrl MP_OVERLAY;
if (isNull _panel) exitWith {};
private _hint = _display displayCtrl MP_OV_HINT;
private _points = _panel getVariable ["mplus_points",[]];
private _kind = MP_OV_KINDS select lbCurSel (_display displayCtrl MP_OV_KIND);
private _edit = _panel getVariable ["mplus_edit",""];
private _unit = _kind == "UNIT";
private _single = _kind in ["UNIT","NOTE"];
private _area = _kind in ["OBJ","AO"];
private _need = if (_single) then {1} else {[2,3] select _area};
if (_action != "delete") then {_panel setVariable ["mplus_confirm",nil]};
if (_action == "type") exitWith {
    private _kinds = _display displayCtrl MP_OV_KIND;
    if (_edit == "" && {_index != lbCurSel _kinds}) then {_kinds lbSetCurSel _index};
};
if (_action == "legend") exitWith {
    private _legend = !(_panel getVariable ["mplus_legend",false]);
    _panel setVariable ["mplus_legend",_legend];
    (_display displayCtrl MP_OV_LEGEND) ctrlSetText ([localize "STR_mplus_ov_Legend",localize "STR_mplus_ov_LegendOff"] select _legend);
    [_display] call mplus_fnc_refreshOverlays;
};
if (_panel getVariable ["mplus_legend",false] && {_action in ["edit","copy","delete","center"]}) exitWith {};
if (_action in ["edit","copy"]) exitWith {[_display,_action == "copy"] call mplus_fnc_editOverlay};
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
    if ((mplus_layerPrefs getOrDefault [(mplus_overlays get _marker) select 8,[true,false]]) select 1) exitWith {_hint ctrlSetText localize "STR_mplus_ov_Locked"};
    (_panel getVariable ["mplus_confirm",["",-10]]) params ["_target","_when"];
    if (_target != _marker || {diag_tickTime - _when >= 5}) exitWith {
        _panel setVariable ["mplus_confirm",[_marker,diag_tickTime]];
        _hint ctrlSetText localize "STR_mplus_ov_Confirm";
    };
    if ([_marker] call mplus_fnc_isLocalMarker) then {deleteMarkerLocal _marker} else {deleteMarker _marker};
    [_marker,true] call mplus_fnc_indexOverlay;
    [_marker] call mplus_fnc_untrackMarker;
    if (_edit == _marker) then {[_display,"reset"] call mplus_fnc_overlayAction};
    _hint ctrlSetText localize "STR_mplus_ov_Removed";
};
if (_action == "save") exitWith {
    if (count _points < _need) exitWith {};
    private _name = trim ctrlText (_display displayCtrl MP_OV_NAME);
    if (_name find "|" >= 0) exitWith {_hint ctrlSetText localize "STR_mplus_ov_BadName"};
    if (_name == "" && {_kind == "NOTE"}) exitWith {_hint ctrlSetText localize "STR_mplus_ov_Missing"};
    // Names are optional. Number unnamed graphics so they can still be told apart.
    private _autoName = _name == "";
    if (_autoName) then {
        _name = str (1 + ({(_x select 0) == _kind} count (values mplus_overlays)));
        if (_unit) then {_name = localize "STR_mplus_ov_UNIT" + " " + _name};
        (_display displayCtrl MP_OV_NAME) ctrlSetText _name;
    };
    private _time = toUpper ctrlText (_display displayCtrl MP_OV_TIME);
    if (_time != "" && {!(_time regexMatch MP_OV_CLOCK || {_time regexMatch MP_OV_DTG})}) exitWith {_hint ctrlSetText localize "STR_mplus_ov_BadTime"};
    private _channels = _display displayCtrl MP_OV_CHANNEL;
    private _channel = _channels lbValue (lbCurSel _channels);
    ([_display] call mplus_fnc_overlaySpec) params ["_type","_color","_text"];
    if (!([_channel] call mplus_fnc_channelAvailable) || {!isClass (configFile >> "CfgMarkers" >> _type)} ||
        {!isClass (configFile >> "CfgMarkerColors" >> _color)}) exitWith {_hint ctrlSetText localize "STR_mplus_ov_Unavailable"};
    private _new = [_type,_color,_text,_points] call mplus_fnc_readOverlay;
    if (_new isEqualTo [] || {(_new select 9 select 2) != _name}) exitWith {_hint ctrlSetText localize "STR_mplus_ov_Invalid"};
    if (_area && {_new select 11 > 0} && {(_new select 12) isEqualTo []}) exitWith {_hint ctrlSetText localize "STR_mplus_ov_BadShape"};
    private _prefs = mplus_layerPrefs getOrDefault [_new select 8,[true,false]];
    if (_prefs select 1) exitWith {_hint ctrlSetText localize "STR_mplus_ov_Locked"};
    if (_edit != "" && {!(_edit in allMapMarkers) || {!([_edit] call mplus_fnc_ownsMapMarker)} ||
        {(mplus_overlays getOrDefault [_edit,[]]) isNotEqualTo (_panel getVariable ["mplus_original",[]])} ||
        {_channel != (if ([_edit] call mplus_fnc_isLocalMarker) then {-2} else {markerChannel _edit})}}) exitWith {_hint ctrlSetText localize "STR_mplus_ov_Changed"};
    if (_edit != "" && {(mplus_layerPrefs getOrDefault [(mplus_overlays get _edit) select 8,[true,false]]) select 1}) exitWith {_hint ctrlSetText localize "STR_mplus_ov_Locked"};
    private _pos = _points select 0;
    private _marker = _edit;
    if (_edit == "") then {
        private _id = [_channel] call mplus_fnc_newMarkerName;
        _marker = if (_channel == -2) then {createMarkerLocal [_id,_pos]} else {createMarker [_id,_pos,_channel,player]};
    } else {
        _marker setMarkerPosLocal _pos;
    };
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
    if (_autoName) then {(_display displayCtrl MP_OV_NAME) ctrlSetText ""};
    _hint ctrlSetText (if (_prefs select 0) then {format [localize "STR_mplus_ov_Placed",_name]} else {localize "STR_mplus_ov_LayerHidden"});
};
if (_action == "kind") then {
    // Show only the fields this type uses.
    {
        _x params ["_show","_ids"];
        {(_display displayCtrl _x) ctrlShow _show} forEach _ids;
    } forEach [
        [_unit,[MP_OV_SIDE,MP_OV_SIDE_TITLE,MP_OV_ROLE,MP_OV_ROLE_TITLE,MP_OV_PARENT,MP_OV_PARENT_TITLE,MP_OV_MOD,MP_OV_MOD_TITLE,
            MP_OV_STRENGTH,MP_OV_STRENGTH_TITLE,MP_OV_BEARING,MP_OV_BEARING_TITLE]],
        [_unit || {_kind == "BND"},[MP_OV_LEVEL,MP_OV_LEVEL_TITLE]],
        [!_unit,[MP_OV_COLOR,MP_OV_COLOR_TITLE]],
        [!_single,[MP_OV_WIDTH,MP_OV_WIDTH_TITLE]],
        [_area,[MP_OV_FILL,MP_OV_FILL_TITLE]]
    ];
    (_display displayCtrl MP_OV_NAME_TITLE) ctrlSetText (if (_kind == "NOTE") then {localize "STR_mplus_ov_NoteText"} else {(["STR_mplus_ov_Name"] call mplus_fnc_text)});
    if (_single) then {_points = [_panel,"reset"] call mplus_fnc_overlayHistory};
    _panel setVariable ["mplus_down",[]];
};
if (_action in ["reset","undo","redo"]) then {_points = [_panel,_action] call mplus_fnc_overlayHistory};
if (_action == "reset") then {
    _edit = "";
    // Do not carry a loaded graphic's settings, some of them out of sight, into the next one.
    if (_panel getVariable ["mplus_loaded",false]) then {
        _panel setVariable ["mplus_loaded",nil];
        {(_display displayCtrl _x) ctrlSetText ""} forEach [MP_OV_NAME,MP_OV_TIME,MP_OV_PARENT,MP_OV_BEARING];
        {(_display displayCtrl _x) lbSetCurSel 0} forEach [MP_OV_STATUS,MP_OV_LEVEL,MP_OV_MOD,MP_OV_STRENGTH,MP_OV_FILL,MP_OV_LAYER];
        (_display displayCtrl MP_OV_WIDTH) lbSetCurSel 1;
    };
    _panel setVariable ["mplus_edit",nil];
    _panel setVariable ["mplus_original",nil];
    _panel setVariable ["mplus_down",[]];
    (_display displayCtrl MP_OV_SAVE) ctrlSetText localize "STR_mplus_ov_Save";
    (_display displayCtrl MP_OV_RESET) ctrlSetText localize "STR_mplus_ov_Reset";
    {(_display displayCtrl _x) ctrlEnable true} forEach [MP_OV_KIND,MP_OV_CHANNEL];
};
(_display displayCtrl MP_OV_UNDO) ctrlEnable ((_panel getVariable ["mplus_undo",[]]) isNotEqualTo []);
(_display displayCtrl MP_OV_REDO) ctrlEnable ((_panel getVariable ["mplus_redo",[]]) isNotEqualTo []);
(_display displayCtrl MP_OV_RESET) ctrlEnable (_edit != "" || {_points isNotEqualTo []} || {(_panel getVariable ["mplus_redo",[]]) isNotEqualTo []});
(_display displayCtrl MP_OV_SAVE) ctrlEnable (count _points >= _need);
(_display displayCtrl MP_OV_COUNT) ctrlSetText format [localize "STR_mplus_ov_Count",count _points];
{
    private _button = _display displayCtrl (MP_OV_TYPE_PL + _forEachIndex);
    private _selected = _x == _kind;
    _button ctrlEnable (_selected || {_edit == ""});
    _button ctrlSetBackgroundColor ([[MP_SLOT,1],[MP_SELECTED,1]] select _selected);
} forEach MP_OV_KINDS;
// Always say what to do next.
private _left = _need - count _points;
_hint ctrlSetText (switch (true) do {
    case (_left > 0 && {_single}): {localize "STR_mplus_ov_NeedPoint"};
    case (_left > 0): {format [localize "STR_mplus_ov_NeedLine",_left]};
    case (_edit != "" && {_single}): {localize "STR_mplus_ov_EditPoint"};
    case (_edit != ""): {localize "STR_mplus_ov_Help"};
    case (_single): {localize "STR_mplus_ov_ReadyPoint"};
    default {localize "STR_mplus_ov_ReadyLine"};
});
