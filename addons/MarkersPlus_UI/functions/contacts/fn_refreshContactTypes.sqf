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
        _types lbSetText [_i,if (_key == "Infantry" && {_civilian}) then {"People"} else {_definition select 1}];
        private _appearance = [[1,_key,"","",_affiliation]] call mplus_fnc_contactAppearance;
        _types lbSetPicture [_i,getText (configFile >> "CfgMarkers" >> (_appearance select 0) >> "icon")];
    };
};
private _hint = switch (_types lbData (lbCurSel _types)) do {
    case "MotorizedInfantry": {"Motorized infantry: infantry transported by motor vehicles."};
    case "MechanizedInfantry": {"Mechanized infantry: infantry with armoured personnel carriers or infantry fighting vehicles."};
    case "Armour": {"Armour / tanks: a tank or armoured unit. Use Mechanized infantry for infantry with APCs/IFVs, or Artillery for guns and launchers."};
    case "Artillery": {"Artillery: guns, howitzers or rocket artillery, including self-propelled systems. Use Mortars for mortar units."};
    case "Vehicle": {"Vehicle (unspecified): use when the vehicle's role cannot be identified. This does not imply motorized infantry."};
    case "Air": {"Aircraft (unspecified): use when the aircraft type cannot be identified."};
    default {"Choose the observed unit type or role. Use Unknown when it cannot be identified."};
};
if (_civilian) then {_hint = _hint + " Civilian identification is retained; military roles use a generic civilian symbol."};
_types ctrlSetTooltip _hint;
_identification ctrlSetTooltip "Reported allegiance: Unknown, Friendly, Hostile or Civilians. Sharing and observation accuracy stay independent.";
