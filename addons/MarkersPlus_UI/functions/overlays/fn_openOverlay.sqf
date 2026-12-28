#include "\markersplus_ui\script_component.hpp"
disableSerialization;
private _display = call mplus_fnc_mapDisplay;
if (isNull _display || {isNull player} || {dialog}) exitWith {};
if (!isNull (_display displayCtrl MP_OVERLAY)) exitWith {[_display] call mplus_fnc_closeOverlay};
private _library = _display displayCtrl MP_PANEL;
private _phaseLine = !isNull _library && {(_display getVariable ["mplus_selectedType",""]) == "mplus_phaseline"};
private _label = if (_phaseLine) then {ctrlText (_library controlsGroupCtrl MP_LABEL)} else {""};
[_display] call mplus_fnc_closePanel;
[_display] call mplus_fnc_closeContacts;
[_display] call mplus_fnc_attachMap;
private _panel = _display ctrlCreate ["mplus_OverlayPanel",MP_OVERLAY];
[_panel,configFile >> "mplus_OverlayPanel"] call mplus_fnc_applyTerms;
_panel ctrlSetPosition [safeZoneX + safeZoneW - .325 * MP_UI_W,safeZoneY + .14 * safeZoneH,.275 * MP_UI_W,.72 * safeZoneH];
_panel ctrlCommit 0;
private _details = _display ctrlCreate ["mplus_OverlayDetails",MP_OV_DETAILS];
[_details,configFile >> "mplus_OverlayDetails"] call mplus_fnc_applyTerms;
_details ctrlSetPosition [safeZoneX + safeZoneW - .58 * MP_UI_W,safeZoneY + .14 * safeZoneH,.245 * MP_UI_W,.72 * safeZoneH];
_details ctrlCommit 0;
_details ctrlShow false;
(_display displayCtrl MP_OV_KIND) ctrlShow false;
[_display,"init"] call mplus_fnc_overlayOptions;
private _fill = {
    params ["_id","_labels"];
    private _ctrl = _display displayCtrl _id;
    {_ctrl lbAdd _x} forEach _labels;
    _ctrl lbSetCurSel 0;
};
[MP_OV_STATUS,[(["STR_mplus_ov_Present"] call mplus_fnc_text),localize "STR_mplus_ov_Planned"]] call _fill;
[MP_OV_SIDE,[localize "STR_mplus_ov_Friendly",(["STR_mplus_ov_Hostile"] call mplus_fnc_text),localize "STR_mplus_ov_Neutral",localize "STR_mplus_ov_Unknown"]] call _fill;
[MP_OV_LEVEL,[localize "STR_mplus_ov_None",localize "STR_mplus_ov_Team",localize "STR_mplus_ov_Squad",localize "STR_mplus_ov_Section",localize "STR_mplus_ov_Platoon",localize "STR_mplus_ov_Company",localize "STR_mplus_ov_Battalion",localize "STR_mplus_ov_Regiment",localize "STR_mplus_ov_Brigade"]] call _fill;
private _role = _display displayCtrl MP_OV_ROLE;
private _seen = [];
{
    private _suffix = _x select 3;
    if !(_suffix in _seen) then {
        _seen pushBack _suffix;
        private _row = _role lbAdd (_x select 1);
        _role lbSetData [_row,_suffix];
    };
} forEach (call mplus_fnc_contactTypes);
_role lbSetCurSel 1;
private _colors = _display displayCtrl MP_OV_COLOR;
{
    _x params ["_class","_name"];
    private _row = _colors lbAdd _name;
    _colors lbSetData [_row,_class];
    if (_class == "ColorBlack") then {_colors lbSetCurSel _row};
} forEach (call mplus_fnc_markerColors);
private _channels = _display displayCtrl MP_OV_CHANNEL;
{
    _x params ["_label","_channel"];
    if ([_channel] call mplus_fnc_channelAvailable) then {
        private _row = _channels lbAdd _label;
        _channels lbSetValue [_row,_channel];
    };
} forEach [[(["STR_mplus_ui_LocalOnlyYou"] call mplus_fnc_text),-2],[(["STR_mplus_ui_Group"] call mplus_fnc_text),3],[(["STR_mplus_ui_Side"] call mplus_fnc_text),1],[(["STR_mplus_ui_Command"] call mplus_fnc_text),2],[(["STR_mplus_ui_Vehicle"] call mplus_fnc_text),4],[(["STR_mplus_ui_GlobalEveryone"] call mplus_fnc_text),0]];
_channels lbSetCurSel 0;
{(_display displayCtrl _x) cbSetChecked (mplus_layers select _forEachIndex)} forEach [MP_OV_LINES,MP_OV_UNITS,MP_OV_NOTES];
[MP_OV_KIND,[(["STR_mplus_ov_PL"] call mplus_fnc_text),localize "STR_mplus_ov_BND",(["STR_mplus_ov_AXIS"] call mplus_fnc_text),localize "STR_mplus_ov_OBJ",(["STR_mplus_ov_AO"] call mplus_fnc_text),localize "STR_mplus_ov_UNIT",(["STR_mplus_ov_NOTE"] call mplus_fnc_text)]] call _fill;
[_display,"kind"] call mplus_fnc_overlayAction;
[_display] call mplus_fnc_refreshOverlays;
call mplus_fnc_updateMapGestures;
(_display displayCtrl MP_OV_NAME) ctrlSetText _label;
ctrlSetFocus (_display displayCtrl MP_OV_NAME);
