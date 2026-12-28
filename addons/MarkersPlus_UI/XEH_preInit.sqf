if (hasInterface) then {
    // Name, background, accent, text. The palette setting's last value, after these, is Custom.
    mplus_presets = [
        [localize "STR_mplus_ui_Amber", [0.07843, 0.09020, 0.09412], [1, 0.70980, 0.27843], [0.90196, 0.91373, 0.90980]],
        [localize "STR_mplus_ui_Olive", [0.08235, 0.09412, 0.06275], [0.68627, 0.76863, 0.35686], [0.90196, 0.90980, 0.86275]],
        [localize "STR_mplus_ui_Steel", [0.06667, 0.08627, 0.11373], [0.40000, 0.69804, 0.94902], [0.89020, 0.91373, 0.94118]],
        [localize "STR_mplus_ui_Violet", [0.08627, 0.07843, 0.10980], [0.72157, 0.59216, 0.95686], [0.91373, 0.90196, 0.93725]],
        [localize "STR_mplus_ui_Mono", [0.07059, 0.07059, 0.07059], [0.85098, 0.85098, 0.85098], [0.92157, 0.92157, 0.92157]]
    ];
    (mplus_presets select 0) params ["", "_background", "_accent", "_text"];

    private _names = (mplus_presets apply {_x select 0}) + [localize "STR_mplus_ui_Custom"];
    {
        _x params ["_name","_type","_title","_hint","_values","_default"];
        [_name,_type,[_title,_hint + " " + localize "STR_mplus_ui_ReopenHint"],
            ["MarkersPlus",localize "STR_mplus_ui_Appearance"],_values,2] call CBA_fnc_addSetting;
        if (isNil _name) then {missionNamespace setVariable [_name,_default]};
    } forEach [
        ["mplus_palette","LIST",localize "STR_mplus_ui_ColorPalette",localize "STR_mplus_ui_PaletteHint",[[0,1,2,3,4,5],_names,0],0],
        ["mplus_transparency","SLIDER",localize "STR_mplus_ui_BackgroundTransparency",localize "STR_mplus_ui_TransparencyHint",[0,1,0,0,true],0],
        ["mplus_colorBackground","COLOR",localize "STR_mplus_ui_CustomBackground",localize "STR_mplus_ui_CustomHint",_background,_background],
        ["mplus_colorAccent","COLOR",localize "STR_mplus_ui_CustomAccent",localize "STR_mplus_ui_CustomHint",_accent,_accent],
        ["mplus_colorText","COLOR",localize "STR_mplus_ui_CustomText",localize "STR_mplus_ui_CustomHint",_text,_text]
    ];
};

private _colors = call compile preprocessFileLineNumbers "\markersplus_ui\functions\markers\fn_markerColors.sqf";
private _classes = _colors apply {_x select 0};
private _names = _colors apply {_x select 1};
["mplus_defaultColor", "LIST", [localize "STR_mplus_ui_DefaultColour", localize "STR_mplus_ui_ColourUsedWhenOpeningA"], ["MarkersPlus",localize "STR_mplus_ui_Markers"],
    [_classes,_names,(_classes find "ColorBlack") max 0], 2] call CBA_fnc_addSetting;
["mplus_defaultSize", "SLIDER", [localize "STR_mplus_ui_DefaultSize", localize "STR_mplus_ui_MultiplierAppliedToTheSymbols"], ["MarkersPlus",localize "STR_mplus_ui_Markers"],
    [0.25,4,1,2], 2] call CBA_fnc_addSetting;

["mplus_terms", "LIST", [localize "STR_mplus_ui_Terms", localize "STR_mplus_ui_TermsHint"], ["MarkersPlus",localize "STR_mplus_ui_Interface"],
    [[0,1],[localize "STR_mplus_ui_TermsPlain",localize "STR_mplus_ui_TermsMilsim"],0], 2, {if (!isNil "mplus_layerNames") then {call mplus_fnc_updateTerms}}] call CBA_fnc_addSetting;
if (isNil "mplus_terms") then {mplus_terms = 0};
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
