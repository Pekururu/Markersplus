#include "\markersplus_ui\script_component.hpp"
["MarkersPlus", "togglePanel", [localize "STR_mplus_ui_ToggleMarkerPanel", localize "STR_mplus_ui_OpenOrCloseTheMarker"], {
    if (isNull (call mplus_fnc_mapDisplay)) exitWith {false};
    [] call mplus_fnc_togglePanel;
    true
}, {}, [50,[true,true,false]]] call CBA_fnc_addKeybind;

["MarkersPlus","overlays",[(["STR_mplus_ov_Title"] call mplus_fnc_text),(["STR_mplus_ov_Title"] call mplus_fnc_text)],{
    if (isNull (call mplus_fnc_mapDisplay)) exitWith {false};
    [] call mplus_fnc_openOverlay; true
},{},[-1,[false,false,false]]] call CBA_fnc_addKeybind;
["MarkersPlus","contactReport",[(["STR_mplus_ui_ContactReport"] call mplus_fnc_text),localize "STR_mplus_ui_OpenTheContactReportTool"],{
    [] call mplus_fnc_openContacts; true
},{},[-1,[false,false,false]]] call CBA_fnc_addKeybind;

["MarkersPlus","contactList",[(["STR_mplus_ui_ToggleContactList"] call mplus_fnc_text),localize "STR_mplus_ui_OpenTheMapAndExpand"],{
    if (isNull player || {dialog}) exitWith {false};
    [] call mplus_fnc_openContactList; true
},{},[-1,[false,false,false]]] call CBA_fnc_addKeybind;
["MarkersPlus","savedPlans",[localize "STR_mplus_ui_OpenSavedPlans",localize "STR_mplus_ui_SaveOrLoadYourMap"],{
    if (isNull player || {dialog}) exitWith {false};
    [] call mplus_fnc_openPlans; true
},{},[-1,[false,false,false]]] call CBA_fnc_addKeybind;
["MarkersPlus","focusSearch",[localize "STR_mplus_ui_FocusMarkerSearch",localize "STR_mplus_ui_FocusTheSearchFieldWhile"],{
    private _display = call mplus_fnc_mapDisplay;
    if (isNull _display || {dialog}) exitWith {false};
    private _panel = _display displayCtrl MP_PANEL;
    if (isNull _panel) exitWith {false};
    ctrlSetFocus (_panel controlsGroupCtrl MP_SEARCH); true
},{},[-1,[false,false,false]]] call CBA_fnc_addKeybind;
