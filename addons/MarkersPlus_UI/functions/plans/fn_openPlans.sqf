#include "\markersplus_ui\script_component.hpp"
disableSerialization;
if (!hasInterface || {isNull player} || {dialog} || {!isNull findDisplay MP_PLANS_DISPLAY}) exitWith {};
private _display = call mplus_fnc_mapDisplay;
if (!isNull _display) then {
    [_display] call mplus_fnc_liveEdit;
    [_display] call mplus_fnc_syncEdits;
    [_display,false] call mplus_fnc_setPlacement;
    _display setVariable ["mplus_mouseDown",[]];
};
// Preserve the open map form’s colors for subsequent edits.
private _parentColors = mplus_colors;
mplus_colors = call mplus_fnc_colors;
// Keep plans above their map in both the briefing and the running mission.
if (!isNull _display) then {_display createDisplay "mplus_Plans"} else {createDialog "mplus_Plans"};
mplus_colors = _parentColors;
[(findDisplay MP_PLANS_DISPLAY) displayCtrl MP_PLAN_CONTROLS,"plans"] call mplus_fnc_controlsHint;
