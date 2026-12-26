// Copy placed markers into plan entries. Returns [error, entries, skipped reports].
params ["_saveAll",["_layer",""]];
private _entries = [];
private _captureError = "";
private _skipped = 0;
private _contactRecords = missionNamespace getVariable ["mplus_contactRecords",createHashMap];
{
    private _graphic = mplus_overlays getOrDefault [_x,[]];
    if (_layer != "" && {_graphic isEqualTo [] || {(_graphic select 8) != _layer}}) then {continue};
    private _own = [_x] call mplus_fnc_ownsMapMarker;
    // Player markers use native names; anything else belongs to the mission.
    private _include = if (_saveAll) then {
        (markerAlpha _x > 0 || {_graphic isNotEqualTo [] && {mplus_layers select (_graphic select 7)} && {(mplus_layerPrefs getOrDefault [_graphic select 8,[true]]) select 0}}) && {_own || {(_x find "_USER_DEFINED #") == 0}}
    } else {_own};
    if (_include && {markerShape _x in ["ICON","RECTANGLE","ELLIPSE","POLYLINE"]}) then {
        private _contact = [];
        if (markerShape _x == "ICON" && {[_x] call mplus_fnc_isContactName}) then {
            _contact = +(_contactRecords getOrDefault [_x,[]]);
            if !([_contact] call mplus_fnc_validateContact) then {
                // A teammate's report may be outside our sharing scope.
                if (!_own) exitWith {_include = false; _skipped = _skipped + 1};
                _captureError = localize "STR_mplus_ui_AContactReportHasMissing";
            };
        };
        if (!_include) exitWith {};
        _entries pushBack [markerAlpha _x,markerBrush _x,markerColor _x,markerDir _x,
            markerPolyline _x,markerPos [_x,true],markerShadow _x,markerShape _x,
            markerSize _x,markerText _x,markerType _x,_contact];
    };
    if (_captureError != "") exitWith {};
} forEach allMapMarkers;
if (_captureError == "" && {_entries isEqualTo []}) then {
    _captureError = [localize "STR_mplus_ui_YouHaveNoMarkersTo",localize "STR_mplus_ui_NoPlayerMarkersAreVisible"] select _saveAll;
};
[_captureError,_entries,_skipped]
