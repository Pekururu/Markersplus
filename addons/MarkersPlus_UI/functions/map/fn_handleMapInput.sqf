#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_mode","_event"];
_event params ["_map","_button","_x","_y","_shift","_ctrl","_alt"];
private _display = ctrlParent _map;
if (!isNull (_display displayCtrl MP_OVERLAY)) exitWith {[_mode,_event] call mplus_fnc_overlayInput};
if (!isNull (_display displayCtrl MP_CONTACT_PANEL)) exitWith {[_mode,_event] call mplus_fnc_contactMapInput};
private _panel = _display displayCtrl MP_PANEL;
if (isNull _panel) then {_panel = _display displayCtrl MP_GUIDE};
// Ignore panel clicks; numbered placement shares ACE's Alt-double-click gesture.
private _overPanel = false;
if (!isNull _panel) then {
    (ctrlPosition _panel) params ["_px","_py","_pw","_ph"];
    _overPanel = _x >= _px && {_x <= _px + _pw} && {_y >= _py} && {_y <= _py + _ph};
};
if (_overPanel) exitWith {
    _display setVariable ["mplus_mouseDown",[]];
    true
};
_panel = _display displayCtrl MP_PANEL;
(ctrlPosition _map) params ["_mx","_my","_mw","_mh"];
if (_x < _mx || {_x > _mx + _mw} || {_y < _my} || {_y > _my + _mh} || {
    _button != 0
}) exitWith {
    _display setVariable ["mplus_mouseDown",[]];
    false
};
if (!isNull _panel && {_mode == "double"} && {_alt} && {!_shift && {!_ctrl}}) exitWith {
    _display setVariable ["mplus_mouseDown",[]];
    // The engine may still open its marker dialog after the control event.
    _display setVariable ["mplus_numberedDialogUntil",diag_tickTime + 0.25];
    call mplus_fnc_suppressMarkerDialog;
    private _overMarker = ([_map,[_x,_y]] call mplus_fnc_markerAtCursor) != "" || {
        ((ctrlMapMouseOver _map) param [0,""]) == "marker"
    };
    if (_overMarker) exitWith {
        (_panel controlsGroupCtrl MP_STATUS) ctrlSetText localize "STR_mplus_ui_AltDoubleClickAnEmpty";
        true
    };
    [_display,_map ctrlMapScreenToWorld [_x,_y]] call mplus_fnc_placeNumbered;
    true
};
if (_shift || {_ctrl || _alt}) exitWith {
    _display setVariable ["mplus_mouseDown",[]];
    false
};
private _placing = _display getVariable ["mplus_placing",false];
if (_mode == "double") exitWith {
    if (_placing || {diag_tickTime - (_display getVariable ["mplus_lastPlaced",-1]) < 0.3}) exitWith {true};
    private _marker = [_map,[_x,_y]] call mplus_fnc_markerAtCursor;
    if (_marker == "") exitWith {false};
    call mplus_fnc_suppressMarkerDialog;
    if ([_marker] call mplus_fnc_isContact) then {[_marker] call mplus_fnc_openContacts} else {
        [true] call mplus_fnc_togglePanel; [_display,_marker] call mplus_fnc_selectMarker;
    };
    true
};
if (_mode == "down") exitWith {
    private _marker = [_map,[_x,_y]] call mplus_fnc_markerAtCursor;
    // With the panel closed this press may start a map drag; wait for a clean click.
    private _rotateExisting = !isNull _panel && {_marker != ""} && {[_marker] call mplus_fnc_canEditMarker};
    if (_rotateExisting) then {
        [_display,_marker] call mplus_fnc_selectMarker;
    };
    _display setVariable ["mplus_mouseDown",[_x,_y,diag_tickTime,
        _map ctrlMapScreenToWorld [_x,_y],_marker]];
    _placing || _rotateExisting
};
private _down = _display getVariable ["mplus_mouseDown",[]];
private _rotation = [_map,[_x,_y]] call mplus_fnc_rotationGesture;
_display setVariable ["mplus_mouseDown",[]];
if (_down isEqualTo []) exitWith {_placing};
if (_rotation isNotEqualTo []) exitWith {
    _rotation params ["_position","_direction"];
    private _marker = _down select 4;
    if (_marker == "") then {
        [_display,_position,_direction] call mplus_fnc_placeMarker;
    } else {
        if ([_marker] call mplus_fnc_canEditMarker) then {
            if ([_marker] call mplus_fnc_isLocalMarker) then {_marker setMarkerDirLocal _direction} else {_marker setMarkerDir _direction};
            [_marker] call mplus_fnc_syncAceMarker;
            [_display,_marker] call mplus_fnc_selectMarker;
        };
    };
    true
};
if ((_down select [0,2]) distance2D [_x,_y] >= 0.008 * MP_UI_W) exitWith {_placing};
// A long press is not a click: leave the closed panel closed.
if (isNull _panel && {diag_tickTime - (_down select 2) >= (missionNamespace getVariable ["mplus_rotationDelay",0.5])}) exitWith {false};
private _marker = [_map,[_x,_y]] call mplus_fnc_markerAtCursor;
if (isNull _panel && {_marker != (_down select 4)}) exitWith {false};
if (_marker != "") exitWith {
    if ([_marker] call mplus_fnc_isContact) then {[_marker] call mplus_fnc_openContacts} else {
        [true] call mplus_fnc_togglePanel; [_display,_marker] call mplus_fnc_selectMarker;
    };
    true
};
if (!_placing) exitWith {
    if (!isNull _panel) then {[_display,""] call mplus_fnc_selectMarker};
    false
};
[_display,_map ctrlMapScreenToWorld [_x,_y]] call mplus_fnc_placeMarker;
true
