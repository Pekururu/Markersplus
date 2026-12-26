#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display","_action"];
if (isNull _display || {_display getVariable ["mplus_plansInit",true]}) exitWith {};
private _plans = +(call mplus_fnc_savedPlans);
private _list = _display displayCtrl MP_PLAN_LIST;
private _row = lbCurSel _list;
private _index = if (_row < 0) then {-1} else {_list lbValue _row};
private _plan = if (_index < 0 || {_index >= count _plans}) then {[]} else {_plans select _index};
if (_action == "select") exitWith {
    private _details = "No saved plans on this terrain.";
    if (_plan isNotEqualTo []) then {
        (_display displayCtrl MP_PLAN_NAME) ctrlSetText (_plan select 2);
        private _entries = _plan select 3;
        private _icons = {_x select 7 == "ICON"} count _entries;
        private _lines = {_x select 7 == "POLYLINE"} count _entries;
        private _areas = count _entries - _icons - _lines;
        private _contacts = {count _x == 12 && {(_x select 11) isNotEqualTo []}} count _entries;
        _details = format ["%1 icons (%2 reports) | %3 lines | %4 areas%5",_icons,_contacts,_lines,_areas,
            if ((_plan select 1) != worldName) then {" / Other terrain: load unavailable"} else {""}];
    } else {(_display displayCtrl MP_PLAN_NAME) ctrlSetText ""};
    (_display displayCtrl MP_PLAN_DETAILS) ctrlSetText _details;
};
// Repeating an overwrite/delete within five seconds confirms that exact operation.
private _confirm = {
    params ["_key"];
    private _armed = _display getVariable ["mplus_planConfirm",["",-10]];
    if ((_armed select 0) == _key && {diag_tickTime - (_armed select 1) < 5}) exitWith {
        _display setVariable ["mplus_planConfirm",["",-10]];
        true
    };
    _display setVariable ["mplus_planConfirm",[_key,diag_tickTime]];
    false
};
private _store = {
    params [["_selectPlan",[]]];
    if (_selectPlan isNotEqualTo []) then {
        _display setVariable ["mplus_planSelectName",_selectPlan select 2];
        _display setVariable ["mplus_planSelectTerrain",_selectPlan select 1];
    };
    // First write copies the readable old registry; never overwrite its rollback copy.
    profileNamespace setVariable ["mplus_plans_v2",_plans];
    saveProfileNamespace;
    [_display] call mplus_fnc_refreshPlans;
};
private _result = switch (_action) do {
    case "save": {
        private _chars = toArray ctrlText (_display displayCtrl MP_PLAN_NAME);
        while {count _chars > 0 && {(_chars select 0) in [9,10,13,32]}} do {_chars deleteAt 0};
        while {count _chars > 0 && {(_chars select (count _chars - 1)) in [9,10,13,32]}} do {_chars deleteAt (count _chars - 1)};
        private _name = toString _chars;
        if (_name == "") exitWith {"Enter a plan name first."};
        ([lbCurSel (_display displayCtrl MP_PLAN_SCOPE) == 1] call mplus_fnc_capturePlan) params ["_captureError","_entries","_skipped"];
        if (_captureError != "") exitWith {_captureError};
        // Ordinary plans still export in v1 format for older builds.
        private _hasContacts = _entries findIf {(_x select 11) isNotEqualTo []} >= 0;
        if (!_hasContacts) then {_entries = _entries apply {_x select [0,11]}};
        private _saved = [[1,2] select _hasContacts,worldName,_name,_entries];
        private _error = [_saved] call mplus_fnc_validatePlan;
        if (_error != "") exitWith {_error};
        private _existing = _plans findIf {(_x select 1) == worldName && {toLower (_x select 2) == toLower _name}};
        if (_existing >= 0 && {!([format ["save:%1:%2",worldName,toLower _name]] call _confirm)}) exitWith {format ["Replace '%1'? Click Save map again within 5 seconds.",_name]};
        if (_existing < 0) then {_plans pushBack _saved} else {_plans set [_existing,_saved]};
        [_saved] call _store;
        private _message = format ["Saved '%1': %2 markers, lines and areas in your Arma profile.",_name,count _entries];
        if (_skipped > 0) then {_message = _message + format [" Skipped %1 reports without details.",_skipped]};
        _message
    };
    case "load": {
        if (_plan isEqualTo []) exitWith {"Select a plan first."};
        if ((_plan select 1) != worldName) exitWith {"This plan belongs to another terrain. Open that terrain to load it."};
        private _error = [_plan,true] call mplus_fnc_validatePlan;
        if (_error != "") exitWith {_error};
        private _channels = _display displayCtrl MP_PLAN_CHANNEL;
        private _channel = _channels lbValue (lbCurSel _channels);
        if !([_channel] call mplus_fnc_channelAvailable) exitWith {"That channel is unavailable. Choose another channel."};
        _error = [_plan,_channel] call mplus_fnc_loadPlan;
        if (_error != "") exitWith {_error};
        (_display displayCtrl 81112) ctrlEnable true;
        format ["Loaded '%1': %2 markers. %3. Undo load removes only this batch.",_plan select 2,count (_plan select 3),_channels lbText (lbCurSel _channels)]
    };
    case "undo": {
        private _error = call mplus_fnc_undoPlan;
        if (_error != "") exitWith {_error};
        (_display displayCtrl 81112) ctrlEnable false;
        "Removed the last loaded batch. Saved plans and other map markers remain."
    };
    case "delete": {
        if (_plan isEqualTo []) exitWith {"Select a plan first."};
        if (!([format ["delete:%1:%2",_plan select 1,_plan select 2]] call _confirm)) exitWith {"Delete this saved plan? Click Delete plan again within 5 seconds."};
        _plans deleteAt _index;
        [] call _store;
        "Saved plan deleted. Placed markers remain."
    };
    case "export": {
        if (_plan isEqualTo []) exitWith {"Select a plan first."};
        copyToClipboard str _plan;
        "Plan copied to clipboard. Share that text to import it into another Arma profile."
    };
    case "import": {
        private _text = copyFromClipboard;
        if (count _text > 2000000) exitWith {"Clipboard plan is too large."};
        private _imported = parseSimpleArray _text;
        private _error = [_imported] call mplus_fnc_validatePlan;
        if (_error != "") exitWith {_error};
        private _existing = _plans findIf {(_x select 1) == (_imported select 1) && {toLower (_x select 2) == toLower (_imported select 2)}};
        if (_existing >= 0 && {!([format ["import:%1",_text]] call _confirm)}) exitWith {"A plan with that name exists. Click Import again within 5 seconds to replace it."};
        if (_existing < 0) then {_plans pushBack _imported} else {_plans set [_existing,_imported]};
        [_imported] call _store;
        format ["Imported '%1'. Select its terrain in the list.",_imported select 2]
    };
    default {""};
};
if (_result != "") then {(_display displayCtrl MP_PLAN_STATUS) ctrlSetText _result};
