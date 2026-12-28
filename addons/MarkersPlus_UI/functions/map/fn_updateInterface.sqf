#include "\markersplus_ui\script_component.hpp"
disableSerialization;
private _show = missionNamespace getVariable ["mplus_showToolbar",true];
{
    private _display = findDisplay _x;
    if (!isNull _display) then {
        {(_display displayCtrl _x) ctrlShow _show} forEach [MP_BUTTON,MP_CONTACT_BUTTON,MP_OVERLAY_BUTTON,MP_GUIDE_BUTTON];
    };
} forEach ([12] + MP_BRIEFING_IDDS);
