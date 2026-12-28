#include "\markersplus_ui\script_component.hpp"
// Return [short map label, full readable report, compact structured preview].
params ["_record","_position"];
_record params ["_version","_type","_count","_activity","_affiliation","_accuracy","_movement","_note","_time","_reporter","_origin","_date"];
private _civilianPeople = _affiliation == "Civilians" && {_type == "Infantry"};
private _types = call mplus_fnc_contactTypes;
private _index = _types findIf {(_x select 0) == _type};
private _definition = _types select (_index max 0);
private _description = if (_civilianPeople) then {toLower localize "STR_mplus_ui_People"} else {toLower (_definition select 1)};
private _quantity = if (_count == "") then {localize "STR_mplus_ui_CountUnknown"} else {_count};
private _labelCount = [_count,"?"] select (_count == "");
if (_count != "" && {_record param [13,false]}) then {
    _quantity = format [localize "STR_mplus_ui_Approximately",_count];
    _labelCount = "~" + _count;
};
private _labelType = _definition select 2;
if (_civilianPeople) then {_labelType = "PERS"};
private _hasNote = (toArray _note) findIf {!(_x in [9,10,13,32])} >= 0;
if (_hasNote) then {_labelType = _labelType + "*"};
private _activityText = if (_activity == "Unknown") then {localize "STR_mplus_ui_ActivityUnknown"} else {[_activity] call mplus_fnc_contactValueName};
if (_activity == "Moving" && {_movement != "Unknown"}) then {_activityText = _activityText + " " + _movement};
// The marker's colour/frame carries identification; text carries the observation.
// Map labels are shared as plain text, so their abbreviations stay the same in every language.
private _labelParts = [format ["%1 %2",_labelCount,_labelType]];
private _labelActivity = switch _activity do {
    case "Stationary": {"STATIC"};
    case "Moving": {if (_movement == "Unknown") then {"MOV"} else {"MOV " + _movement}};
    case "Firing": {"FIRING"};
    default {""};
};
if (_labelActivity != "") then {_labelParts pushBack _labelActivity};
_labelParts pushBack _time;
if (_record param [12,false]) then {_labelParts pushBack "DISABLED"};
private _label = _labelParts joinString " | ";
private _bearingText = [round (_origin getDir _position) % 360,3] call CBA_fnc_formatNumber;
private _distance = 50 * round ((_origin distance2D _position) / 50);
private _lines = [format [localize "STR_mplus_ui_ContactIdentification",_quantity,_description,toLower ([_affiliation] call mplus_fnc_contactValueName)],
    format [localize "STR_mplus_ui_GridPosition",mapGridPosition _position,_activityText,toLower ([_accuracy] call mplus_fnc_contactValueName)],
    format [localize "STR_mplus_ui_ObservedMissionTime",_time,_date select 0,[_date select 1,2] call CBA_fnc_formatNumber,[_date select 2,2] call CBA_fnc_formatNumber],
    format [localize "STR_mplus_ui_Reporter",_reporter],
    format [localize "STR_mplus_ui_MapBearingDegreesApproxM",_bearingText,_distance,mapGridPosition _origin]];
if (_hasNote) then {_lines pushBack format [localize "STR_mplus_ui_Note",_note]};
if (_record param [12,false]) then {_lines insert [0,[(["STR_mplus_ui_StatusDISABLEDContactMarkedAs"] call mplus_fnc_text)]]};
// Compose literal text so player-entered notes cannot be interpreted as markup.
private _previewParts = [];
private _addPreviewLine = {
    params ["_heading","_value"];
    private _headingText = text (_heading + ": ");
    _headingText setAttributes ["color",MP_SECONDARY_HTML,"font","RobotoCondensedBold"];
    private _valueText = text _value;
    _valueText setAttributes ["color",MP_TEXT_HTML];
    _previewParts append [_headingText,_valueText,lineBreak];
};
if (_record param [12,false]) then {[localize "STR_mplus_ui_Status",(["STR_mplus_ui_Disabled"] call mplus_fnc_text)] call _addPreviewLine};
[localize "STR_mplus_ui_Location",format ["%1 · %2° · ~%3 m",mapGridPosition _position,_bearingText,_distance]] call _addPreviewLine;
private _referenceHint = text localize "STR_mplus_ui_FromReportersRecordedPosition";
_referenceHint setAttributes ["color",MP_SECONDARY_HTML,"size","0.85"];
_previewParts append [_referenceHint,lineBreak];
[localize "STR_mplus_ui_Type",if (_civilianPeople) then {localize "STR_mplus_ui_People"} else {_definition select 1}] call _addPreviewLine;
[localize "STR_mplus_ui_Activity",if (_activity == "Unknown") then {["Unknown"] call mplus_fnc_contactValueName} else {_activityText}] call _addPreviewLine;
[localize "STR_mplus_ui_Count",if (_count == "") then {["Unknown"] call mplus_fnc_contactValueName} else {_labelCount}] call _addPreviewLine;
[["STR_mplus_ui_Observed"] call mplus_fnc_text,_time] call _addPreviewLine;
_previewParts pushBack lineBreak;
[localize "STR_mplus_ui_Notes",if (_hasNote) then {_note} else {localize "STR_mplus_ui_None"}] call _addPreviewLine;
[toUpper _label,_lines joinString toString [10],composeText _previewParts]
