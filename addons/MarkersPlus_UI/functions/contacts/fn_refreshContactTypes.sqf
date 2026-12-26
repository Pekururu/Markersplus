#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display"];
// Change only the displayed wording: keep the stored type, count and activity intact.
private _identification = _display displayCtrl MP_CONTACT_AFFILIATION;
private _affiliation = _identification lbData (lbCurSel _identification);
private _civilian = _affiliation == "Civilians";
private _types = _display displayCtrl MP_CONTACT_TYPE;
// Type names and icons only depend on identification, so typing does not rebuild them.
if (_affiliation isNotEqualTo (_display getVariable ["mplus_contactIconsFor",objNull])) then {
    _display setVariable ["mplus_contactIconsFor",_affiliation];
    private _definitions = call mplus_fnc_contactTypes;
    for "_i" from 0 to (lbSize _types - 1) do {
        private _key = _types lbData _i;
        private _index = _definitions findIf {(_x select 0) == _key};
        private _definition = _definitions select (_index max 0);
        _types lbSetText [_i,if (_key == "Infantry" && {_civilian}) then {localize "STR_mplus_ui_People"} else {_definition select 1}];
        private _appearance = [[1,_key,"","",_affiliation]] call mplus_fnc_contactAppearance;
        _types lbSetPicture [_i,getText (configFile >> "CfgMarkers" >> (_appearance select 0) >> "icon")];
    };
};
private _hint = switch (_types lbData (lbCurSel _types)) do {
    case "MotorizedInfantry": {localize "STR_mplus_ui_MotorizedInfantryInfantryTransportedBy"};
    case "MechanizedInfantry": {localize "STR_mplus_ui_MechanizedInfantryInfantryWithArmoured"};
    case "Armour": {localize "STR_mplus_ui_ArmourTanksATankOr"};
    case "Artillery": {localize "STR_mplus_ui_ArtilleryGunsHowitzersOrRocket"};
    case "Vehicle": {localize "STR_mplus_ui_VehicleUnspecifiedUseWhenThe"};
    case "Air": {localize "STR_mplus_ui_AircraftUnspecifiedUseWhenThe"};
    default {localize "STR_mplus_ui_ChooseTheObservedUnitType"};
};
if (_civilian) then {_hint = _hint + " " + localize "STR_mplus_ui_CivilianIdentificationIsRetainedMilitary"};
_types ctrlSetTooltip _hint;
_identification ctrlSetTooltip localize "STR_mplus_ui_ReportedAllegianceUnknownFriendlyHostile";
