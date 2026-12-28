#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params [["_marker",""]];
if (!hasInterface || {isNull player} || {dialog}) exitWith {};
if (isNull (call mplus_fnc_mapDisplay)) exitWith {
    openMap true;
    [{!isNull (call mplus_fnc_mapDisplay)},{_this call mplus_fnc_openContacts},[_marker],3] call CBA_fnc_waitUntilAndExecute;
};
private _display = call mplus_fnc_mapDisplay;
if (_marker != "" && {!([_marker] call mplus_fnc_isContact)}) exitWith {};
[_display] call mplus_fnc_closeOverlay;
[_display] call mplus_fnc_closePanel;
private _panel = _display displayCtrl MP_CONTACT_PANEL;
private _createdPanel = isNull _panel;
if (_createdPanel) then {
    [_display] call mplus_fnc_attachMap;
    _panel = _display ctrlCreate ["mplus_ContactPanel",MP_CONTACT_PANEL];
    [_panel,configFile >> "mplus_ContactPanel"] call mplus_fnc_applyTerms;
    _panel ctrlSetPosition [safeZoneX + safeZoneW - .29 * MP_UI_W,safeZoneY + .18 * safeZoneH,.24 * MP_UI_W,.64 * safeZoneH];
    _panel ctrlCommit 0;
};
_display setVariable ["mplus_contactInitializing",true];
[_panel controlsGroupCtrl MP_CONTACT_CONTROLS,"contacts"] call mplus_fnc_controlsHint;
call mplus_fnc_updateMapGestures;
_display setVariable ["mplus_contactSelected",_marker];
_display setVariable ["mplus_contactPicking",_marker == ""];
_display setVariable ["mplus_contactDown",[]];
_display setVariable ["mplus_contactConfirm",["",-10]];
_display setVariable ["mplus_contactPositionDirty",false];
_display setVariable ["mplus_contactInputs",[]];
_display setVariable ["mplus_contactDetails",false];
private _records = missionNamespace getVariable ["mplus_contactRecords",createHashMap];
private _record = _records getOrDefault [_marker,[]];
_display setVariable ["mplus_contactLoaded",_record];
private _missing = _marker != "" && {_record isEqualTo []};
_display setVariable ["mplus_contactMissing",_missing];
private _editable = _marker == "" || {!_missing && {[_marker] call mplus_fnc_canEditContact}};
_display setVariable ["mplus_contactEditable",_editable];
if (_marker != "" && {_missing || {!_editable}}) then {
    diag_log format ["[MarkersPlus] Contact opened with limited access: %1; clientOwner=%2; missing=%3; ownsMarker=%4; scopeKnown=%5",_marker,clientOwner,_missing,[_marker] call mplus_fnc_ownsMapMarker,_marker in (missionNamespace getVariable ["mplus_contactScopes",createHashMap])];
};
if (_record isEqualTo []) then {
    private _d = date;
    _record = [1,"Unknown","","Unknown","Unknown","Estimated","Unknown","",
        format ["%1:%2",[_d select 3,2] call CBA_fnc_formatNumber,[_d select 4,2] call CBA_fnc_formatNumber],
        format ["%1 (%2)",name player,groupId group player],getPosWorld player,_d];
};
_display setVariable ["mplus_contactObserver",[_record select 9,+(_record select 10),+(_record select 11)]];
_display setVariable ["mplus_contactDisabled",_record param [12,false]];
_display setVariable ["mplus_contactPosition",if (_marker == "") then {[]} else {markerPos _marker}];
[_display,_marker,_record] call mplus_fnc_fillContactForm;
{
    (_display displayCtrl _x) ctrlEnable _editable;
} forEach [MP_CONTACT_TYPE,MP_CONTACT_COUNT,MP_CONTACT_ESTIMATE,MP_CONTACT_ACTIVITY,MP_CONTACT_AFFILIATION,
    MP_CONTACT_ACCURACY,MP_CONTACT_TIME,MP_CONTACT_NOTE,MP_CONTACT_NOW,MP_CONTACT_LOCATION];
(_display displayCtrl MP_CONTACT_DELETE) ctrlShow (_marker != "" && {_editable});
(_display displayCtrl MP_CONTACT_CREATE) ctrlSetText (if (_marker == "") then {localize "STR_mplus_ui_CreateReport"} else {if (_editable) then {localize "STR_mplus_ui_UpdateReport"} else {localize "STR_mplus_ui_ReadOnly"}});
(_display displayCtrl MP_CONTACT_TITLE) ctrlSetText (if (_marker == "") then {(["STR_mplus_ui_ContactReport"] call mplus_fnc_text)} else {(["STR_mplus_ui_ContactDetails"] call mplus_fnc_text)});
(_display displayCtrl MP_CONTACT_STATUS) ctrlSetText (if (_missing) then {localize "STR_mplus_ui_DetailsUnavailableRequestingFromServer"} else {if (_marker == "") then {(["STR_mplus_ui_ClickTheObservedLocationOn"] call mplus_fnc_text)} else {if (_editable) then {localize "STR_mplus_ui_ChangeFieldsThenUpdateReport"} else {localize "STR_mplus_ui_OutsideThisReportsSharingScope"}}});
_display setVariable ["mplus_contactInitializing",false];
[_display] call mplus_fnc_refreshContact;
if (_createdPanel) then {[_display] call mplus_fnc_addContactHandlers};
[_missing] call mplus_fnc_requestContacts;
