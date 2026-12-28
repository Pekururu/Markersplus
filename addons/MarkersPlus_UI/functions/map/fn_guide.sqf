#include "\markersplus_ui\script_component.hpp"
// Start here: choose a goal and open its tool.
disableSerialization;
params [["_action","toggle"]];
private _display = call mplus_fnc_mapDisplay;
if (isNull _display || {isNull player}) exitWith {};
private _panel = _display displayCtrl MP_GUIDE;
private _open = !isNull _panel && {ctrlShown _panel};
if (_open) then {
    // Its own button may be running this. Delete the panel on the next frame.
    _panel ctrlShow false;
    [{
        params ["_panel"];
        if (!isNull _panel) then {ctrlDelete _panel};
        call mplus_fnc_updateMapGestures;
    },[_panel]] call CBA_fnc_execNextFrame;
};
switch (_action) do {
    case "markers": {[true] call mplus_fnc_togglePanel};
    case "contacts": {[] call mplus_fnc_openContacts};
    case "overlay": {[] call mplus_fnc_openOverlay};
    case "list": {[] call mplus_fnc_openContactList};
    case "plans": {[] call mplus_fnc_openPlans};
    case "toggle": {
        if (_open || {!isNull _panel} || {dialog}) exitWith {};
        [_display] call mplus_fnc_closePanel;
        [_display] call mplus_fnc_closeContacts;
        [_display] call mplus_fnc_closeOverlay;
        [_display] call mplus_fnc_attachMap;
        _panel = _display ctrlCreate ["mplus_GuidePanel",MP_GUIDE];
        _panel ctrlSetPosition [safeZoneX + safeZoneW - .29 * MP_UI_W,safeZoneY + .18 * safeZoneH,.24 * MP_UI_W,.64 * safeZoneH];
        _panel ctrlCommit 0;
        call mplus_fnc_updateMapGestures;
    };
};
