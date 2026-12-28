#include "\markersplus_ui\script_component.hpp"
disableSerialization;
// Create a report marker, or update the selected one, and share its details.
params ["_display","_selected","_channel","_record","_position"];
private _records = missionNamespace getVariable ["mplus_contactRecords",createHashMap];
private _marker = _selected;
if (_marker == "") then {
    private _name = [_channel,true] call mplus_fnc_newMarkerName;
    _marker = if (_channel == -2) then {createMarkerLocal [_name,_position]} else {createMarker [_name,_position,_channel,player]};
};
if (_marker == "") exitWith {(_display displayCtrl MP_CONTACT_STATUS) ctrlSetText localize "STR_mplus_ui_CouldNotCreateMarkerTry"};
([_record] call mplus_fnc_contactAppearance) params ["_markerType","_markerColor"];
_marker setMarkerShapeLocal "ICON";
_marker setMarkerTypeLocal _markerType;
_marker setMarkerColorLocal _markerColor;
_marker setMarkerPosLocal _position;
if (_selected == "") then {_marker setMarkerSizeLocal [1,1]; _marker setMarkerDirLocal 0};
private _label = ([_record,_position] call mplus_fnc_formatContact) select 0;
if (_channel == -2) then {_marker setMarkerTextLocal _label} else {
    _marker setMarkerText _label;
    [_marker] call mplus_fnc_syncAceMarker;
    [_marker,_record,_channel] call mplus_fnc_publishContact;
};
_records set [_marker,_record];
call mplus_fnc_queueContactList;
ace_markers_userPlacedMarkers pushBackUnique _marker;
_display setVariable ["mplus_lastPlaced",diag_tickTime];
[_marker] call mplus_fnc_openContacts;
(_display displayCtrl MP_CONTACT_STATUS) ctrlSetText ([(["STR_mplus_ui_ContactUpdated"] call mplus_fnc_text),(["STR_mplus_ui_ContactCreatedNewStartsAnother"] call mplus_fnc_text)] select (_selected == ""));
