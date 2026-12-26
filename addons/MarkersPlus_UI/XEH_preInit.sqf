private _colors = call compile preprocessFileLineNumbers "\markersplus_ui\functions\markers\fn_markerColors.sqf";
private _classes = _colors apply {_x select 0};
private _names = _colors apply {_x select 1};
["mplus_defaultColor", "LIST", [localize "STR_mplus_ui_DefaultColour", localize "STR_mplus_ui_ColourUsedWhenOpeningA"], ["MarkersPlus",localize "STR_mplus_ui_Markers"],
    [_classes,_names,(_classes find "ColorBlack") max 0], 2] call CBA_fnc_addSetting;
["mplus_defaultSize", "SLIDER", [localize "STR_mplus_ui_DefaultSize", localize "STR_mplus_ui_MultiplierAppliedToTheSymbols"], ["MarkersPlus",localize "STR_mplus_ui_Markers"],
    [0.25,4,1,2], 2] call CBA_fnc_addSetting;

["mplus_showToolbar", "CHECKBOX", [localize "STR_mplus_ui_ShowMapToolbar", localize "STR_mplus_ui_ShowTheMarkerAndContact"], ["MarkersPlus",localize "STR_mplus_ui_Interface"],
    true, 2, {if (hasInterface) then {call mplus_fnc_updateInterface}}] call CBA_fnc_addSetting;
["mplus_pauseGestures", "CHECKBOX", [localize "STR_mplus_ui_PauseACEMapGestures", localize "STR_mplus_ui_PausePointingGesturesWhileThe"], ["MarkersPlus",localize "STR_mplus_ui_Interface"],
    true, 2, {if (hasInterface) then {call mplus_fnc_updateMapGestures}}] call CBA_fnc_addSetting;
private _channels = [[-2,3,1,2,4,0],[localize "STR_mplus_ui_LocalOnlyYou",localize "STR_mplus_ui_Group",localize "STR_mplus_ui_Side",localize "STR_mplus_ui_Command",localize "STR_mplus_ui_Vehicle",localize "STR_mplus_ui_GlobalEveryone"],2];
["mplus_defaultChannel", "LIST", [localize "STR_mplus_ui_DefaultSharingChannel", localize "STR_mplus_ui_SharingForYourFirstMarker"], ["MarkersPlus",localize "STR_mplus_ui_Markers"],
    _channels, 2, {missionNamespace setVariable ["mplus_lastChannel",nil]}] call CBA_fnc_addSetting;
["mplus_rotationDelay", "SLIDER", [localize "STR_mplus_ui_HoldDurationBeforeRotation", localize "STR_mplus_ui_SecondsToHoldTheMouse"], ["MarkersPlus",localize "STR_mplus_ui_Markers"],
    [0.15,0.75,0.5,2], 2] call CBA_fnc_addSetting;
["mplus_contactChannel", "LIST", [localize "STR_mplus_ui_DefaultSharingChannel", localize "STR_mplus_ui_SharingForNewContactReports"], ["MarkersPlus",localize "STR_mplus_ui_ContactReports"],
    _channels, 2] call CBA_fnc_addSetting;
["mplus_showDisabledReports", "CHECKBOX", [localize "STR_mplus_ui_ShowDisabledReportsInContact", localize "STR_mplus_ui_HidingADisabledReportFrom"], ["MarkersPlus",localize "STR_mplus_ui_ContactReports"],
    true, 2, {if (hasInterface) then {[call mplus_fnc_mapDisplay] call mplus_fnc_refreshContactList}}] call CBA_fnc_addSetting;
