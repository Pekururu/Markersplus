#include "\markersplus_ui\script_component.hpp"
["MarkersPlus", "togglePanel", ["Toggle marker panel", "Open or close the marker panel while the map is open."], {
    if (isNull (call mplus_fnc_mapDisplay)) exitWith {false};
    [] call mplus_fnc_togglePanel;
    true
}, {}, [50,[true,true,false]]] call CBA_fnc_addKeybind;

["MarkersPlus","contactReport",["Contact report","Open the contact report tool and choose a position on the map."],{
    [] call mplus_fnc_openContacts; true
},{},[-1,[false,false,false]]] call CBA_fnc_addKeybind;

["MarkersPlus","contactList",["Toggle contact list","Open the map and expand or collapse the contact list."],{
    if (isNull player || {dialog}) exitWith {false};
    [] call mplus_fnc_openContactList; true
},{},[-1,[false,false,false]]] call CBA_fnc_addKeybind;
["MarkersPlus","savedPlans",["Open saved plans","Save or load your map plans."],{
    if (isNull player || {dialog}) exitWith {false};
    [] call mplus_fnc_openPlans; true
},{},[-1,[false,false,false]]] call CBA_fnc_addKeybind;
["MarkersPlus","focusSearch",["Focus marker search","Focus the search field while the marker panel is open."],{
    private _display = call mplus_fnc_mapDisplay;
    if (isNull _display || {dialog}) exitWith {false};
    private _panel = _display displayCtrl MP_PANEL;
    if (isNull _panel) exitWith {false};
    ctrlSetFocus (_panel controlsGroupCtrl MP_SEARCH); true
},{},[-1,[false,false,false]]] call CBA_fnc_addKeybind;
