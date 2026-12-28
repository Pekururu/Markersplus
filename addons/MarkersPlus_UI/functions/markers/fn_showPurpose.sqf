#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display",["_type",""]];
private _panel = _display displayCtrl MP_PANEL;
if (isNull _panel) exitWith {};
if (_type == "") then {_type = _display getVariable ["mplus_selectedType",""]};
private _text = localize "STR_mplus_ui_NoMatchingMarkers";
private _name = "";
if (_type != "") then {
    private _config = configFile >> "CfgMarkers" >> _type;
    _name = getText (_config >> "name");
    _text = [getTextRaw (_config >> "mplus_purpose")] call mplus_fnc_text;
    if (_text == "") then {_text = localize "STR_mplus_ui_MapIconChooseASymbol"};
};
(_panel controlsGroupCtrl MP_PURPOSE_NAME) ctrlSetText _name;
(_panel controlsGroupCtrl MP_PURPOSE) ctrlSetText _text;

private _selectedType = _display getVariable ["mplus_selectedType",""];
private _favoriteButton = _panel controlsGroupCtrl MP_FAVORITE;
_favoriteButton setVariable ["mplus_type",_selectedType];
private _favorite = _selectedType in (profileNamespace getVariable ["mplus_favorites",[]]);
_favoriteButton ctrlSetText (["+","*"] select _favorite);
_favoriteButton ctrlSetTextColor ([[MP_TEXT,1],[MP_ACCENT,1]] select _favorite);
_favoriteButton ctrlSetTooltip ([localize "STR_mplus_ui_AddSelectedSymbolToFavorites",localize "STR_mplus_ui_RemoveSelectedSymbolFromFavorites"] select _favorite);
_favoriteButton ctrlEnable ((_selectedType find "mplus_") == 0);
