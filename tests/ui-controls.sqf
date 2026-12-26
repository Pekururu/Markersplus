// Execute Local with the marker library open, no active selection or filter.
disableSerialization;
private _d = call mplus_fnc_mapDisplay;
private _panel = _d displayCtrl 81001;
if (isNull _panel) exitWith {["Open the marker panel first"]};
private _failures = [];
{
    _x params ["_class","_sounds"];
    {
        private _sound = getArray (configFile >> _class >> _x);
        if (_sound isNotEqualTo ["",0,1]) then {_failures pushBack [_class,_x,_sound]};
    } forEach _sounds;
} forEach [
    ["mplus_Button",["soundEnter","soundPush","soundClick","soundEscape"]],
    ["mplus_IconTile",["soundEnter","soundClick"]],
    ["mplus_MapTool",["soundEnter","soundClick"]],
    ["mplus_Checkbox",["soundClick","soundPush"]],
    ["mplus_List",["soundSelect"]],
    ["mplus_Reports",["soundSelect"]],
    ["mplus_Combo",["soundSelect","soundExpand","soundCollapse"]]
];
private _search = _panel controlsGroupCtrl 81010;
private _before = _d getVariable ["mplus_gridTiles",[]];
private _selected = _d getVariable ["mplus_selectedType",""];
_search ctrlSetText "zzzzzzzz";
[_d] call mplus_fnc_filterMarkers;
if (_before findIf {isNull _x || {ctrlShown _x}} >= 0) then {_failures pushBack "Filter should hide and reuse tiles"};
_search ctrlSetText "";
_d setVariable ["mplus_selectedType",_selected];
[_d] call mplus_fnc_filterMarkers;
if (_before isEqualTo [] || {_before isNotEqualTo (_d getVariable ["mplus_gridTiles",[]])}) then {_failures pushBack "Replaced tiles"};
private _rgba = ["ColorBlack"] call mplus_fnc_markerColor;
_rgba set [3,0];
if (((["ColorBlack"] call mplus_fnc_markerColor) select 3) == 0) then {_failures pushBack "Preview mutated cache"};
diag_log format ["MarkersPlus UI failures: %1",_failures];
_failures
