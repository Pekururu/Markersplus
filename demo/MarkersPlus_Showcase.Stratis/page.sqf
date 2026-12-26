disableSerialization;
params ["_d","_page"];
if (_d getVariable ["showcase_busy",false]) exitWith {};
_d setVariable ["showcase_busy",true];
private _map = _d displayCtrl 51;
private _caption = _d displayCtrl 89902;
if (!isNull (_d displayCtrl 81401)) then {
    [_d] call mplus_fnc_closeOverlay;
    waitUntil {uiSleep 0.05; isNull (_d displayCtrl 81401) || {isNull _d}};
};
if (isNull _d) exitWith {};
private _error = "";
if (_page == 4) then {
    private _plan = _d getVariable "showcase_plan";
    _error = [_plan,true] call mplus_fnc_validatePlan;
    if (_error == "") then {
        private _previous = missionNamespace getVariable ["mplus_lastPlanLoad",[]];
        private _prefs = mplus_layerPrefs;
        mplus_layerPrefs = createHashMap;
        _error = [_plan,-2] call mplus_fnc_loadPlan;
        if (_error == "") then {
            // Remove only this demo's previous local batch after replacement succeeds.
            {
                if (_x in allMapMarkers && {[_x] call mplus_fnc_isLocalMarker}) then {deleteMarkerLocal _x};
            } forEach (_d getVariable ["showcase_ids",[]]);
            _d setVariable ["showcase_ids",mplus_lastPlanLoad apply {_x select 0}];
            mplus_overlayMono = false;
            mplus_overlaySnap = false;
            mplus_overlayLabels = 0;
        } else {mplus_layerPrefs = _prefs};
        mplus_lastPlanLoad = _previous;
    };
    _page = 0;
};
if (_error != "") exitWith {
    _caption ctrlSetText _error;
    diag_log format ["MPSHOW error %1",_error];
    _d setVariable ["showcase_busy",false];
};
mplus_layers = if (_page == 1) then {[false,true,false]} else {[true,true,true]};
mplus_overlayScale = [1,1.5,1,1] select _page;
_map ctrlMapAnimAdd [0.25,0.135,(_d getVariable "showcase_centres") select (_page >= 2)];
ctrlMapAnimCommit _map;
for "_i" from 0 to 3 do {
    private _button = _d displayCtrl (89910 + _i);
    _button ctrlSetTextColor ([[0.93,0.95,0.96,1],[1,0.73,0.29,1]] select (_page == _i));
};
_caption ctrlSetText ([
    "   STRATIS    /    04 JUL 2035       Solid lines show current graphics. Dashed lines show planned activity.",
    "   AFFILIATION       Blue rectangle   /   Friendly       Red diamond   /   Hostile       Green square   /   Neutral       Yellow quatrefoil   /   Unknown",
    "   LAYERS       Toggle Graphics, Units or Notes. Open Options to dim a layer or lock your edits.",
    "   PL COBALT       Drag a blue point, then Apply. Shift+click adds a point. Undo reverses a draft change."
] select _page);
if (_page >= 2) then {
    [] call mplus_fnc_openOverlay;
    if (_page == 2) then {[_d,"legend"] call mplus_fnc_overlayAction} else {
        private _list = _d displayCtrl 81418;
        private _line = (_d getVariable "showcase_ids") select 2;
        private _row = -1;
        for "_i" from 0 to (lbSize _list - 1) do {if (_list lbData _i == _line) exitWith {_row = _i}};
        if (_row < 0 || {(mplus_layerPrefs getOrDefault ["MAN",[true,false]]) select 1}) then {
            _caption ctrlSetText "   PL COBALT       Select Reset to restore the original lines and unlock the showcase layers.";
        } else {
            _list lbSetCurSel _row;
            [_d,"edit"] call mplus_fnc_overlayAction;
        };
    };
};
ctrlSetFocus _map;
_d setVariable ["showcase_busy",false];
diag_log format ["MPSHOW ready page %1 markers %2 map %3 legend %4 edit %5",_page,count mplus_overlays,visibleMap,(_d displayCtrl 81401) getVariable ["mplus_legend",false],(_d displayCtrl 81401) getVariable ["mplus_edit",""]];
