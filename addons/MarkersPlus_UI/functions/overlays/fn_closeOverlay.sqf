#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display"];
private _panel = _display displayCtrl MP_OVERLAY;
if (isNull _panel) exitWith {};
_panel ctrlShow false;
[{
    params ["_panel"];
    if (!isNull _panel) then {ctrlDelete _panel};
    call mplus_fnc_updateMapGestures;
},[_panel]] call CBA_fnc_execNextFrame;
