class mplus_Plans
{
    idd=MP_PLANS_DISPLAY;
    movingEnable=0;
    enableSimulation=1;
    onLoad="uiNamespace setVariable ['mplus_plansDisplay',_this select 0]; call mplus_fnc_updateMapGestures; [_this select 0,configFile >> 'mplus_Plans'] call mplus_fnc_applyTerms; [_this select 0] call mplus_fnc_refreshPlans";
    onUnload="uiNamespace setVariable ['mplus_plansDisplay',displayNull]; [{call mplus_fnc_updateMapGestures}] call CBA_fnc_execNextFrame";
    class controls
    {
        class Background: mplus_Background
        {
            x=MP_CENTER_X(0.29); y="safeZoneY + 0.22 * safeZoneH";
            w=MP_W(0.42); h="0.56 * safeZoneH";
        };
        class Title: mplus_Title
        {
            idc=-1; text="$STR_mplus_ui_SavedPlans";
            font="RobotoCondensedBold";
            x=MP_CENTER_X(0.30); y="safeZoneY + 0.23 * safeZoneH";
            w=MP_W(0.30); h="0.03 * safeZoneH";
        };
        class ControlsHint: mplus_ControlsHint
        {
            idc=MP_PLAN_CONTROLS;
            x=MP_CENTER_X(0.62); y="safeZoneY + 0.23 * safeZoneH";
            w=MP_W(0.041); h="0.03 * safeZoneH";
            onMouseEnter="[_this select 0,'plans'] call mplus_fnc_controlsHint";
        };
        class Close: mplus_Button
        {
            idc=2; text="X";
            x=MP_CENTER_X(0.67); y="safeZoneY + 0.23 * safeZoneH";
            w=MP_W(0.03); h="0.03 * safeZoneH";
            onButtonClick="(ctrlParent (_this select 0)) closeDisplay 2";
        };
        class Terrain: mplus_Combo
        {
            idc=MP_PLAN_TERRAIN; tooltip="$STR_mplus_ui_PlansAreGroupedByTerrain";
            x=MP_CENTER_X(0.30); y="safeZoneY + 0.27 * safeZoneH";
            w=MP_W(0.40); h="0.03 * safeZoneH";
            onLBSelChanged="private _d=ctrlParent (_this select 0); if !(_d getVariable ['mplus_plansInit',true]) then {[_d,false] call mplus_fnc_refreshPlans}";
        };
        class Plans: mplus_List
        {
            idc=MP_PLAN_LIST; tooltip="$STR_mplus_ui_SelectAPlanDoubleClick"; sizeEx="0.018 * safeZoneH";
            x=MP_CENTER_X(0.30); y="safeZoneY + 0.31 * safeZoneH";
            w=MP_W(0.40); h="0.215 * safeZoneH";
            onLBDblClick="[ctrlParent (_this select 0),'load'] call mplus_fnc_planAction";
            onLBSelChanged="[ctrlParent (_this select 0),'select'] call mplus_fnc_planAction";
        };
        class Empty: mplus_Text
        {
            idc=MP_PLAN_EMPTY; text=""; style=18;
            x=MP_CENTER_X(0.32); y="safeZoneY + 0.36 * safeZoneH";
            w=MP_W(0.36); h="0.10 * safeZoneH";
        };
        class Details: mplus_Text
        {
            idc=MP_PLAN_DETAILS; text="$STR_mplus_ui_NoSavedPlansYet";
            sizeEx="0.015 * safeZoneH";
            x=MP_CENTER_X(0.30); y="safeZoneY + 0.530 * safeZoneH";
            w=MP_W(0.40); h="0.025 * safeZoneH";
        };
        class NameTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ui_Name";
            x=MP_CENTER_X(0.30); y="safeZoneY + 0.564 * safeZoneH";
            w=MP_W(0.045); h="0.03 * safeZoneH";
        };
        class ChannelTitle: NameTitle
        {
            text="$STR_mplus_ui_LoadAs"; y="safeZoneY + 0.604 * safeZoneH";
            w=MP_W(0.055);
        };
        class Name: mplus_Edit
        {
            idc=MP_PLAN_NAME; text=""; maxChars=80; tooltip="$STR_mplus_ui_NameForSavingTheCurrent";
            x=MP_CENTER_X(0.347); y="safeZoneY + 0.564 * safeZoneH";
            w=MP_W(0.130); h="0.03 * safeZoneH";
        };
        class Scope: mplus_Combo
        {
            idc=MP_PLAN_SCOPE; tooltip="$STR_mplus_ui_MyMarkersOnlyMarkersYou";
            x=MP_CENTER_X(0.482); y="safeZoneY + 0.564 * safeZoneH";
            w=MP_W(0.113); h="0.03 * safeZoneH";
            onLBSelChanged="missionNamespace setVariable ['mplus_planScope',_this select 1]";
        };
        class Save: mplus_Button
        {
            idc=81110; text="$STR_mplus_ui_SaveMap";
            tooltip="$STR_mplus_ui_SaveIconsLinesAndAreas";
            x=MP_CENTER_X(0.60); y="safeZoneY + 0.564 * safeZoneH";
            w=MP_W(0.10); h="0.03 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'save'] call mplus_fnc_planAction";
        };
        class Channel: mplus_Combo
        {
            idc=MP_PLAN_CHANNEL; tooltip="$STR_mplus_ui_SharingWhenLoadingLocalOnly";
            x=MP_CENTER_X(0.357); y="safeZoneY + 0.604 * safeZoneH";
            w=MP_W(0.133); h="0.03 * safeZoneH";
        };
        class Load: Save
        {
            idc=81111; text="$STR_mplus_ui_LoadPlan"; tooltip="$STR_mplus_ui_AddTheSelectedPlanTo";
            x=MP_CENTER_X(0.50); y="safeZoneY + 0.604 * safeZoneH";
            w=MP_W(0.095);
            onButtonClick="[ctrlParent (_this select 0),'load'] call mplus_fnc_planAction";
        };
        class Undo: Load
        {
            idc=81112; text="$STR_mplus_ui_UndoLoad"; tooltip="$STR_mplus_ui_RemoveOnlyTheMarkersCreated";
            x=MP_CENTER_X(0.605);
            onButtonClick="[ctrlParent (_this select 0),'undo'] call mplus_fnc_planAction";
        };
        class Import: Save
        {
            idc=81113; text="$STR_mplus_ui_Import"; tooltip="$STR_mplus_ui_ImportAPlanFromClipboard";
            x=MP_CENTER_X(0.30); y="safeZoneY + 0.644 * safeZoneH";
            w=MP_W(0.125);
            onButtonClick="[ctrlParent (_this select 0),'import'] call mplus_fnc_planAction";
        };
        class Export: Import
        {
            idc=81114; text="$STR_mplus_ui_Export"; tooltip="$STR_mplus_ui_CopyTheSelectedPlanTo";
            x=MP_CENTER_X(0.4375);
            onButtonClick="[ctrlParent (_this select 0),'export'] call mplus_fnc_planAction";
        };
        class Delete: Import
        {
            idc=81115; text="$STR_mplus_ui_DeletePlan"; tooltip="$STR_mplus_ui_RemoveTheSavedPlanPlaced";
            x=MP_CENTER_X(0.575);
            onButtonClick="[ctrlParent (_this select 0),'delete'] call mplus_fnc_planAction";
        };
        class Status: mplus_Text
        {
            idc=MP_PLAN_STATUS; style=16; sizeEx="0.016 * safeZoneH";
            text="$STR_mplus_ui_SelectAPlanThenLoad";
            x=MP_CENTER_X(0.30); y="safeZoneY + 0.685 * safeZoneH";
            w=MP_W(0.40); h="0.075 * safeZoneH";
        };
    };
};
