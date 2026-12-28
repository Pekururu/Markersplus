#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display","_action",["_position",[]]];
if (isNull (_display displayCtrl MP_CONTACT_PANEL)) exitWith {};
private _selected = _display getVariable ["mplus_contactSelected",""];
private _editable = _display getVariable ["mplus_contactEditable",false];
if (_action != "delete") then {_display setVariable ["mplus_contactConfirm",nil]};
if (_action == "new") exitWith {[] call mplus_fnc_openContacts};
if (_action == "details") exitWith {
    _display setVariable ["mplus_contactDetails",!(_display getVariable ["mplus_contactDetails",false])];
    [_display] call mplus_fnc_refreshContact;
};
if (_action == "pick") exitWith {
    if (!_editable) exitWith {};
    _display setVariable ["mplus_contactPicking",true];
    (_display displayCtrl MP_CONTACT_STATUS) ctrlSetText (["STR_mplus_ui_ClickTheObservedPositionMap"] call mplus_fnc_text);
};
private _setObserver = {
    private _d = date;
    (_display displayCtrl MP_CONTACT_TIME) ctrlSetText format ["%1:%2",[_d select 3,2] call CBA_fnc_formatNumber,[_d select 4,2] call CBA_fnc_formatNumber];
    _display setVariable ["mplus_contactObserver",[format ["%1 (%2)",name player,groupId group player],getPosWorld player,_d]];
};
if (_action == "now") exitWith {if (_editable) then {call _setObserver; [_display] call mplus_fnc_refreshContact}};
if (_action == "position") exitWith {
    if (!_editable) exitWith {};
    if ((_display getVariable ["mplus_contactPosition",[]]) isEqualTo []) then {call _setObserver};
    _display setVariable ["mplus_contactPosition",+_position];
    _display setVariable ["mplus_contactPositionDirty",_selected != ""];
    _display setVariable ["mplus_contactPicking",false];
    (_display displayCtrl MP_CONTACT_STATUS) ctrlSetText localize "STR_mplus_ui_PositionChosenCompleteTheReport";
    [_display] call mplus_fnc_refreshContact;
};
_position = _display getVariable ["mplus_contactPosition",[]];
private _record = [_display] call mplus_fnc_readContact;
if (_action == "copy") exitWith {
    if (_position isNotEqualTo [] && {_record isNotEqualTo []} && {!(_display getVariable ["mplus_contactMissing",false])}) then {
        copyToClipboard (([_record,_position] call mplus_fnc_formatContact) select 1);
        (_display displayCtrl MP_CONTACT_STATUS) ctrlSetText localize "STR_mplus_ui_ReportCopiedForVoiceRadio";
    };
};
if (!_editable) exitWith {};
if (_selected != "" && {!([_selected] call mplus_fnc_canEditContact)}) exitWith {
    (_display displayCtrl MP_CONTACT_STATUS) ctrlSetText localize "STR_mplus_ui_ReportUnavailableOrOutsideYour";
};
private _channels = _display displayCtrl MP_CONTACT_CHANNEL;
private _channel = _channels lbValue (lbCurSel _channels);
if !([_channel,_selected] call mplus_fnc_channelAvailable) exitWith {(_display displayCtrl MP_CONTACT_STATUS) ctrlSetText localize "STR_mplus_ui_SharingChannelUnavailable"};
if (_action == "disable") exitWith {[_display,_selected,_channel] call mplus_fnc_toggleContactStatus};
if (_action == "delete") exitWith {
    if (_selected == "") exitWith {};
    // Deleting a shared report cannot be undone. A second click within five seconds confirms.
    (_display getVariable ["mplus_contactConfirm",["",-10]]) params ["_armed","_armedAt"];
    if (_armed != _selected || {diag_tickTime - _armedAt >= 5}) exitWith {
        _display setVariable ["mplus_contactConfirm",[_selected,diag_tickTime]];
        (_display displayCtrl MP_CONTACT_STATUS) ctrlSetText localize "STR_mplus_ui_ClickDeleteAgainWithin5";
    };
    if (_channel == -2) then {deleteMarkerLocal _selected} else {
        deleteMarker _selected;
    };
    [_selected,_channel] call mplus_fnc_forgetContact;
    [_selected] call mplus_fnc_untrackMarker;
    [] call mplus_fnc_openContacts;
    (_display displayCtrl MP_CONTACT_STATUS) ctrlSetText (["STR_mplus_ui_ContactRemovedReadyForA"] call mplus_fnc_text);
};
if (_action != "submit" || {_position isEqualTo []} || {_record isEqualTo []}) exitWith {};
[_display,_selected,_channel,_record,_position] call mplus_fnc_submitContact;
