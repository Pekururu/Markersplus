#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display"];
if (isNull _display || {isNull (_display displayCtrl 51)}) exitWith {};
// Opening any tool closes the guide.
if (!isNull (_display displayCtrl MP_GUIDE)) then {["close"] call mplus_fnc_guide};
mplus_colorCache = createHashMap;
// Recreate only the toolbar when its palette changes. Map input handlers persist.
mplus_colors = call mplus_fnc_colors;
private _attached = !isNull (_display displayCtrl MP_BUTTON);
if (_attached && {_display getVariable ["mplus_toolbarColors",[]] isEqualTo mplus_colors}) exitWith {};
if (_attached) then {
    {ctrlDelete (_display displayCtrl _x)} forEach [MP_BUTTON,MP_CONTACT_BUTTON,MP_OVERLAY_BUTTON,MP_GUIDE_BUTTON];
};
_display setVariable ["mplus_toolbarColors",mplus_colors];
// Use pixel aspect ratio so each button stays square at any screen resolution.
private _height = .040 * safeZoneH;
private _width = _height * pixelW / pixelH;
private _gap = .006 * safeZoneH;
private _right = safeZoneX + safeZoneW - _width - .012 * MP_UI_W;
private _top = safeZoneY + (safeZoneH - 4 * _height - 3 * _gap) / 2;
private _button = _display ctrlCreate ["mplus_MapTool",MP_BUTTON];
_button ctrlSetPosition [_right,_top,_width,_height];
_button ctrlSetText "\markersplus_ui\data\marker_tool.paa";
_button ctrlSetTooltip (["STR_mplus_ui_MarkerLibrary"] call mplus_fnc_text);
_button ctrlCommit 0;
_button ctrlAddEventHandler ["ButtonClick", {[] call mplus_fnc_togglePanel}];
private _contactButton = _display ctrlCreate ["mplus_MapTool",MP_CONTACT_BUTTON];
_contactButton ctrlSetPosition [_right,_top + _height + _gap,_width,_height];
_contactButton ctrlSetText "\markersplus_ui\data\contact_tool.paa";
_contactButton ctrlSetTooltip (["STR_mplus_ui_ContactReport"] call mplus_fnc_text);
_contactButton ctrlCommit 0;
_contactButton ctrlAddEventHandler ["ButtonClick",{[] call mplus_fnc_openContacts}];
private _overlayButton = _display ctrlCreate ["mplus_MapTool",MP_OVERLAY_BUTTON];
_overlayButton ctrlSetPosition [_right,_top + 2 * (_height + _gap),_width,_height];
_overlayButton ctrlSetText "\a3\ui_f\data\IGUI\Cfg\simpleTasks\types\map_ca.paa";
_overlayButton ctrlSetTooltip (["STR_mplus_ov_Title"] call mplus_fnc_text);
_overlayButton ctrlCommit 0;
_overlayButton ctrlAddEventHandler ["ButtonClick",{[] call mplus_fnc_openOverlay}];
private _guideButton = _display ctrlCreate ["mplus_GuideTool",MP_GUIDE_BUTTON];
_guideButton ctrlSetPosition [_right,_top + 3 * (_height + _gap),_width,_height];
_guideButton ctrlSetTooltip localize "STR_mplus_ui_GuideTip";
_guideButton ctrlCommit 0;
_guideButton ctrlAddEventHandler ["ButtonClick",{[] call mplus_fnc_guide}];
call mplus_fnc_updateInterface;
if (_attached) exitWith {};
// Input persists when the panel is closed so selecting a marker can open it.
private _map = _display displayCtrl 51;
_map ctrlAddEventHandler ["Draw",{_this call mplus_fnc_drawOverlays}];
_map ctrlAddEventHandler ["MouseButtonDown",{["down",_this] call mplus_fnc_handleMapInput}];
_map ctrlAddEventHandler ["MouseButtonUp",{["up",_this] call mplus_fnc_handleMapInput}];
_map ctrlAddEventHandler ["MouseButtonDblClick",{["double",_this] call mplus_fnc_handleMapInput}];
_display displayAddEventHandler ["KeyDown", {
    params ["_display","_key"];
    private _guide = _display displayCtrl MP_GUIDE;
    if (_key == 1 && {!isNull _guide} && {ctrlShown _guide}) exitWith {["close"] call mplus_fnc_guide; true};
    if (!isNull (_display displayCtrl MP_OVERLAY)) exitWith {
        if (_key == 1) then {[_display] call mplus_fnc_closeOverlay; true} else {false}
    };
    if (_key != 211 || {isNull (call mplus_fnc_mapDisplay)}) exitWith {false};
    // Leave Delete available for editing labels, searches, and numeric fields.
    if (ctrlType (focusedCtrl _display) == 2) exitWith {false};
    [_display] call mplus_fnc_deleteLocalMarker
}];
// A briefing screen is destroyed at mission start: save edits and settings first.
if (ctrlIDD _display != 12) then {
    _display displayAddEventHandler ["Unload",{
        params ["_display"];
        [_display] call mplus_fnc_closePanel;
        [_display] call mplus_fnc_closeContacts;
        [_display] call mplus_fnc_closeOverlay;
    }];
};
