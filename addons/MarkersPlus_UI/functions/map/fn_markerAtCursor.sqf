disableSerialization;
params ["_map",["_mouse",getMousePosition]];
private _closest = "";
private _distance = 1e10;
{
    if (markerAlpha _x > 0 && {markerShape _x == "ICON"}) then {
        private _screen = _map ctrlMapWorldToScreen (markerPos _x);
        private _pixels = [((_mouse select 0) - (_screen select 0)) / pixelW,
            ((_mouse select 1) - (_screen select 1)) / pixelH];
        private _d = _pixels distance2D [0,0];
        private _radius = 6 + 0.5 * getNumber (configFile >> "CfgMarkers" >> markerType _x >> "size") * (selectMax (markerSize _x));
        // Do permission lookups only for near hits, never for every marker on the map.
        if (_d < _radius && {_d < _distance} && {
            [_x] call mplus_fnc_canEditMarker || {[_x] call mplus_fnc_isContactName && {
                [_x] call mplus_fnc_ownsMapMarker || {_x in mplus_contactRecords}
            }}
        }) then {_closest = _x; _distance = _d};
    };
} forEach allMapMarkers;
_closest
