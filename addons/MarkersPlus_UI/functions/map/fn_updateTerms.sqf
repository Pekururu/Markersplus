#include "\markersplus_ui\script_component.hpp"
// Refresh text that outlives a panel. Custom layer names follow the built-in ones and stay as typed.
disableSerialization;
{
    mplus_layerNames set [_forEachIndex,["STR_mplus_ov_" + _x] call mplus_fnc_text];
} forEach ["Friendly","Hostile","Intel","Manoeuvre","Fires","Logistics","Medical","Notes"];
// Rebuild the toolbar and its tooltips the next time the map or a panel opens.
{
    private _display = findDisplay _x;
    if (!isNull _display) then {_display setVariable ["mplus_toolbarColors",[]]};
} forEach ([12] + MP_BRIEFING_IDDS);
// Drawing names on the map follow the wording too. Startup indexes them after this.
if (!isNil "mplus_overlays") then {{[_x] call mplus_fnc_indexOverlay} forEach keys mplus_overlays};
