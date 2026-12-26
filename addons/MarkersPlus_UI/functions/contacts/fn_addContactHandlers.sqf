#include "\markersplus_ui\script_component.hpp"
disableSerialization;
// Drawing and input for one report panel. fn_closeContacts removes these handlers.
params ["_display"];
private _map = _display displayCtrl 51;
private _draw = _map ctrlAddEventHandler ["Draw",{_this call mplus_fnc_drawContact}];
_display setVariable ["mplus_contactDraw",_draw];
private _key = _display displayAddEventHandler ["KeyDown",{
    params ["_display","_key"];
    if (_key != 1) exitWith {false};
    if (_display getVariable ["mplus_contactPicking",false]) then {
        _display setVariable ["mplus_contactPicking",false];
        _display setVariable ["mplus_contactDown",[]];
        (_display displayCtrl MP_CONTACT_STATUS) ctrlSetText "Picking cancelled. Click the location button to resume.";
    } else {[_display] call mplus_fnc_closeContacts};
    true
}];
_display setVariable ["mplus_contactKey",_key];
private _release = _display displayAddEventHandler ["MouseButtonUp",{
    params ["_display","_button"];
    if (_button == 0) then {
        [{params ["_display"]; if (!isNull _display) then {_display setVariable ["mplus_contactDown",[]]}},[_display]] call CBA_fnc_execNextFrame;
    };
    false
}];
_display setVariable ["mplus_contactRelease",_release];
