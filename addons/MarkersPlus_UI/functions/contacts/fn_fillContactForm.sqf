#include "\markersplus_ui\script_component.hpp"
disableSerialization;
// Load a record into the report form. The channel is fixed once a report exists.
params ["_display","_marker","_record"];
private _fillCombo = {
    params ["_id","_values","_selected"];
    private _ctrl = _display displayCtrl _id;
    lbClear _ctrl;
    {private _row = _ctrl lbAdd ([_x] call mplus_fnc_contactValueName); _ctrl lbSetData [_row,_x]; if (_x == _selected) then {_ctrl lbSetCurSel _row}} forEach _values;
};
private _typeControl = _display displayCtrl MP_CONTACT_TYPE;
lbClear _typeControl;
_display setVariable ["mplus_contactIconsFor",objNull];
{
    _x params ["_key","_name"];
    private _row = _typeControl lbAdd _name;
    _typeControl lbSetData [_row,_key];
    if (_key == (_record select 1)) then {_typeControl lbSetCurSel _row};
} forEach (call mplus_fnc_contactTypes);
[MP_CONTACT_ACTIVITY,["Unknown","Stationary","Moving","Firing"],_record select 3] call _fillCombo;
[MP_CONTACT_AFFILIATION,["Unknown","Friendly","Hostile","Civilians"],_record select 4] call _fillCombo;
[MP_CONTACT_ACCURACY,["Estimated","Precise"],_record select 5] call _fillCombo;
[MP_CONTACT_MOVEMENT,["Unknown","N","NE","E","SE","S","SW","W","NW"],_record select 6] call _fillCombo;
(_display displayCtrl MP_CONTACT_COUNT) ctrlSetText (_record select 2);
(_display displayCtrl MP_CONTACT_ESTIMATE) cbSetChecked (_record param [13,false]);
(_display displayCtrl MP_CONTACT_NOTE) ctrlSetText (_record select 7);
(_display displayCtrl MP_CONTACT_TIME) ctrlSetText (_record select 8);
private _channels = _display displayCtrl MP_CONTACT_CHANNEL;
lbClear _channels;
private _selectedChannel = if (_marker == "") then {missionNamespace getVariable ["mplus_contactChannel",1]} else {[_marker] call mplus_fnc_markerChannel};
{
    _x params ["_label","_channel"];
    if ([_channel] call mplus_fnc_channelAvailable || {_marker != "" && {_channel == _selectedChannel}}) then {
        private _row = _channels lbAdd _label; _channels lbSetValue [_row,_channel];
        if (_channel == _selectedChannel) then {_channels lbSetCurSel _row};
    };
} forEach [[(["STR_mplus_ui_LocalOnlyYou"] call mplus_fnc_text),-2],[(["STR_mplus_ui_Side"] call mplus_fnc_text),1],[(["STR_mplus_ui_Group"] call mplus_fnc_text),3],[(["STR_mplus_ui_Command"] call mplus_fnc_text),2],[(["STR_mplus_ui_Vehicle"] call mplus_fnc_text),4],[(["STR_mplus_ui_GlobalEveryone"] call mplus_fnc_text),0]];
if (lbCurSel _channels < 0) then {_channels lbSetCurSel 0};
_channels ctrlEnable (_marker == "");
