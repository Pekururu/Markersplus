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
            x=MP_W(0.01); y="0.01 * safeZoneH"; w=MP_W(0.093); h="0.031 * safeZoneH"; font="RobotoCondensedBold";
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
            x=MP_W(0.01); y="0.112 * safeZoneH"; w=MP_W(0.112); h="0.021 * safeZoneH";
        };
        class Name: mplus_Edit
        {
            idc=MP_OV_NAME;
            x=MP_W(0.01); y="0.135 * safeZoneH"; w=MP_W(0.112); h="0.031 * safeZoneH"; maxChars=52;
        };
        class TimeTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Time";
            x=MP_W(0.127); y="0.112 * safeZoneH"; w=MP_W(0.138); h="0.021 * safeZoneH";
        };
        class Time: mplus_Edit
        {
            idc=MP_OV_TIME;
            x=MP_W(0.127); y="0.135 * safeZoneH"; w=MP_W(0.092); h="0.031 * safeZoneH"; maxChars=12; tooltip="$STR_mplus_ov_DTG";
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
            x=MP_W(0.01); y="0.344 * safeZoneH"; w=MP_W(0.05); h="0.032 * safeZoneH"; sizeEx="0.015 * safeZoneH";
        };
        class Undo: mplus_Button
        {
            idc=MP_OV_UNDO; text="$STR_mplus_ov_UndoEdit";
            x=MP_W(0.061); y="0.344 * safeZoneH"; w=MP_W(0.044); h="0.032 * safeZoneH";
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
            x=MP_W(0.01); y="0.673 * safeZoneH"; w=MP_W(0.057); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'center'] call mplus_fnc_overlayAction";
        };
        class Delete: mplus_Button
        {
            idc=MP_OV_DELETE; text="$STR_mplus_ov_Delete";
            x=MP_W(0.208); y="0.673 * safeZoneH"; w=MP_W(0.057); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'delete'] call mplus_fnc_overlayAction";
        };
        class Visibility: mplus_Title
        {
            idc=-1; text="$STR_mplus_ov_Visibility";
            x=MP_W(0.01); y="0.39 * safeZoneH"; w=MP_W(0.18); h="0.022 * safeZoneH";
        };
        class Legend: mplus_Button
        {
            idc=MP_OV_LEGEND; text="$STR_mplus_ov_Legend"; tooltip="$STR_mplus_ov_OnMap";
            x=MP_W(0.194); y="0.383 * safeZoneH"; w=MP_W(0.071); h="0.029 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'legend'] call mplus_fnc_overlayAction";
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
        class TOGGLE: mplus_Button
        {
            idc=MP_OV_TOGGLE; text="$STR_mplus_ov_Details"; onButtonClick="[ctrlParent (_this select 0),'toggle'] call mplus_fnc_overlayOptions";
            x=MP_W(0.105); y="0.01 * safeZoneH"; w=MP_W(0.06); h="0.032 * safeZoneH";
        };
        class EDIT: mplus_Button
        {
            idc=MP_OV_EDIT; text="$STR_mplus_ov_Edit"; onButtonClick="[ctrlParent (_this select 0),'edit'] call mplus_fnc_overlayAction";
            x=MP_W(0.072); y="0.673 * safeZoneH"; w=MP_W(0.062); h="0.032 * safeZoneH";
        };
        class COPY: mplus_Button
        {
            idc=MP_OV_COPY; text="$STR_mplus_ov_Copy"; onButtonClick="[ctrlParent (_this select 0),'copy'] call mplus_fnc_overlayAction";
            x=MP_W(0.14); y="0.673 * safeZoneH"; w=MP_W(0.062); h="0.032 * safeZoneH";
        };
        class REDO: mplus_Button
        {
            idc=MP_OV_REDO; text="$STR_mplus_ov_Redo"; onButtonClick="[ctrlParent (_this select 0),'redo'] call mplus_fnc_overlayAction";
            x=MP_W(0.109); y="0.344 * safeZoneH"; w=MP_W(0.043); h="0.032 * safeZoneH";
        };
        class LayerText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Layer";
            x=MP_W(0.01); y="0.454 * safeZoneH"; w=MP_W(0.06); h="0.032 * safeZoneH";
        };
        class LAYER: mplus_Combo
        {
            idc=MP_OV_LAYER; tooltip="$STR_mplus_ov_Target";
            x=MP_W(0.07); y="0.454 * safeZoneH"; w=MP_W(0.195); h="0.032 * safeZoneH";
        };
        class List: mplus_List
        {
            idc=MP_OV_LIST;
            x=MP_W(0.01); y="0.500 * safeZoneH"; w=MP_W(0.255); h="0.161 * safeZoneH";
            onLBDblClick="[ctrlParent (_this select 0),'center'] call mplus_fnc_overlayAction"; sizeEx="0.017 * safeZoneH";
        };
    };
};

