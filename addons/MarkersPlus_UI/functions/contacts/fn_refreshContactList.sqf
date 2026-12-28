#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display"];
if (isNull _display || {_display getVariable ["mplus_contactListInit",true]}) exitWith {};
private _panel = _display displayCtrl MP_CONTACT_LIST_PANEL;
if (isNull _panel || {!ctrlShown _panel}) exitWith {};
private _records = missionNamespace getVariable ["mplus_contactRecords",createHashMap];
private _rows = [];
private _visible = allMapMarkers;
private _types = call mplus_fnc_contactTypes;
private _milsim = mplus_terms == 1;
{
    private _marker = _x;
    private _record = _records get _marker;
    if (_marker in _visible && {[_marker] call mplus_fnc_isContactName} && {markerShape _marker == "ICON"} && {missionNamespace getVariable ["mplus_showDisabledReports",true] || {!(_record param [12,false])}}) then {
        private _index = _types findIf {(_x select 0) == (_record select 1)};
        private _type = (_types select (_index max 0)) select ([1,2] select _milsim);
        if (_record select 1 == "Infantry" && {_record select 4 == "Civilians"}) then {_type = [localize "STR_mplus_ui_People","PERS"] select _milsim};
        private _count = _record select 2;
        if (_count != "" && {_record param [13,false]}) then {_count = "~" + _count};
        if (_count != "") then {_type = format ["%1 %2",_count,_type]};
        private _activity = [_record select 3] call mplus_fnc_contactValueName;
        if (_record select 3 == "Moving") then {_activity = format ["%1 %2",_activity,_record select 6]};
        private _disabled = _record param [12,false];
        if (_disabled) then {_activity = (["STR_mplus_ui_Disabled"] call mplus_fnc_text)};
        _rows pushBack [_marker,[toUpper ([_record select 4] call mplus_fnc_contactValueName),toUpper _type,toUpper _activity,mapGridPosition markerPos _marker,_record select 8],_disabled];
    };
} forEach keys _records;
_rows sort true;
if (_rows isEqualTo (_display getVariable ["mplus_contactListRows",[]])) exitWith {
    if (_rows isEqualTo []) then {(_display displayCtrl MP_CONTACT_LIST_STATUS) ctrlSetText (["STR_mplus_ui_NoContactReportsAvailable"] call mplus_fnc_text)};
};
_display setVariable ["mplus_contactListRows",_rows];
_display setVariable ["mplus_contactListInit",true];
private _list = _display displayCtrl MP_CONTACT_LIST;
private _selected = _display getVariable ["mplus_contactSelected",""];
private _selection = -1;
lnbClear _list;
{
    _x params ["_marker","_cells","_disabled"];
    private _row = _list lnbAddRow _cells;
    _list lnbSetData [[_row,0],_marker];
    if (_disabled) then {
        for "_column" from 0 to 4 do {_list lnbSetColor [[_row,_column],_panel getVariable "mplus_disabledColor"]};
    };
    if (_marker == _selected) then {_selection = _row};
} forEach _rows;
_list lnbSetCurSelRow _selection;
_display setVariable ["mplus_contactListInit",false];
(_display displayCtrl MP_CONTACT_LIST_STATUS) ctrlSetText (if (_rows isEqualTo []) then {(["STR_mplus_ui_NoContactReportsAvailable"] call mplus_fnc_text)} else {format [localize "STR_mplus_ui_ReportsClickARowTo",count _rows]});
