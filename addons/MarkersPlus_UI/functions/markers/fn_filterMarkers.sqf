#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display"];
if (_display getVariable ["mplus_initializing",true]) exitWith {};
private _panel = _display displayCtrl MP_PANEL;
if (isNull _panel) exitWith {};
private _grid = _panel controlsGroupCtrl MP_GRID;
private _selected = _display getVariable ["mplus_selectedType","mplus_aapoint"];
private _search = toLower ctrlText (_panel controlsGroupCtrl MP_SEARCH);
private _categories = _panel controlsGroupCtrl MP_CATEGORY;
private _category = _categories lbData (lbCurSel _categories);
private _favorites = profileNamespace getVariable ["mplus_favorites",[]];
private _pool = _grid getVariable ["mplus_tiles",[]];
private _markers = (missionNamespace getVariable ["mplus_markerLibrary",[]]) select {
    _x params ["_sortName","_class","_name","_icon","_markerCategory"];
    (_category == "" || {_category == "common" && {_search != "" || {_class in MP_COMMON}}} || {_category == _markerCategory} || {_category == "favorites" && {_class in _favorites}}) && {
        _search == "" || {(_sortName find _search) >= 0} || {(toLower _class find _search) >= 0}
    }
};
// Filtering while editing must not silently choose and save another symbol.
if ((_display getVariable ["mplus_selectedMarker",""]) == "" && {_markers findIf {(_x select 1) == _selected} < 0}) then {
    _selected = if (_markers isEqualTo []) then {""} else {(_markers select 0) select 1};
};
_display setVariable ["mplus_selectedType",_selected];
private _tiles = [];
{
    _x params ["_sortName","_class","_name","_icon"];
    private _tile = _pool param [_forEachIndex,controlNull];
    if (isNull _tile) then {
        _tile = _display ctrlCreate ["mplus_IconTile",-1,_grid];
        _pool pushBack _tile;
        _tile ctrlAddEventHandler ["MouseButtonDown",{
            params ["_tile","_button"];
            if (_button != 1) exitWith {false};
            [_tile] call mplus_fnc_toggleFavorite;
            true
        }];
        _tile ctrlAddEventHandler ["ButtonClick",{_this call mplus_fnc_chooseSymbol}];
        _tile ctrlAddEventHandler ["MouseEnter",{
            private _tile = _this select 0;
            [ctrlParent _tile,_tile getVariable ["mplus_type",""]] call mplus_fnc_showPurpose;
        }];
        _tile ctrlAddEventHandler ["MouseExit",{[ctrlParent (_this select 0)] call mplus_fnc_showPurpose}];
    };
    _tile ctrlShow true;
    _tile setVariable ["mplus_type",_class];
    _tile ctrlSetText _icon;
    private _favorite = _class in _favorites;
    _tile ctrlSetTooltip format [if (_favorite) then {localize "STR_mplus_ui_RightClickToRemoveFavorite"} else {localize "STR_mplus_ui_RightClickToAddFavorite"},_name];
    _tile ctrlSetTextColor ([[MP_TEXT,1],[MP_ACCENT,1]] select _favorite);
    _tile ctrlSetPosition [(_forEachIndex % 5) * 0.042 * MP_UI_W,
        floor (_forEachIndex / 5) * 0.050 * safeZoneH,0.038 * MP_UI_W,0.046 * safeZoneH];
    _tile ctrlCommit 0;
    _tile ctrlSetBackgroundColor ([[MP_SLOT,1],[MP_SELECTED,1]] select (_class == _selected));
    _tiles pushBack _tile;
} forEach _markers;
for "_i" from count _tiles to (count _pool - 1) do {(_pool select _i) ctrlShow false};
_grid setVariable ["mplus_tiles",_pool];
_display setVariable ["mplus_gridTiles",_tiles];
// Filtering must not disable duplicating a selected personal vanilla icon.
(_panel controlsGroupCtrl MP_PLACE) ctrlEnable (_selected != "");
private _empty = _panel controlsGroupCtrl MP_GRID_EMPTY;
_empty ctrlShow (_tiles isEqualTo []);
_empty ctrlSetText (if (_category == "favorites" && {_search == ""}) then {
    ([localize "STR_mplus_ui_NoFavoritesYet",localize "STR_mplus_ui_ChooseAllMarkersAndRight"] joinString toString [10])
} else {([localize "STR_mplus_ui_NoMatchingMarkers",localize "STR_mplus_ui_ClearTheSearchOrChoose"] joinString toString [10])});
if (_tiles isNotEqualTo []) then {
    private _hint = if ((_display getVariable ["mplus_selectedMarker",""]) != "") then {
        localize "STR_mplus_ui_EditsSaveAutomaticallyAltDrag"
    } else {
        if (_display getVariable ["mplus_placing",false]) then {localize "STR_mplus_ui_ClickPlacesHoldDragRotates"} else {localize "STR_mplus_ui_ChooseAnIconThenClick"}
    };
    (_panel controlsGroupCtrl MP_STATUS) ctrlSetText _hint;
} else {
    [_display,false] call mplus_fnc_setPlacement;
    (_panel controlsGroupCtrl MP_STATUS) ctrlSetText (if ((_display getVariable ["mplus_selectedMarker",""]) != "") then {localize "STR_mplus_ui_EditsSaveAutomaticallyDuplicateCopies"} else {localize "STR_mplus_ui_RightClickAnIconTo"});
};
[_display] call mplus_fnc_showPurpose;
