#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_dialog"];
private _mapDisplay = displayParent _dialog;
if (isNull _mapDisplay || {!(ctrlIDD _mapDisplay in ([12] + MP_BRIEFING_IDDS))}) exitWith {false};
if (diag_tickTime < (_mapDisplay getVariable ["mplus_numberedDialogUntil",-1])) exitWith {
    _mapDisplay setVariable ["mplus_numberedDialogUntil",-1];
    _dialog setVariable ["mplus_routed",true];
    _dialog closeDisplay 2;
    true
};
private _mouseOver = ctrlMapMouseOver (_mapDisplay displayCtrl 51);
if ((_mouseOver param [0,""]) != "marker") exitWith {false};
private _marker = _mouseOver param [1,""];
if !([_marker] call mplus_fnc_canEditMarker || {[_marker] call mplus_fnc_isContact}) exitWith {false};
_dialog setVariable ["mplus_routed",true];
[{
    params ["_dialog","_marker"];
    if (!isNull _dialog) then {_dialog closeDisplay 2};
    private _display = call mplus_fnc_mapDisplay;
    if (isNull _display) exitWith {};
    if ([_marker] call mplus_fnc_isContact) exitWith {[_marker] call mplus_fnc_openContacts};
    if ([_marker] call mplus_fnc_canEditMarker) then {
        [true] call mplus_fnc_togglePanel;
        [_display,_marker] call mplus_fnc_selectMarker;
    };
},[_dialog,_marker]] call CBA_fnc_execNextFrame;
true
