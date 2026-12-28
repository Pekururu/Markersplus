#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params [["_openOnly",false]];
private _display = call mplus_fnc_mapDisplay;
if (isNull _display || {isNull player}) exitWith {};
if (!isNull (_display displayCtrl MP_PANEL)) exitWith {if (!_openOnly) then {[_display] call mplus_fnc_closePanel}};
[_display] call mplus_fnc_closeOverlay;
[_display] call mplus_fnc_closeContacts;
[_display] call mplus_fnc_attachMap;
private _panel = _display ctrlCreate ["mplus_Panel",MP_PANEL];
[_panel,configFile >> "mplus_Panel"] call mplus_fnc_applyTerms;
_panel ctrlSetPosition [safeZoneX + safeZoneW - 0.29 * MP_UI_W,safeZoneY + safeZoneH * 0.18,0.24 * MP_UI_W,safeZoneH * 0.64];
_panel ctrlCommit 0;
[_panel controlsGroupCtrl MP_CONTROLS,"markers"] call mplus_fnc_controlsHint;
call mplus_fnc_updateMapGestures;
_display setVariable ["mplus_initializing",true];
_display setVariable ["mplus_placing",false];
_display setVariable ["mplus_selectedMarker",""];

private _options = +(missionNamespace getVariable ["mplus_lastOptions",[
    "mplus_aapoint","",missionNamespace getVariable ["mplus_defaultColor","ColorBlack"],
    missionNamespace getVariable ["mplus_defaultSize",1],0,1
]]);
_display setVariable ["mplus_selectedType",_options select 0];
(_panel controlsGroupCtrl MP_LABEL) ctrlSetText (_options select 1);
(_panel controlsGroupCtrl MP_SIZE) sliderSetPosition (_options select 3);
(_panel controlsGroupCtrl MP_DIRECTION) sliderSetPosition (_options select 4);

private _categories = _panel controlsGroupCtrl MP_CATEGORY;
{
    _x params ["_name","_class"];
    private _row = _categories lbAdd _name;
    _categories lbSetData [_row,_class];
} forEach [[localize "STR_mplus_ui_AllMarkers",""],[localize "STR_mplus_ui_Common","common"],[localize "STR_mplus_ui_Favorites","favorites"],[localize "STR_mplus_ui_Tasks","mplus_tasks"],[localize "STR_mplus_ui_Movement","mplus_movement"],[localize "STR_mplus_ui_Points","mplus_points"]];
// Start simple, unless the last used symbol is outside the common set.
_categories lbSetCurSel (parseNumber ((_options select 0) in MP_COMMON));

private _colors = _panel controlsGroupCtrl MP_COLOR;
private _colorIndex = 0;
{
    _x params ["_class","_name"];
    private _row = _colors lbAdd _name;
    _colors lbSetData [_row,_class];
    private _rgba = [_class] call mplus_fnc_markerColor;
    _colors lbSetPicture [_row,"#(argb,8,8,3)color(1,1,1,1)"];
    _colors lbSetPictureColor [_row,_rgba];
    _colors lbSetPictureColorSelected [_row,_rgba];
    if (_class == (_options select 2)) then {_colorIndex = _row};
} forEach (call mplus_fnc_markerColors);
_colors lbSetCurSel _colorIndex;

private _channels = _panel controlsGroupCtrl MP_CHANNEL;
private _default = missionNamespace getVariable ["mplus_defaultChannel",1];
private _values = [];
{
    _x params ["_name","_channel"];
    if ([_channel] call mplus_fnc_channelAvailable) then {
        private _row = _channels lbAdd _name;
        _channels lbSetValue [_row,_channel];
        _values pushBack _channel;
    };
} forEach [[(["STR_mplus_ui_LocalOnlyYou"] call mplus_fnc_text),-2],[(["STR_mplus_ui_Group"] call mplus_fnc_text),3],[(["STR_mplus_ui_Side"] call mplus_fnc_text),1],[(["STR_mplus_ui_Command"] call mplus_fnc_text),2],[(["STR_mplus_ui_Vehicle"] call mplus_fnc_text),4],[(["STR_mplus_ui_GlobalEveryone"] call mplus_fnc_text),0]];
// Prefer the last channel used, then the configured default, then Local.
private _channelIndex = _values find (missionNamespace getVariable ["mplus_lastChannel",_default]);
if (_channelIndex < 0) then {_channelIndex = (_values find _default) max 0};
_channels lbSetCurSel _channelIndex;
(_panel controlsGroupCtrl MP_KEEP) cbSetChecked (missionNamespace getVariable ["mplus_keepPlacing",false]);
_display setVariable ["mplus_initializing",false];
[_display] call mplus_fnc_filterMarkers;
[_display,""] call mplus_fnc_selectMarker;

private _map = _display displayCtrl 51;
private _handlers = [];
_handlers pushBack [_map,"Draw",_map ctrlAddEventHandler ["Draw",{_this call mplus_fnc_drawPreview}]];
_display setVariable ["mplus_mapHandlers",_handlers];
private _keyHandler = _display displayAddEventHandler ["KeyDown",{
    params ["_display","_key"];
    if (_key != 1) exitWith {false};
    if (_display getVariable ["mplus_placing",false]) then {
        [_display,false] call mplus_fnc_setPlacement;
    } else {[_display] call mplus_fnc_closePanel};
    true
}];
_display setVariable ["mplus_keyHandler",_keyHandler];
// A release over another control must end the gesture too. Defer cleanup so
// the map control's release handler can commit first, regardless of event order.
private _releaseHandler = _display displayAddEventHandler ["MouseButtonUp",{
    params ["_display","_button"];
    if (_button != 0) exitWith {false};
    private _down = _display getVariable ["mplus_mouseDown",[]];
    [{
        params ["_display","_down"];
        if (!isNull _display && {(_display getVariable ["mplus_mouseDown",[]]) isEqualTo _down}) then {
            _display setVariable ["mplus_mouseDown",[]];
        };
    },[_display,_down]] call CBA_fnc_execNextFrame;
    false
}];
_display setVariable ["mplus_releaseHandler",_releaseHandler];
ctrlSetFocus (_panel controlsGroupCtrl MP_SEARCH);
