#include "\markersplus_ui\script_component.hpp"
disableSerialization;
if (!hasInterface || {isNull player} || {dialog}) exitWith {};
if (isNull (call mplus_fnc_mapDisplay)) exitWith {
    openMap true;
    [{!isNull (call mplus_fnc_mapDisplay)},{[] call mplus_fnc_openContactList},[],3] call CBA_fnc_waitUntilAndExecute;
};
private _display = call mplus_fnc_mapDisplay;
if (isNull (_display displayCtrl MP_CONTACT_PANEL)) then {[] call mplus_fnc_openContacts};
private _panel = _display displayCtrl MP_CONTACT_LIST_PANEL;
if (!isNull _panel && {ctrlShown _panel}) exitWith {_panel ctrlShow false};
private _appearance = [call mplus_fnc_colors,mplus_transparency,mplus_terms];
if (!isNull _panel && {_panel getVariable ["mplus_appearance",[]] isEqualTo _appearance}) exitWith {
    _panel ctrlShow true;
    [_display] call mplus_fnc_refreshContactList;
    [] call mplus_fnc_requestContacts;
};
if (!isNull _panel) then {ctrlDelete _panel};
// Preserve the open map form’s colors for subsequent edits.
private _parentColors = mplus_colors;
mplus_colors = _appearance select 0;
_panel = _display ctrlCreate ["mplus_ContactListPanel",MP_CONTACT_LIST_PANEL];
[_panel,configFile >> "mplus_ContactListPanel"] call mplus_fnc_applyTerms;
_panel setVariable ["mplus_disabledColor",[MP_SECONDARY,1]];
mplus_colors = _parentColors;
_panel setVariable ["mplus_appearance",_appearance];
// Attach directly to the left edge and top of the report panel.
_panel ctrlSetPosition [safeZoneX + safeZoneW - .73 * MP_UI_W,safeZoneY + .18 * safeZoneH,.44 * MP_UI_W,.36 * safeZoneH];
_panel ctrlCommit 0;
_display setVariable ["mplus_contactListRows",[]];
_display setVariable ["mplus_contactListInit",false];
[_display] call mplus_fnc_refreshContactList;
[] call mplus_fnc_requestContacts;
