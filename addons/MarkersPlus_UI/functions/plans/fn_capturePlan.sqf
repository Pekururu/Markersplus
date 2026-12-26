// Copy placed markers into plan entries. Returns [error, entries, skipped reports].
params ["_saveAll"];
private _entries = [];
private _captureError = "";
private _skipped = 0;
private _contactRecords = missionNamespace getVariable ["mplus_contactRecords",createHashMap];
{
    private _own = [_x] call mplus_fnc_ownsMapMarker;
    // Player markers use native names; anything else belongs to the mission.
    private _include = _own || {_saveAll && {(_x find "_USER_DEFINED #") == 0} && {markerAlpha _x > 0}};
    if (_include && {markerShape _x in ["ICON","RECTANGLE","ELLIPSE","POLYLINE"]}) then {
        private _contact = [];
        if ([_x] call mplus_fnc_isContact) then {
            _contact = +(_contactRecords getOrDefault [_x,[]]);
            if !([_contact] call mplus_fnc_validateContact) then {
                // A teammate's report may be outside our sharing scope.
                if (!_own) exitWith {_include = false; _skipped = _skipped + 1};
                _captureError = "A contact report has missing details. Reopen its report before saving this plan.";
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
    _captureError = ["You have no markers to save. Place markers first, or choose All visible to include your team's.","No player markers are visible to save."] select _saveAll;
};
[_captureError,_entries,_skipped]