class mplus_OverlayDetails: RscControlsGroupNoScrollbars
{
    idc=MP_OV_DETAILS;
    x=0; y=0; w=MP_W(0.245); h="0.72 * safeZoneH";
    class controls
    {
        class Background: mplus_Background
        {
            idc=-1;
            x=0; y=0; w=MP_W(0.245); h="0.72 * safeZoneH";
        };
        class LayersText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Layers"; font="RobotoCondensedBold";
            x=MP_W(0.01); y="0.01 * safeZoneH"; w=MP_W(0.225); h="0.032 * safeZoneH";
        };
        class MANAGER: mplus_Combo
        {
            idc=MP_OV_MANAGER;  onLBSelChanged="[ctrlParent (_this select 0),'select'] call mplus_fnc_overlayOptions";
            x=MP_W(0.01); y="0.05 * safeZoneH"; w=MP_W(0.225); h="0.032 * safeZoneH";
        };
        class VISIBLE: mplus_Checkbox
        {
            idc=MP_OV_VISIBLE;  onCheckedChanged="[ctrlParent (_this select 0),'prefs'] call mplus_fnc_overlayOptions"; tooltip="$STR_mplus_ov_Visible";
            x=MP_W(0.01); y="0.089 * safeZoneH"; w=MP_W(0.017); h="0.032 * safeZoneH";
        };
        class VisibleText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Visible";
            x=MP_W(0.03); y="0.089 * safeZoneH"; w=MP_W(0.08); h="0.032 * safeZoneH";
        };
        class LOCK: mplus_Checkbox
        {
            idc=MP_OV_LOCK;  onCheckedChanged="[ctrlParent (_this select 0),'prefs'] call mplus_fnc_overlayOptions"; tooltip="$STR_mplus_ov_Lock";
            x=MP_W(0.12); y="0.089 * safeZoneH"; w=MP_W(0.017); h="0.032 * safeZoneH";
        };
        class LockText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Lock";
            x=MP_W(0.14); y="0.089 * safeZoneH"; w=MP_W(0.095); h="0.032 * safeZoneH";
        };
        class OpacityTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Opacity";
            x=MP_W(0.01); y="0.129 * safeZoneH"; w=MP_W(0.103); h="0.032 * safeZoneH";
        };
        class OPACITY: mplus_Combo
        {
            idc=MP_OV_OPACITY;  onLBSelChanged="[ctrlParent (_this select 0),'prefs'] call mplus_fnc_overlayOptions";
            x=MP_W(0.115); y="0.129 * safeZoneH"; w=MP_W(0.12); h="0.032 * safeZoneH";
        };
        class NEWLAYER: mplus_Edit
        {
            idc=MP_OV_NEWLAYER; maxChars=20; tooltip="$STR_mplus_ov_NewLayer";
            x=MP_W(0.01); y="0.169 * safeZoneH"; w=MP_W(0.145); h="0.032 * safeZoneH";
        };
        class AddLayer: mplus_Button
        {
            idc=-1; text="$STR_mplus_ov_AddLayer"; onButtonClick="[ctrlParent (_this select 0),'add'] call mplus_fnc_overlayOptions";
            x=MP_W(0.16); y="0.169 * safeZoneH"; w=MP_W(0.075); h="0.032 * safeZoneH";
        };
        class UnitOptionsText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_UnitOptions"; font="RobotoCondensedBold";
            x=MP_W(0.01); y="0.212 * safeZoneH"; w=MP_W(0.225); h="0.032 * safeZoneH";
        };
        class ParentTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Parent";
            x=MP_W(0.01); y="0.25 * safeZoneH"; w=MP_W(0.103); h="0.032 * safeZoneH";
        };
        class PARENT: mplus_Edit
        {
            idc=MP_OV_PARENT; maxChars=14;
            x=MP_W(0.115); y="0.25 * safeZoneH"; w=MP_W(0.12); h="0.032 * safeZoneH";
        };
        class ModifierTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Modifier";
            x=MP_W(0.01); y="0.29 * safeZoneH"; w=MP_W(0.103); h="0.032 * safeZoneH";
        };
        class MOD: mplus_Combo
        {
            idc=MP_OV_MOD;
            x=MP_W(0.115); y="0.29 * safeZoneH"; w=MP_W(0.12); h="0.032 * safeZoneH";
        };
        class StrengthTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Strength";
            x=MP_W(0.01); y="0.33 * safeZoneH"; w=MP_W(0.103); h="0.032 * safeZoneH";
        };
        class STRENGTH: mplus_Combo
        {
            idc=MP_OV_STRENGTH;
            x=MP_W(0.115); y="0.33 * safeZoneH"; w=MP_W(0.12); h="0.032 * safeZoneH";
        };
        class HeadingTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Heading";
            x=MP_W(0.01); y="0.37 * safeZoneH"; w=MP_W(0.103); h="0.032 * safeZoneH";
        };
        class BEARING: mplus_Edit
        {
            idc=MP_OV_BEARING; maxChars=3; tooltip="$STR_mplus_ov_Degrees";
            x=MP_W(0.115); y="0.37 * safeZoneH"; w=MP_W(0.12); h="0.032 * safeZoneH";
        };
        class StyleText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Style"; font="RobotoCondensedBold";
            x=MP_W(0.01); y="0.411 * safeZoneH"; w=MP_W(0.225); h="0.032 * safeZoneH";
        };
        class WidthTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Width";
            x=MP_W(0.01); y="0.449 * safeZoneH"; w=MP_W(0.103); h="0.032 * safeZoneH";
        };
        class WIDTH: mplus_Combo
        {
            idc=MP_OV_WIDTH;
            x=MP_W(0.115); y="0.449 * safeZoneH"; w=MP_W(0.12); h="0.032 * safeZoneH";
        };
        class FillTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Fill";
            x=MP_W(0.01); y="0.489 * safeZoneH"; w=MP_W(0.103); h="0.032 * safeZoneH";
        };
        class FILL: mplus_Combo
        {
            idc=MP_OV_FILL;
            x=MP_W(0.115); y="0.489 * safeZoneH"; w=MP_W(0.12); h="0.032 * safeZoneH";
        };
        class SizeTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Size";
            x=MP_W(0.01); y="0.529 * safeZoneH"; w=MP_W(0.103); h="0.032 * safeZoneH";
        };
        class SIZE: mplus_Combo
        {
            idc=MP_OV_SIZE;  onLBSelChanged="[ctrlParent (_this select 0),'display'] call mplus_fnc_overlayOptions";
            x=MP_W(0.115); y="0.529 * safeZoneH"; w=MP_W(0.12); h="0.032 * safeZoneH";
        };
        class LabelsTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Labels";
            x=MP_W(0.01); y="0.569 * safeZoneH"; w=MP_W(0.103); h="0.032 * safeZoneH";
        };
        class LABELS: mplus_Combo
        {
            idc=MP_OV_LABELS;  onLBSelChanged="[ctrlParent (_this select 0),'display'] call mplus_fnc_overlayOptions";
            x=MP_W(0.115); y="0.569 * safeZoneH"; w=MP_W(0.12); h="0.032 * safeZoneH";
        };
        class MONO: mplus_Checkbox
        {
            idc=MP_OV_MONO;  onCheckedChanged="[ctrlParent (_this select 0),'display'] call mplus_fnc_overlayOptions"; tooltip="$STR_mplus_ov_Mono";
            x=MP_W(0.01); y="0.61 * safeZoneH"; w=MP_W(0.017); h="0.032 * safeZoneH";
        };
        class MonoText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Mono";
            x=MP_W(0.03); y="0.61 * safeZoneH"; w=MP_W(0.094); h="0.032 * safeZoneH";
        };
        class SNAP: mplus_Checkbox
        {
            idc=MP_OV_SNAP;  onCheckedChanged="[ctrlParent (_this select 0),'display'] call mplus_fnc_overlayOptions"; tooltip="$STR_mplus_ov_Snap";
            x=MP_W(0.13); y="0.61 * safeZoneH"; w=MP_W(0.017); h="0.032 * safeZoneH";
        };
        class SnapText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Snap";
            x=MP_W(0.15); y="0.61 * safeZoneH"; w=MP_W(0.086); h="0.032 * safeZoneH";
        };
        class Help: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Help"; style=16; sizeEx="0.015 * safeZoneH";
            x=MP_W(0.01); y="0.65 * safeZoneH"; w=MP_W(0.225); h="0.063 * safeZoneH";
        };
    };
};
