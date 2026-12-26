// Create a validated plan's markers on one channel. Returns an error, or "" when done.
params ["_plan","_channel"];
private _loaded = [];
private _contactLoads = [];
private _failed = false;
{
    _x params ["_alpha","_brush","_color","_dir","_line","_pos","_shadow","_shape","_size","_text","_type"];
    private _contact = if ((_plan select 0) == 2) then {+(_x select 11)} else {[]};
    private _name = [_channel,_contact isNotEqualTo []] call mplus_fnc_newMarkerName;
    if (_contact isNotEqualTo []) then {
        _text = ([_contact,_pos] call mplus_fnc_formatContact) select 0;
        ([_contact] call mplus_fnc_contactAppearance) params ["_contactType","_contactColor"];
        _type = _contactType;
        _color = _contactColor;
    };
    private _marker = if (_channel == -2) then {createMarkerLocal [_name,_pos]} else {createMarker [_name,_pos,_channel,player]};
    if (_marker == "") exitWith {_failed = true};
    _loaded pushBack [_marker,_channel];
    if (_contact isNotEqualTo []) then {_contactLoads pushBack [_marker,_contact]};
    _marker setMarkerTypeLocal _type;
    _marker setMarkerShapeLocal _shape;
    _marker setMarkerAlphaLocal _alpha;
    _marker setMarkerBrushLocal _brush;
    _marker setMarkerColorLocal _color;
    _marker setMarkerDirLocal _dir;
    _marker setMarkerShadowLocal _shadow;
    _marker setMarkerSizeLocal _size;
    if (_shape == "POLYLINE") then {_marker setMarkerPolylineLocal _line};
    if (_channel == -2) then {_marker setMarkerTextLocal _text} else {_marker setMarkerText _text};
    if (_alpha == 0 && {_text find "M+1|" == 0}) then {[_marker] call mplus_fnc_indexOverlay};
    if (_marker in mplus_overlays) then {continue};
    ace_markers_userPlacedMarkers pushBackUnique _marker;
    if (_channel == -2 && {_shape == "ICON"} && {_contact isEqualTo []}) then {
        private _personal = missionNamespace getVariable ["mplus_personalPlanIcons",[]];
        _personal pushBackUnique _marker;
        missionNamespace setVariable ["mplus_personalPlanIcons",_personal];
    };
    if (_shape == "ICON") then {[_marker] call mplus_fnc_syncAceMarker};
} forEach (_plan select 3);
if (_failed) exitWith {
    {
        _x params ["_marker","_loadedChannel"];
        if (_loadedChannel == -2) then {deleteMarkerLocal _marker} else {deleteMarker _marker};
        [_marker,_loadedChannel] call mplus_fnc_forgetContact;
        [_marker] call mplus_fnc_untrackMarker;
    } forEach _loaded;
    localize "STR_mplus_ui_CouldNotCreateTheFull"
};
// Publish structured details only after the complete batch was created.
// Stored observation time, reporter and origin stay unchanged on reload.
private _records = missionNamespace getVariable ["mplus_contactRecords",createHashMap];
{
    _x params ["_marker","_contact"];
    _records set [_marker,_contact];
    if (_channel != -2) then {
        [_marker,_contact,_channel] call mplus_fnc_publishContact;
    };
} forEach _contactLoads;
call mplus_fnc_queueContactList;
missionNamespace setVariable ["mplus_lastPlanLoad",_loaded];
""
