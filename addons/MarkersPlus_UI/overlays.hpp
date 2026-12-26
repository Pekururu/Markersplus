class mplus_OverlayPanel: RscControlsGroupNoScrollbars
{
    idc=MP_OVERLAY;
    x=0; y=0; w=MP_W(0.275); h="0.72 * safeZoneH";
    class controls
    {
        class Background: mplus_Background
        {
            idc=-1;
            x=MP_W(0); y="0 * safeZoneH"; w=MP_W(0.275); h="0.72 * safeZoneH";
        };
        class Title: mplus_Title
        {
            idc=-1; text="$STR_mplus_ov_Title";
            x=MP_W(0.01); y="0.01 * safeZoneH"; w=MP_W(0.16); h="0.031 * safeZoneH"; font="RobotoCondensedBold";
        };
        class Plans: mplus_Button
        {
            idc=-1;
            x=MP_W(0.17); y="0.01 * safeZoneH"; w=MP_W(0.06); h="0.031 * safeZoneH"; text="$STR_mplus_ui_Plans"; onButtonClick="[] call mplus_fnc_openPlans";
        };
        class Close: mplus_Button
        {
            idc=-1;
            x=MP_W(0.235); y="0.01 * safeZoneH"; w=MP_W(0.03); h="0.031 * safeZoneH"; text="X"; tooltip="$STR_mplus_ov_Close"; onButtonClick="[ctrlParent (_this select 0)] call mplus_fnc_closeOverlay";
        };
        class KindTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Kind";
            x=MP_W(0.01); y="0.05 * safeZoneH"; w=MP_W(0.145); h="0.021 * safeZoneH";
        };
        class Kind: mplus_Combo
        {
            idc=MP_OV_KIND;
            x=MP_W(0.01); y="0.073 * safeZoneH"; w=MP_W(0.145); h="0.031 * safeZoneH";
            onLBSelChanged="[ctrlParent (_this select 0),'kind'] call mplus_fnc_overlayAction";
        };
        class StatusTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Status";
            x=MP_W(0.16); y="0.05 * safeZoneH"; w=MP_W(0.105); h="0.021 * safeZoneH";
        };
        class Status: mplus_Combo
        {
            idc=MP_OV_STATUS;
            x=MP_W(0.16); y="0.073 * safeZoneH"; w=MP_W(0.105); h="0.031 * safeZoneH";
        };
        class NameTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Name";
            x=MP_W(0.01); y="0.112 * safeZoneH"; w=MP_W(0.145); h="0.021 * safeZoneH";
        };
        class Name: mplus_Edit
        {
            idc=MP_OV_NAME;
            x=MP_W(0.01); y="0.135 * safeZoneH"; w=MP_W(0.145); h="0.031 * safeZoneH"; maxChars=52;
        };
        class TimeTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Time";
            x=MP_W(0.16); y="0.112 * safeZoneH"; w=MP_W(0.105); h="0.021 * safeZoneH";
        };
        class Time: mplus_Edit
        {
            idc=MP_OV_TIME;
            x=MP_W(0.16); y="0.135 * safeZoneH"; w=MP_W(0.059); h="0.031 * safeZoneH"; maxChars=5;
        };
        class SideTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Side";
            x=MP_W(0.01); y="0.174 * safeZoneH"; w=MP_W(0.083); h="0.021 * safeZoneH";
        };
        class Side: mplus_Combo
        {
            idc=MP_OV_SIDE;
            x=MP_W(0.01); y="0.197 * safeZoneH"; w=MP_W(0.083); h="0.031 * safeZoneH";
        };
        class RoleTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Role";
            x=MP_W(0.098); y="0.174 * safeZoneH"; w=MP_W(0.094); h="0.021 * safeZoneH";
        };
        class Role: mplus_Combo
        {
            idc=MP_OV_ROLE;
            x=MP_W(0.098); y="0.197 * safeZoneH"; w=MP_W(0.094); h="0.031 * safeZoneH";
        };
        class LevelTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Level";
            x=MP_W(0.197); y="0.174 * safeZoneH"; w=MP_W(0.068); h="0.021 * safeZoneH";
        };
        class Level: mplus_Combo
        {
            idc=MP_OV_LEVEL;
            x=MP_W(0.197); y="0.197 * safeZoneH"; w=MP_W(0.068); h="0.031 * safeZoneH";
        };
        class ColorTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Color";
            x=MP_W(0.01); y="0.236 * safeZoneH"; w=MP_W(0.123); h="0.021 * safeZoneH";
        };
        class Color: mplus_Combo
        {
            idc=MP_OV_COLOR;
            x=MP_W(0.01); y="0.259 * safeZoneH"; w=MP_W(0.123); h="0.031 * safeZoneH";
        };
        class ChannelTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Channel";
            x=MP_W(0.139); y="0.236 * safeZoneH"; w=MP_W(0.126); h="0.021 * safeZoneH";
        };
        class Channel: mplus_Combo
        {
            idc=MP_OV_CHANNEL;
            x=MP_W(0.139); y="0.259 * safeZoneH"; w=MP_W(0.126); h="0.031 * safeZoneH";
        };
        class Now: mplus_Button
        {
            idc=-1; text="$STR_mplus_ov_Now";
            x=MP_W(0.223); y="0.135 * safeZoneH"; w=MP_W(0.042); h="0.031 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'now'] call mplus_fnc_overlayAction";
        };
        class Hint: mplus_Text
        {
            idc=MP_OV_HINT;
            x=MP_W(0.01); y="0.294 * safeZoneH"; w=MP_W(0.255); h="0.046 * safeZoneH"; style=16; sizeEx="0.016 * safeZoneH";
        };
        class Count: mplus_Text
        {
            idc=MP_OV_COUNT;
            x=MP_W(0.01); y="0.344 * safeZoneH"; w=MP_W(0.066); h="0.032 * safeZoneH"; sizeEx="0.015 * safeZoneH";
        };
        class Undo: mplus_Button
        {
            idc=MP_OV_UNDO; text="$STR_mplus_ov_Undo";
            x=MP_W(0.077); y="0.344 * safeZoneH"; w=MP_W(0.074); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'undo'] call mplus_fnc_overlayAction";
        };
        class Reset: mplus_Button
        {
            idc=MP_OV_RESET; text="$STR_mplus_ov_Reset";
            x=MP_W(0.156); y="0.344 * safeZoneH"; w=MP_W(0.05); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'reset'] call mplus_fnc_overlayAction";
        };
        class Save: mplus_Button
        {
            idc=MP_OV_SAVE; text="$STR_mplus_ov_Save";
            x=MP_W(0.211); y="0.344 * safeZoneH"; w=MP_W(0.054); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'save'] call mplus_fnc_overlayAction";
        };
        class Center: mplus_Button
        {
            idc=MP_OV_CENTER; text="$STR_mplus_ov_Center";
            x=MP_W(0.01); y="0.673 * safeZoneH"; w=MP_W(0.123); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'center'] call mplus_fnc_overlayAction";
        };
        class Delete: mplus_Button
        {
            idc=MP_OV_DELETE; text="$STR_mplus_ov_Delete";
            x=MP_W(0.139); y="0.673 * safeZoneH"; w=MP_W(0.126); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'delete'] call mplus_fnc_overlayAction";
        };
        class Visibility: mplus_Title
        {
            idc=-1; text="$STR_mplus_ov_Visibility";
            x=MP_W(0.01); y="0.39 * safeZoneH"; w=MP_W(0.255); h="0.022 * safeZoneH";
        };
        class Lines: mplus_Checkbox
        {
            idc=MP_OV_LINES;
            x=MP_W(0.01); y="0.419 * safeZoneH"; w=MP_W(0.016); h="0.026 * safeZoneH";
            onCheckedChanged="[ctrlParent (_this select 0),'layers'] call mplus_fnc_overlayAction"; tooltip="$STR_mplus_ov_Lines";
        };
        class LinesTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Lines";
            x=MP_W(0.029); y="0.419 * safeZoneH"; w=MP_W(0.061); h="0.026 * safeZoneH";
        };
        class Units: mplus_Checkbox
        {
            idc=MP_OV_UNITS;
            x=MP_W(0.1); y="0.419 * safeZoneH"; w=MP_W(0.016); h="0.026 * safeZoneH";
            onCheckedChanged="[ctrlParent (_this select 0),'layers'] call mplus_fnc_overlayAction"; tooltip="$STR_mplus_ov_Units";
        };
        class UnitsTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Units";
            x=MP_W(0.119); y="0.419 * safeZoneH"; w=MP_W(0.061); h="0.026 * safeZoneH";
        };
        class Notes: mplus_Checkbox
        {
            idc=MP_OV_NOTES;
            x=MP_W(0.185); y="0.419 * safeZoneH"; w=MP_W(0.016); h="0.026 * safeZoneH";
            onCheckedChanged="[ctrlParent (_this select 0),'layers'] call mplus_fnc_overlayAction"; tooltip="$STR_mplus_ov_Notes";
        };
        class NotesTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Notes";
            x=MP_W(0.204); y="0.419 * safeZoneH"; w=MP_W(0.061); h="0.026 * safeZoneH";
        };
        class List: mplus_List
        {
            idc=MP_OV_LIST;
            x=MP_W(0.01); y="0.455 * safeZoneH"; w=MP_W(0.255); h="0.206 * safeZoneH";
            onLBDblClick="[ctrlParent (_this select 0),'center'] call mplus_fnc_overlayAction"; sizeEx="0.017 * safeZoneH";
        };
    };
};
