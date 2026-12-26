#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display","_active"];
private _panel = _display displayCtrl MP_PANEL;
if (isNull _panel) exitWith {};
private _status = _panel controlsGroupCtrl MP_STATUS;
if (_active && {(_display getVariable ["mplus_selectedMarker",""]) != ""}) then {
    [_display,""] call mplus_fnc_selectMarker;
};
if (_active) then {
    private _options = [_display] call mplus_fnc_readOptions;
    if (_options isEqualTo []) exitWith {_active = false; _status ctrlSetText localize "STR_mplus_ui_ChooseAMarkerAndSize"};
    if !([_options select 5] call mplus_fnc_channelAvailable) exitWith {_active = false; _status ctrlSetText localize "STR_mplus_ui_ThatSharingChannelIsUnavailable"};
    _status ctrlSetText localize "STR_mplus_ui_ClickPlacesHoldDragRotates";
} else {_status ctrlSetText localize "STR_mplus_ui_PlacementStoppedEscClosesThe"};
if (!_active) then {
    _display setVariable ["mplus_duplicateStyle",[]];
    (_panel controlsGroupCtrl MP_TITLE) ctrlSetText ([localize "STR_mplus_ui_Markers",localize "STR_mplus_ui_EditMarker"] select ((_display getVariable ["mplus_selectedMarker",""]) != ""));
};
_display setVariable ["mplus_placing",_active];
_display setVariable ["mplus_mouseDown",[]];
private _caption = if (_active) then {
    localize "STR_mplus_ui_CancelPlacement"
} else {
    if ((_display getVariable ["mplus_selectedMarker",""]) != "") then {localize "STR_mplus_ui_PlaceNewMarker"} else {localize "STR_mplus_ui_PlaceMarker"}
};
(_panel controlsGroupCtrl MP_PLACE) ctrlSetText _caption;
