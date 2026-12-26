params ["_marker"];
if !(_marker in allMapMarkers) exitWith {false};
if (_marker in mplus_overlays) exitWith {false};
if (markerShape _marker != "ICON" || {[_marker] call mplus_fnc_isContactName}) exitWith {false};
private _symbol = (markerType _marker find "mplus_") == 0;
// Personal markers: our symbols, plus vanilla icons loaded from plans. ACE's editor
// would replace those with shared markers when confirmed.
if ([_marker] call mplus_fnc_isLocalMarker) exitWith {
    (_symbol || {_marker in (missionNamespace getVariable ["mplus_personalPlanIcons",[]])}) && {
        [_marker] call mplus_fnc_ownsMapMarker
    }
};
if (!_symbol) exitWith {false};
// Only native user markers belong in the shared editor; leave mission markers alone.
if ((_marker find "_USER_DEFINED #") != 0) exitWith {false};
[markerChannel _marker] call mplus_fnc_channelAvailable
