#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display","_action"];
private _panel = _display displayCtrl MP_OVERLAY;
if (isNull _panel || {_panel getVariable ["mplus_busy",false]}) exitWith {};
private _details = _display displayCtrl MP_OV_DETAILS;
private _target = _display displayCtrl MP_OV_LAYER;
private _manager = _display displayCtrl MP_OV_MANAGER;
private _opacity = _display displayCtrl MP_OV_OPACITY;
private _visible = _display displayCtrl MP_OV_VISIBLE;
private _locked = _display displayCtrl MP_OV_LOCK;
private _hint = _display displayCtrl MP_OV_HINT;
if (_action == "toggle") exitWith {
    private _show = !(ctrlShown _details);
    _details ctrlShow _show;
    // Showing a controls group also shows every control inside it.
    if (_show) then {[_display] call mplus_fnc_overlayFields};
    (_display displayCtrl MP_OV_TOGGLE) ctrlSetText ([localize "STR_mplus_ov_Details",localize "STR_mplus_ov_DetailsHide"] select _show);
};
if (_action == "display") exitWith {
    mplus_overlayScale = [0.8,1,1.25,1.5] select lbCurSel (_display displayCtrl MP_OV_SIZE);
    mplus_overlayLabels = lbCurSel (_display displayCtrl MP_OV_LABELS);
    mplus_overlayMono = cbChecked (_display displayCtrl MP_OV_MONO);
    mplus_overlaySnap = cbChecked (_display displayCtrl MP_OV_SNAP);
};
if (_action == "add") exitWith {
    private _input = _display displayCtrl MP_OV_NEWLAYER;
    private _name = trim ctrlText _input;
    if (_name == "" || {_name regexMatch ".*[|\x00-\x1F].*"} || {mplus_layerNames findIf {toLower _x == toLower _name} >= 0}) exitWith {_hint ctrlSetText localize "STR_mplus_ov_BadLayer"};
    if (count mplus_layerKeys >= 64) exitWith {_hint ctrlSetText localize "STR_mplus_ov_LayerFull"};
    mplus_layerKeys pushBack ("@" + _name);
    mplus_layerNames pushBack _name;
    [_display,"sync"] call mplus_fnc_overlayOptions;
    _target lbSetCurSel (count mplus_layerKeys);
    _manager lbSetCurSel (count mplus_layerKeys - 1);
    _input ctrlSetText "";
};
_panel setVariable ["mplus_busy",true];
if (_action == "init") then {
    private _fill = {
        params ["_id","_values",["_index",0]];
        private _combo = _display displayCtrl _id;
        {_combo lbAdd _x} forEach _values;
        _combo lbSetCurSel _index;
    };
    [MP_OV_MOD,[localize "STR_mplus_ov_None",localize "STR_mplus_ov_HQ",localize "STR_mplus_ov_TF",localize "STR_mplus_ov_HQTF"]] call _fill;
    [MP_OV_STRENGTH,[localize "STR_mplus_ov_Normal",localize "STR_mplus_ov_Plus",localize "STR_mplus_ov_Minus",localize "STR_mplus_ov_Both"]] call _fill;
    [MP_OV_WIDTH,["3","5","7","9"],1] call _fill;
    [MP_OV_FILL,["0%","10%","20%","35%"]] call _fill;
    [MP_OV_OPACITY,["100%","75%","50%","25%"]] call _fill;
    [MP_OV_SIZE,["80%","100%","125%","150%"],[0.8,1,1.25,1.5] find mplus_overlayScale] call _fill;
    [MP_OV_LABELS,[localize "STR_mplus_ov_Smart",localize "STR_mplus_ov_AllLabels",localize "STR_mplus_ov_Hide"],mplus_overlayLabels] call _fill;
    (_display displayCtrl MP_OV_MONO) cbSetChecked mplus_overlayMono;
    (_display displayCtrl MP_OV_SNAP) cbSetChecked mplus_overlaySnap;
    _target lbAdd localize "STR_mplus_ov_Auto";
    _target lbSetCurSel 0;
};
if (_action in ["init","sync"]) then {
    for "_i" from lbSize _manager to (count mplus_layerNames - 1) do {
        _manager lbAdd (mplus_layerNames select _i);
        _target lbAdd (mplus_layerNames select _i);
    };
    if (_action == "init") then {_manager lbSetCurSel 3};
};
private _key = mplus_layerKeys select lbCurSel _manager;
if (_action in ["init","select"]) then {
    (mplus_layerPrefs getOrDefault [_key,[true,false,1]]) params ["_show","_lock","_alpha"];
    _visible cbSetChecked _show;
    _locked cbSetChecked _lock;
    _opacity lbSetCurSel (round (4 - 4 * _alpha));
};
_panel setVariable ["mplus_busy",false];
if (_action == "prefs") then {
    mplus_layerPrefs set [_key,[cbChecked _visible,cbChecked _locked,1 - 0.25 * lbCurSel _opacity]];
    [_display] call mplus_fnc_refreshOverlays;
};
