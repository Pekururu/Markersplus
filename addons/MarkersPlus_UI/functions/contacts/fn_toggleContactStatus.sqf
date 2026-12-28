#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display","_selected","_channel"];
private _records = missionNamespace getVariable ["mplus_contactRecords",createHashMap];
if (_selected == "") exitWith {};
// Toggle the saved observation, independently of incomplete or unsent field edits.
private _saved = +(_records getOrDefault [_selected,[]]);
if !([_saved] call mplus_fnc_validateContact) exitWith {};
private _disabled = !(_saved param [12,false]);
private _estimated = _saved param [13,false];
_saved resize 12;
_saved set [0,1];
if (_estimated) then {_saved set [0,3]; _saved append [_disabled,true]} else {
    if (_disabled) then {_saved set [0,2]; _saved pushBack true};
};
([_saved] call mplus_fnc_contactAppearance) params ["_type","_color"];
_selected setMarkerTypeLocal _type;
_selected setMarkerColorLocal _color;
private _label = ([_saved,markerPos _selected] call mplus_fnc_formatContact) select 0;
if (_channel == -2) then {_selected setMarkerTextLocal _label} else {
    _selected setMarkerText _label;
    [_selected] call mplus_fnc_syncAceMarker;
    [_selected,_saved,_channel] call mplus_fnc_publishContact;
};
_records set [_selected,_saved];
_display setVariable ["mplus_contactLoaded",_saved];
_display setVariable ["mplus_contactDisabled",_disabled];
[_display] call mplus_fnc_refreshContact;
call mplus_fnc_queueContactList;
(_display displayCtrl MP_CONTACT_STATUS) ctrlSetText ([(["STR_mplus_ui_ContactReactivated"] call mplus_fnc_text),(["STR_mplus_ui_ContactDisabled"] call mplus_fnc_text)] select _disabled);
