disableSerialization;
params ["_control",["_tool","markers"]];
private _lines = [localize "STR_mplus_ui_Controls"];
{
    _x params ["_action","_label"];
    private _entry = ["MarkersPlus",_action] call CBA_fnc_getKeybind;
    private _keys = [];
    if (!isNil "_entry") then {
        {
            _x params ["_key","_modifiers"];
            if (_key >= 0) then {
                private _parts = [];
                if (_modifiers select 1) then {_parts pushBack "Ctrl"};
                if (_modifiers select 0) then {_parts pushBack "Shift"};
                if (_modifiers select 2) then {_parts pushBack "Alt"};
                _parts pushBack (keyName _key);
                _keys pushBack (_parts joinString "+");
            };
        } forEach (_entry select 8);
    };
    _lines pushBack format ["%1: %2",_label,if (_keys isEqualTo []) then {localize "STR_mplus_ui_Unbound"} else {_keys joinString ", "}];
} forEach [["togglePanel",localize "STR_mplus_ui_ToggleMarkerPanel"],["overlays",(["STR_mplus_ov_Overlays"] call mplus_fnc_text)],["contactReport",(["STR_mplus_ui_OpenContactReport"] call mplus_fnc_text)],["contactList",(["STR_mplus_ui_ToggleContactList"] call mplus_fnc_text)],["savedPlans",localize "STR_mplus_ui_OpenSavedPlans"],["focusSearch",localize "STR_mplus_ui_FocusMarkerSearch"]];
_lines pushBack "";
if (_tool == "markers") then {
    _lines append [(["STR_mplus_ui_ClickPlaceMarkerTickKeep"] call mplus_fnc_text),format [localize "STR_mplus_ui_HoldSAndAimRotate",missionNamespace getVariable ["mplus_rotationDelay",0.5]],localize "STR_mplus_ui_HoldAnExistingMarkerAnd",localize "STR_mplus_ui_AltDoubleClickNextNumbered",localize "STR_mplus_ui_RightClickAnIconToggle",localize "STR_mplus_ui_DeleteDeleteSelectedMarker"];
};
if (_tool == "contacts") then {_lines append [localize "STR_mplus_ui_ClickMapChooseReportLocation",localize "STR_mplus_ui_ClickAReportMarkerOpen",localize "STR_mplus_ui_ListBrowseReceivedReports",localize "STR_mplus_ui_UpdateReportSubmitChanges"]};
if (_tool != "plans") then {_lines append [localize "STR_mplus_ui_AltDragACEMarkerMovement",localize "STR_mplus_ui_EscCancelPlacementPickingThen"]};
_lines pushBack localize "STR_mplus_ui_ConfigureShortcutsInControlsConfigure";
_control ctrlSetTooltip (_lines joinString toString [10]);
