#include "\markersplus_ui\script_component.hpp"
disableSerialization;
// The map in use: a briefing screen before mission start, otherwise the open in-game map.
private _briefing = displayNull;
if (!isMultiplayer || {getClientStateNumber < 10}) then {
    {
        if (!isNull findDisplay _x) exitWith {_briefing = findDisplay _x};
    } forEach MP_BRIEFING_IDDS;
};
if (!isNull _briefing) exitWith {_briefing};
if (visibleMap) then {findDisplay 12} else {displayNull}
