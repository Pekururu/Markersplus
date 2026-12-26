class RscListbox;
class mplus_Plans
{
    idd=MP_PLANS_DISPLAY;
    movingEnable=0;
    enableSimulation=1;
    onLoad="uiNamespace setVariable ['mplus_plansDisplay',_this select 0]; call mplus_fnc_updateMapGestures; [_this select 0] call mplus_fnc_refreshPlans";
    onUnload="uiNamespace setVariable ['mplus_plansDisplay',displayNull]; [{call mplus_fnc_updateMapGestures}] call CBA_fnc_execNextFrame";
    class controls
    {
        class Background: RscText
        {
            idc=-1; x=MP_CENTER_X(0.29); y="safeZoneY + 0.22 * safeZoneH";
            w=MP_W(0.42); h="0.56 * safeZoneH";
            colorBackground[]={0.07,0.08,0.09,0.99};
        };
        class Title: mplus_Text
        {
            idc=-1; text="Saved plans";
            font="RobotoCondensedBold";
            x=MP_CENTER_X(0.30); y="safeZoneY + 0.23 * safeZoneH";
            w=MP_W(0.30); h="0.03 * safeZoneH";
        };
        class ControlsHint: mplus_Text
        {
            idc=MP_PLAN_CONTROLS; text="Controls"; sizeEx="0.013 * safeZoneH";
            colorText[]={0.63,0.65,0.62,1};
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
            idc=MP_PLAN_TERRAIN; tooltip="Plans are grouped by terrain. Load on the original terrain.";
            x=MP_CENTER_X(0.30); y="safeZoneY + 0.27 * safeZoneH";
            w=MP_W(0.40); h="0.03 * safeZoneH";
            onLBSelChanged="private _d=ctrlParent (_this select 0); if !(_d getVariable ['mplus_plansInit',true]) then {[_d,false] call mplus_fnc_refreshPlans}";
        };
        class Plans: RscListbox
        {
            idc=MP_PLAN_LIST; tooltip="Select a plan; double-click loads it using Load as below"; sizeEx="0.018 * safeZoneH";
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
            idc=MP_PLAN_DETAILS; text="No saved plans yet.";
            sizeEx="0.015 * safeZoneH";
            x=MP_CENTER_X(0.30); y="safeZoneY + 0.530 * safeZoneH";
            w=MP_W(0.40); h="0.025 * safeZoneH";
        };
        class NameTitle: mplus_Text
        {
            idc=-1; text="Name";
            x=MP_CENTER_X(0.30); y="safeZoneY + 0.564 * safeZoneH";
            w=MP_W(0.045); h="0.03 * safeZoneH";
        };
        class ChannelTitle: NameTitle
        {
            text="Load as"; y="safeZoneY + 0.604 * safeZoneH";
            w=MP_W(0.055);
        };
        class Name: mplus_Edit
        {
            idc=MP_PLAN_NAME; text=""; maxChars=80; tooltip="Name for saving the current markers. Existing names require a second click to replace.";
            x=MP_CENTER_X(0.347); y="safeZoneY + 0.564 * safeZoneH";
            w=MP_W(0.130); h="0.03 * safeZoneH";
        };
        class Scope: mplus_Combo
        {
            idc=MP_PLAN_SCOPE; tooltip="My markers: only markers you placed. All visible: also includes markers shared by other players. Mission markers are never saved.";
            x=MP_CENTER_X(0.482); y="safeZoneY + 0.564 * safeZoneH";
            w=MP_W(0.113); h="0.03 * safeZoneH";
            onLBSelChanged="missionNamespace setVariable ['mplus_planScope',_this select 1]";
        };
        class Save: mplus_Button
        {
            idc=81110; text="Save map";
            tooltip="Save icons, lines and areas on this terrain under this name";
            x=MP_CENTER_X(0.60); y="safeZoneY + 0.564 * safeZoneH";
            w=MP_W(0.10); h="0.03 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'save'] call mplus_fnc_planAction";
        };
        class Channel: mplus_Combo
        {
            idc=MP_PLAN_CHANNEL; tooltip="Sharing when loading. Local only keeps the plan private.";
            x=MP_CENTER_X(0.357); y="safeZoneY + 0.604 * safeZoneH";
            w=MP_W(0.133); h="0.03 * safeZoneH";
        };
        class Load: Save
        {
            idc=81111; text="Load plan"; tooltip="Add the selected plan to this map using the chosen sharing channel";
            x=MP_CENTER_X(0.50); y="safeZoneY + 0.604 * safeZoneH";
            w=MP_W(0.095);
            onButtonClick="[ctrlParent (_this select 0),'load'] call mplus_fnc_planAction";
        };
        class Undo: Load
        {
            idc=81112; text="Undo load"; tooltip="Remove only the markers created by the last load";
            x=MP_CENTER_X(0.605);
            onButtonClick="[ctrlParent (_this select 0),'undo'] call mplus_fnc_planAction";
        };
        class Import: Save
        {
            idc=81113; text="Import"; tooltip="Import a plan from clipboard text";
            x=MP_CENTER_X(0.30); y="safeZoneY + 0.644 * safeZoneH";
            w=MP_W(0.125);
            onButtonClick="[ctrlParent (_this select 0),'import'] call mplus_fnc_planAction";
        };
        class Export: Import
        {
            idc=81114; text="Export"; tooltip="Copy the selected plan to the clipboard";
            x=MP_CENTER_X(0.4375);
            onButtonClick="[ctrlParent (_this select 0),'export'] call mplus_fnc_planAction";
        };
        class Delete: Import
        {
            idc=81115; text="Delete plan"; tooltip="Remove the saved plan; placed markers remain";
            x=MP_CENTER_X(0.575);
            onButtonClick="[ctrlParent (_this select 0),'delete'] call mplus_fnc_planAction";
        };
        class Status: mplus_Text
        {
            idc=MP_PLAN_STATUS; style=16; sizeEx="0.016 * safeZoneH";
            text="Select a plan, then Load plan. Double-click also loads. Local only keeps it private.";
            x=MP_CENTER_X(0.30); y="safeZoneY + 0.685 * safeZoneH";
            w=MP_W(0.40); h="0.075 * safeZoneH";
        };
    };
};
