#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display",["_rebuildTerrains",true]];
_display setVariable ["mplus_plansInit",true];
private _plans = call mplus_fnc_savedPlans;
private _terrainControl = _display displayCtrl MP_PLAN_TERRAIN;
private _terrain = _display getVariable ["mplus_planSelectTerrain",_terrainControl lbData (lbCurSel _terrainControl)];
_display setVariable ["mplus_planSelectTerrain",nil];
if (_terrain == "") then {_terrain = worldName};
if (_rebuildTerrains) then {
    private _terrains = [worldName];
    {_terrains pushBackUnique (_x select 1)} forEach _plans;
    _terrains sort true;
    lbClear _terrainControl;
    {
        private _label = getText (configFile >> "CfgWorlds" >> _x >> "description");
        if (_label == "") then {_label = _x};
        if (_x == worldName) then {_label = format [localize "STR_mplus_ui_Current",_label]};
        private _row = _terrainControl lbAdd _label;
        _terrainControl lbSetData [_row,_x];
        if (_x == _terrain) then {_terrainControl lbSetCurSel _row};
    } forEach _terrains;
    if (lbCurSel _terrainControl < 0) then {_terrainControl lbSetCurSel (_terrains find worldName)};
};
_terrain = _terrainControl lbData (lbCurSel _terrainControl);
private _list = _display displayCtrl MP_PLAN_LIST;
private _selectedName = _display getVariable ["mplus_planSelectName",_list lbData (lbCurSel _list)];
_display setVariable ["mplus_planSelectName",nil];
lbClear _list;
private _rows = [];
{if ((_x select 1) == _terrain) then {_rows pushBack [toLower (_x select 2),_forEachIndex]}} forEach _plans;
_rows sort true;
{
    private _index = _x select 1;
    private _plan = _plans select _index;
    private _row = _list lbAdd format ["%1 (%2)",_plan select 2,count (_plan select 3)];
    _list lbSetValue [_row,_index];
    _list lbSetData [_row,_plan select 2];
    if ((_plan select 2) == _selectedName) then {_list lbSetCurSel _row};
} forEach _rows;
if (lbCurSel _list < 0 && {lbSize _list > 0}) then {_list lbSetCurSel 0};
private _empty = _display displayCtrl MP_PLAN_EMPTY;
_empty ctrlShow (lbSize _list == 0);
_empty ctrlSetText ([localize "STR_mplus_ui_NoSavedPlansOnThis",localize "STR_mplus_ui_PlaceYourMarkersEnterA",localize "STR_mplus_ui_YouCanAlsoImportA"] joinString toString [10]);
private _scope = _display displayCtrl MP_PLAN_SCOPE;
if (lbSize _scope == 0) then {
    private _selected = missionNamespace getVariable ["mplus_planScope",0];
    {_scope lbAdd _x} forEach [localize "STR_mplus_ui_MyMarkers",localize "STR_mplus_ui_AllVisible"];
    {
        private _row = _scope lbAdd format [localize "STR_mplus_ov_LayerPlan",_x];
        _scope lbSetData [_row,mplus_layerKeys select _forEachIndex];
    } forEach mplus_layerNames;
    _scope lbSetCurSel _selected;
};
private _channels = _display displayCtrl MP_PLAN_CHANNEL;
if (lbSize _channels == 0) then {
    {
        _x params ["_label","_channel"];
        if ([_channel] call mplus_fnc_channelAvailable) then {
            private _row = _channels lbAdd _label;
            _channels lbSetValue [_row,_channel];
        };
    } forEach [[(["STR_mplus_ui_LocalOnlyYou"] call mplus_fnc_text),-2],[(["STR_mplus_ui_Side"] call mplus_fnc_text),1],[(["STR_mplus_ui_Group"] call mplus_fnc_text),3],[(["STR_mplus_ui_Command"] call mplus_fnc_text),2],[(["STR_mplus_ui_Vehicle"] call mplus_fnc_text),4],[(["STR_mplus_ui_GlobalEveryone"] call mplus_fnc_text),0]];
    _channels lbSetCurSel 0;
};
(_display displayCtrl 81111) ctrlEnable (_terrain == worldName && {lbSize _list > 0});
(_display displayCtrl 81112) ctrlEnable ((missionNamespace getVariable ["mplus_lastPlanLoad",[]]) isNotEqualTo []);
(_display displayCtrl 81114) ctrlEnable (lbSize _list > 0);
(_display displayCtrl 81115) ctrlEnable (lbSize _list > 0);
_display setVariable ["mplus_plansInit",false];
[_display,"select"] call mplus_fnc_planAction;
