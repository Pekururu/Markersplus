#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display",["_marker",""],["_duplicate",false]];
private _panel = _display displayCtrl MP_PANEL;
if (isNull _panel) exitWith {};
if (_marker != "" && {!([_marker] call mplus_fnc_canEditMarker)}) exitWith {};
[_display] call mplus_fnc_syncEdits;
private _channels = _panel controlsGroupCtrl MP_CHANNEL;
private _editing = _marker != "";
private _wasEditing = (_display getVariable ["mplus_selectedMarker",""]) != "";
// Only the first selection replaces the placement channel. Duplicates copy the source channel.
if (_editing && {!_wasEditing}) then {
    private _row = lbCurSel _channels;
    _channels setVariable ["mplus_placementRow",_row];
    missionNamespace setVariable ["mplus_lastChannel",_channels lbValue _row];
};
if (!_editing && {_wasEditing} && {!_duplicate}) then {
    _channels lbSetCurSel (_channels getVariable ["mplus_placementRow",0]);
};
_display setVariable ["mplus_selectedMarker",_marker];
_display setVariable ["mplus_editInputs",[]];
[_display,false] call mplus_fnc_setPlacement;
(_panel controlsGroupCtrl MP_TITLE) ctrlSetText ([localize "STR_mplus_ui_Markers",localize "STR_mplus_ui_EditMarker"] select _editing);
{
    (_panel controlsGroupCtrl _x) ctrlEnable _editing;
    (_panel controlsGroupCtrl _x) ctrlShow _editing;
} forEach [MP_DELETE,MP_NEW];
_channels ctrlEnable (!_editing);
[_display] call mplus_fnc_layoutPanel;
if (!_editing) exitWith {
    (_panel controlsGroupCtrl MP_STATUS) ctrlSetText localize "STR_mplus_ui_ChooseASymbolThenClick";
};
// Clear filters so the existing symbol is always present in the grid.
_display setVariable ["mplus_initializing",true];
(_panel controlsGroupCtrl MP_SEARCH) ctrlSetText "";
(_panel controlsGroupCtrl MP_CATEGORY) lbSetCurSel 0;
_display setVariable ["mplus_selectedType",markerType _marker];
(_panel controlsGroupCtrl MP_LABEL) ctrlSetText (markerText _marker);
(_panel controlsGroupCtrl MP_SIZE) sliderSetPosition ((markerSize _marker) select 0);
(_panel controlsGroupCtrl MP_DIRECTION) sliderSetPosition (markerDir _marker);
private _colors = _panel controlsGroupCtrl MP_COLOR;
private _colorRow = -1;
for "_i" from 0 to (lbSize _colors - 1) do {
    if (_colors lbData _i == markerColor _marker) then {_colorRow = _i};
};
if (_colorRow < 0) then {
    _colorRow = _colors lbAdd (markerColor _marker);
    _colors lbSetData [_colorRow,markerColor _marker];
};
_colors lbSetCurSel _colorRow;
private _channel = [_marker] call mplus_fnc_markerChannel;
private _channelRow = -1;
for "_i" from 0 to (lbSize _channels - 1) do {
    if (_channels lbValue _i == _channel) then {_channelRow = _i};
};
if (_channelRow < 0) then {
    _channelRow = _channels lbAdd format [localize "STR_mplus_ui_ChannelUnavailable",_channel];
    _channels lbSetValue [_channelRow,_channel];
};
_channels lbSetCurSel _channelRow;
_display setVariable ["mplus_initializing",false];
[_display] call mplus_fnc_filterMarkers;
[_display] call mplus_fnc_liveEdit;
(_panel controlsGroupCtrl MP_STATUS) ctrlSetText localize "STR_mplus_ui_EditsSaveAutomaticallyAltDrag";
