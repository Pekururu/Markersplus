// Execute Local with the map open and no panels. Checks both wordings in every panel.
disableSerialization;
private _d = call mplus_fnc_mapDisplay;
if (isNull _d || {[81001,81201,81401,81501] findIf {!isNull (_d displayCtrl _x)} >= 0}) exitWith {["Open map, close panels"]};
private _failures = [];
private _terms = mplus_terms;
{
    mplus_terms = _x;
    call mplus_fnc_updateTerms;
    private _suffix = ["","_ms"] select _x;
    private _check = {
        params ["_actual","_key"];
        private _expected = localize ("STR_mplus_" + _key + _suffix);
        if (_expected == "" || {_actual != _expected}) then {_failures pushBack [mplus_terms,_key,_actual]};
    };
    // Type buttons use config text, the title and combo entries use script text.
    [] call mplus_fnc_openOverlay;
    [ctrlText (_d displayCtrl 81450),"ov_PL"] call _check;
    [ctrlText (_d displayCtrl 81458),"ov_Side"] call _check;
    [ctrlText (_d displayCtrl 81462),"ov_Parent"] call _check;
    [(_d displayCtrl 81406) lbText 1,"ov_Hostile"] call _check;
    [mplus_layerNames select 1,"ov_Hostile"] call _check;
    ctrlDelete (_d displayCtrl 81422);
    ctrlDelete (_d displayCtrl 81401);
    [true] call mplus_fnc_togglePanel;
    [ctrlText ((_d displayCtrl 81001) controlsGroupCtrl 81030),"ui_ShareWith"] call _check;
    [_d] call mplus_fnc_closePanel;
    ctrlDelete (_d displayCtrl 81001); // Normal closing deletes it one frame later.
    [((call mplus_fnc_contactTypes) select 1) select 1,"type_Infantry"] call _check;
    [["Hostile"] call mplus_fnc_contactValueName,"value_Hostile"] call _check;
} forEach [0,1];
mplus_terms = _terms;
call mplus_fnc_updateTerms;
diag_log format ["MarkersPlus terminology failures: %1",_failures];
_failures
