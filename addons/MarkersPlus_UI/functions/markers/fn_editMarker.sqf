#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display","_action",["_options",[]]];
private _panel = _display displayCtrl MP_PANEL;
if (isNull _panel) exitWith {};
private _marker = _display getVariable ["mplus_selectedMarker",""];
if !([_marker] call mplus_fnc_canEditMarker) exitWith {
    [_display,""] call mplus_fnc_selectMarker;
    (_panel controlsGroupCtrl MP_STATUS) ctrlSetText localize "STR_mplus_ui_MarkerNoLongerAvailableSelect";
};
private _local = [_marker] call mplus_fnc_isLocalMarker;
private _channel = [_marker] call mplus_fnc_markerChannel;
if !([_channel] call mplus_fnc_channelAvailable) exitWith {
    [_display,false] call mplus_fnc_setPlacement;
    (_panel controlsGroupCtrl MP_STATUS) ctrlSetText localize "STR_mplus_ui_OriginalSharingChannelIsUnavailable";
};
switch _action do {
    case "duplicate": {
        [_display] call mplus_fnc_liveEdit;
        // Copy the current saved properties, including appearance not exposed by the panel.
        [_display,_marker] call mplus_fnc_selectMarker;
        private _style = [(markerSize _marker) select 0,+(markerSize _marker),markerAlpha _marker,markerShadow _marker];
        private _options = [_display] call mplus_fnc_readOptions;
        if (_options isEqualTo []) exitWith {
            (_panel controlsGroupCtrl MP_STATUS) ctrlSetText localize "STR_mplus_ui_ChooseASizeBetween0";
        };
        [_display,"",true] call mplus_fnc_selectMarker;
        _display setVariable ["mplus_duplicateStyle",_style];
        [_display,true] call mplus_fnc_setPlacement;
        (_panel controlsGroupCtrl MP_TITLE) ctrlSetText localize "STR_mplus_ui_DuplicateMarker";
        (_panel controlsGroupCtrl MP_STATUS) ctrlSetText localize "STR_mplus_ui_ClickToPlaceTheCopy";
    };
    case "update": {
        if (_options isEqualTo []) exitWith {};
        _options params ["_type","_text","_color","_size","_direction"];
        _marker setMarkerTypeLocal _type;
        _marker setMarkerColorLocal _color;
        if (_size != (markerSize _marker select 0)) then {_marker setMarkerSizeLocal [_size,_size]};
        _marker setMarkerDirLocal _direction;
        _marker setMarkerTextLocal _text;
        // Keep slider drags and typing local; other players get one update after a pause.
        if (!_local) then {
            _display setVariable ["mplus_pendingSync",_marker];
            _display setVariable ["mplus_syncDue",diag_tickTime + 0.3];
        };
        (_panel controlsGroupCtrl MP_STATUS) ctrlSetText localize "STR_mplus_ui_ChangesSavedAutomaticallyAltDrag";
    };
    case "delete": {
        if (_local) then {deleteMarkerLocal _marker} else {deleteMarker _marker};
        [_marker] call mplus_fnc_untrackMarker;
        [_display,""] call mplus_fnc_selectMarker;
        (_panel controlsGroupCtrl MP_STATUS) ctrlSetText localize "STR_mplus_ui_MarkerDeleted";
    };
};
