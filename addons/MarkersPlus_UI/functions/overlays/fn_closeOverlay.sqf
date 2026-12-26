#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display"];
private _panel = _display displayCtrl MP_OVERLAY;
if (isNull _panel) exitWith {};
_panel ctrlShow false;
private _details = _display displayCtrl MP_OV_DETAILS;
_details ctrlShow false;
[{
    params ["_panel","_details"];
    if (!isNull _details) then {ctrlDelete _details};
    if (!isNull _panel) then {ctrlDelete _panel};
    call mplus_fnc_updateMapGestures;
},[_panel,_details]] call CBA_fnc_execNextFrame;
