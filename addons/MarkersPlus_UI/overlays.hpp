// Basic steps stay in the main panel. Everything optional lives in mplus_OverlayDetails.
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
            x=MP_W(0.01); y="0.01 * safeZoneH"; w=MP_W(0.155); h="0.031 * safeZoneH";
            font="RobotoCondensedBold";
        };
        class Plans: mplus_Button
        {
            idc=-1; text="$STR_mplus_ui_Plans";
            x=MP_W(0.17); y="0.01 * safeZoneH"; w=MP_W(0.06); h="0.031 * safeZoneH";
            tooltip="$STR_mplus_ui_SaveAndLoadYourMap"; onButtonClick="[] call mplus_fnc_openPlans";
        };
        class Close: mplus_Button
        {
            idc=-1;
            x=MP_W(0.235); y="0.01 * safeZoneH"; w=MP_W(0.03); h="0.031 * safeZoneH";
            text="X"; tooltip="$STR_mplus_ov_Close"; onButtonClick="[ctrlParent (_this select 0)] call mplus_fnc_closeOverlay";
        };
        class StepType: mplus_Title
        {
            idc=-1; text="$STR_mplus_ov_StepType";
            x=MP_W(0.01); y="0.05 * safeZoneH"; w=MP_W(0.255); h="0.022 * safeZoneH";
        };
        // Hidden: holds the selected type for the buttons below.
        class Kind: mplus_Combo
        {
            idc=MP_OV_KIND;
            x=MP_W(0.01); y="0.075 * safeZoneH"; w=MP_W(0.06); h="0.031 * safeZoneH";
            onLBSelChanged="[ctrlParent (_this select 0),'kind'] call mplus_fnc_overlayAction";
        };
        class TypePL: mplus_Button
        {
            idc=MP_OV_TYPE_PL; text="$STR_mplus_ov_PL";
            x=MP_W(0.01); y="0.075 * safeZoneH"; w=MP_W(0.0615); h="0.032 * safeZoneH";
            tooltip="$STR_mplus_ov_TipPL"; onButtonClick="[ctrlParent (_this select 0),'type',0] call mplus_fnc_overlayAction";
        };
        class TypeBND: mplus_Button
        {
            idc=MP_OV_TYPE_BND; text="$STR_mplus_ov_BND";
            x=MP_W(0.0745); y="0.075 * safeZoneH"; w=MP_W(0.0615); h="0.032 * safeZoneH";
            tooltip="$STR_mplus_ov_TipBND"; onButtonClick="[ctrlParent (_this select 0),'type',1] call mplus_fnc_overlayAction";
        };
        class TypeAXIS: mplus_Button
        {
            idc=MP_OV_TYPE_AXIS; text="$STR_mplus_ov_AXIS";
            x=MP_W(0.139); y="0.075 * safeZoneH"; w=MP_W(0.0615); h="0.032 * safeZoneH";
            tooltip="$STR_mplus_ov_TipAXIS"; onButtonClick="[ctrlParent (_this select 0),'type',2] call mplus_fnc_overlayAction";
        };
        class TypeOBJ: mplus_Button
        {
            idc=MP_OV_TYPE_OBJ; text="$STR_mplus_ov_OBJ";
            x=MP_W(0.2035); y="0.075 * safeZoneH"; w=MP_W(0.0615); h="0.032 * safeZoneH";
            tooltip="$STR_mplus_ov_TipOBJ"; onButtonClick="[ctrlParent (_this select 0),'type',3] call mplus_fnc_overlayAction";
        };
        class TypeAO: mplus_Button
        {
            idc=MP_OV_TYPE_AO; text="$STR_mplus_ov_AO";
            x=MP_W(0.01); y="0.111 * safeZoneH"; w=MP_W(0.0615); h="0.032 * safeZoneH";
            tooltip="$STR_mplus_ov_TipAO"; onButtonClick="[ctrlParent (_this select 0),'type',4] call mplus_fnc_overlayAction";
        };
        class TypeUNIT: mplus_Button
        {
            idc=MP_OV_TYPE_UNIT; text="$STR_mplus_ov_UNIT";
            x=MP_W(0.0745); y="0.111 * safeZoneH"; w=MP_W(0.0615); h="0.032 * safeZoneH";
            tooltip="$STR_mplus_ov_TipUNIT"; onButtonClick="[ctrlParent (_this select 0),'type',5] call mplus_fnc_overlayAction";
        };
        class TypeNOTE: mplus_Button
        {
            idc=MP_OV_TYPE_NOTE; text="$STR_mplus_ov_NOTE";
            x=MP_W(0.139); y="0.111 * safeZoneH"; w=MP_W(0.0615); h="0.032 * safeZoneH";
            tooltip="$STR_mplus_ov_TipNOTE"; onButtonClick="[ctrlParent (_this select 0),'type',6] call mplus_fnc_overlayAction";
        };
        class StepDescribe: mplus_Title
        {
            idc=-1; text="$STR_mplus_ov_StepDescribe";
            x=MP_W(0.01); y="0.152 * safeZoneH"; w=MP_W(0.165); h="0.022 * safeZoneH";
        };
        class Toggle: mplus_Button
        {
            idc=MP_OV_TOGGLE; text="$STR_mplus_ov_Details";
            x=MP_W(0.18); y="0.15 * safeZoneH"; w=MP_W(0.085); h="0.026 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'toggle'] call mplus_fnc_overlayOptions"; sizeEx="0.016 * safeZoneH";
        };
        class NameTitle: mplus_Text
        {
            idc=MP_OV_NAME_TITLE; text="$STR_mplus_ov_Name";
            x=MP_W(0.01); y="0.181 * safeZoneH"; w=MP_W(0.255); h="0.021 * safeZoneH";
        };
        class Name: mplus_Edit
        {
            idc=MP_OV_NAME;
            x=MP_W(0.01); y="0.203 * safeZoneH"; w=MP_W(0.255); h="0.031 * safeZoneH";
            maxChars=52;
        };
        class SideTitle: mplus_Text
        {
            idc=MP_OV_SIDE_TITLE; text="$STR_mplus_ov_Side";
            x=MP_W(0.01); y="0.24 * safeZoneH"; w=MP_W(0.083); h="0.021 * safeZoneH";
        };
        class Side: mplus_Combo
        {
            idc=MP_OV_SIDE;
            x=MP_W(0.01); y="0.262 * safeZoneH"; w=MP_W(0.083); h="0.031 * safeZoneH";
        };
        class RoleTitle: mplus_Text
        {
            idc=MP_OV_ROLE_TITLE; text="$STR_mplus_ov_Role";
            x=MP_W(0.098); y="0.24 * safeZoneH"; w=MP_W(0.094); h="0.021 * safeZoneH";
        };
        class Role: mplus_Combo
        {
            idc=MP_OV_ROLE; sizeEx="0.015 * safeZoneH";
            x=MP_W(0.098); y="0.262 * safeZoneH"; w=MP_W(0.094); h="0.031 * safeZoneH";
        };
        class LevelTitle: mplus_Text
        {
            idc=MP_OV_LEVEL_TITLE; text="$STR_mplus_ov_Level";
            x=MP_W(0.197); y="0.24 * safeZoneH"; w=MP_W(0.068); h="0.021 * safeZoneH";
        };
        class Level: mplus_Combo
        {
            idc=MP_OV_LEVEL;
            x=MP_W(0.197); y="0.262 * safeZoneH"; w=MP_W(0.068); h="0.031 * safeZoneH";
        };
        class ColorTitle: mplus_Text
        {
            idc=MP_OV_COLOR_TITLE; text="$STR_mplus_ov_Color";
            x=MP_W(0.01); y="0.24 * safeZoneH"; w=MP_W(0.182); h="0.021 * safeZoneH";
        };
        class Color: mplus_Combo
        {
            idc=MP_OV_COLOR;
            x=MP_W(0.01); y="0.262 * safeZoneH"; w=MP_W(0.182); h="0.031 * safeZoneH";
        };
        class StepShare: mplus_Title
        {
            idc=-1; text="$STR_mplus_ov_Channel";
            x=MP_W(0.01); y="0.302 * safeZoneH"; w=MP_W(0.255); h="0.022 * safeZoneH";
        };
        class Channel: mplus_Combo
        {
            idc=MP_OV_CHANNEL;
            x=MP_W(0.01); y="0.326 * safeZoneH"; w=MP_W(0.255); h="0.031 * safeZoneH";
        };
        class StepDraw: mplus_Title
        {
            idc=-1; text="$STR_mplus_ov_StepDraw";
            x=MP_W(0.01); y="0.367 * safeZoneH"; w=MP_W(0.255); h="0.022 * safeZoneH";
        };
        class Hint: mplus_Text
        {
            idc=MP_OV_HINT;
            x=MP_W(0.01); y="0.391 * safeZoneH"; w=MP_W(0.255); h="0.05 * safeZoneH";
            style=16; sizeEx="0.017 * safeZoneH"; tooltip="$STR_mplus_ov_Help";
        };
        class Count: mplus_Text
        {
            idc=MP_OV_COUNT;
            x=MP_W(0.01); y="0.445 * safeZoneH"; w=MP_W(0.05); h="0.032 * safeZoneH";
            sizeEx="0.015 * safeZoneH";
        };
        class Undo: mplus_Button
        {
            idc=MP_OV_UNDO; text="$STR_mplus_ov_UndoEdit";
            x=MP_W(0.061); y="0.445 * safeZoneH"; w=MP_W(0.044); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'undo'] call mplus_fnc_overlayAction";
        };
        class Redo: mplus_Button
        {
            idc=MP_OV_REDO; text="$STR_mplus_ov_Redo";
            x=MP_W(0.109); y="0.445 * safeZoneH"; w=MP_W(0.043); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'redo'] call mplus_fnc_overlayAction";
        };
        class Reset: mplus_Button
        {
            idc=MP_OV_RESET; text="$STR_mplus_ov_Reset";
            x=MP_W(0.156); y="0.445 * safeZoneH"; w=MP_W(0.05); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'reset'] call mplus_fnc_overlayAction";
        };
        class Save: mplus_Button
        {
            idc=MP_OV_SAVE; text="$STR_mplus_ov_Save";
            x=MP_W(0.211); y="0.445 * safeZoneH"; w=MP_W(0.054); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'save'] call mplus_fnc_overlayAction";
        };
        class ListTitle: mplus_Title
        {
            idc=-1; text="$STR_mplus_ov_Items";
            x=MP_W(0.01); y="0.49 * safeZoneH"; w=MP_W(0.255); h="0.022 * safeZoneH";
        };
        class List: mplus_List
        {
            idc=MP_OV_LIST;
            x=MP_W(0.01); y="0.515 * safeZoneH"; w=MP_W(0.255); h="0.15 * safeZoneH";
            sizeEx="0.017 * safeZoneH"; onLBDblClick="[ctrlParent (_this select 0),'center'] call mplus_fnc_overlayAction";
        };
        class Center: mplus_Button
        {
            idc=MP_OV_CENTER; text="$STR_mplus_ov_Center";
            x=MP_W(0.01); y="0.673 * safeZoneH"; w=MP_W(0.057); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'center'] call mplus_fnc_overlayAction";
        };
        class Edit: mplus_Button
        {
            idc=MP_OV_EDIT; text="$STR_mplus_ov_Edit";
            x=MP_W(0.072); y="0.673 * safeZoneH"; w=MP_W(0.062); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'edit'] call mplus_fnc_overlayAction";
        };
        class Copy: mplus_Button
        {
            idc=MP_OV_COPY; text="$STR_mplus_ov_Copy";
            x=MP_W(0.14); y="0.673 * safeZoneH"; w=MP_W(0.062); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'copy'] call mplus_fnc_overlayAction";
        };
        class Delete: mplus_Button
        {
            idc=MP_OV_DELETE; text="$STR_mplus_ov_Delete";
            x=MP_W(0.208); y="0.673 * safeZoneH"; w=MP_W(0.057); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'delete'] call mplus_fnc_overlayAction";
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
            x=MP_W(0); y="0 * safeZoneH"; w=MP_W(0.245); h="0.72 * safeZoneH";
        };
        class DrawingText: mplus_Title
        {
            idc=-1; text="$STR_mplus_ov_Style";
            x=MP_W(0.01); y="0.01 * safeZoneH"; w=MP_W(0.225); h="0.031 * safeZoneH";
            font="RobotoCondensedBold";
        };
        class StatusTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Status";
            x=MP_W(0.01); y="0.0465 * safeZoneH"; w=MP_W(0.103); h="0.031 * safeZoneH";
        };
        class Status: mplus_Combo
        {
            idc=MP_OV_STATUS;
            x=MP_W(0.115); y="0.0465 * safeZoneH"; w=MP_W(0.12); h="0.031 * safeZoneH";
        };
        class TimeTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Time";
            x=MP_W(0.01); y="0.083 * safeZoneH"; w=MP_W(0.103); h="0.031 * safeZoneH";
        };
        class Time: mplus_Edit
        {
            idc=MP_OV_TIME;
            x=MP_W(0.115); y="0.083 * safeZoneH"; w=MP_W(0.075); h="0.031 * safeZoneH";
            maxChars=12; tooltip="$STR_mplus_ov_DTG";
        };
        class Now: mplus_Button
        {
            idc=-1; text="$STR_mplus_ov_Now";
            x=MP_W(0.194); y="0.083 * safeZoneH"; w=MP_W(0.041); h="0.031 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'now'] call mplus_fnc_overlayAction";
        };
        class LayerTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Layer";
            x=MP_W(0.01); y="0.1195 * safeZoneH"; w=MP_W(0.103); h="0.031 * safeZoneH";
        };
        class Layer: mplus_Combo
        {
            idc=MP_OV_LAYER;
            x=MP_W(0.115); y="0.1195 * safeZoneH"; w=MP_W(0.12); h="0.031 * safeZoneH";
            tooltip="$STR_mplus_ov_Target";
        };
        // Unit and line fields share these rows. Only the selected type's fields are shown.
        class ParentTitle: mplus_Text
        {
            idc=MP_OV_PARENT_TITLE; text="$STR_mplus_ov_Parent";
            x=MP_W(0.01); y="0.156 * safeZoneH"; w=MP_W(0.103); h="0.031 * safeZoneH";
        };
        class Parent: mplus_Edit
        {
            idc=MP_OV_PARENT;
            x=MP_W(0.115); y="0.156 * safeZoneH"; w=MP_W(0.12); h="0.031 * safeZoneH";
            maxChars=14;
        };
        class ModifierTitle: mplus_Text
        {
            idc=MP_OV_MOD_TITLE; text="$STR_mplus_ov_Modifier";
            x=MP_W(0.01); y="0.1925 * safeZoneH"; w=MP_W(0.103); h="0.031 * safeZoneH";
        };
        class Modifier: mplus_Combo
        {
            idc=MP_OV_MOD;
            x=MP_W(0.115); y="0.1925 * safeZoneH"; w=MP_W(0.12); h="0.031 * safeZoneH";
        };
        class StrengthTitle: mplus_Text
        {
            idc=MP_OV_STRENGTH_TITLE; text="$STR_mplus_ov_Strength";
            x=MP_W(0.01); y="0.229 * safeZoneH"; w=MP_W(0.103); h="0.031 * safeZoneH";
        };
        class Strength: mplus_Combo
        {
            idc=MP_OV_STRENGTH;
            x=MP_W(0.115); y="0.229 * safeZoneH"; w=MP_W(0.12); h="0.031 * safeZoneH";
        };
        class HeadingTitle: mplus_Text
        {
            idc=MP_OV_BEARING_TITLE; text="$STR_mplus_ov_Heading";
            x=MP_W(0.01); y="0.2655 * safeZoneH"; w=MP_W(0.103); h="0.031 * safeZoneH";
        };
        class Heading: mplus_Edit
        {
            idc=MP_OV_BEARING;
            x=MP_W(0.115); y="0.2655 * safeZoneH"; w=MP_W(0.12); h="0.031 * safeZoneH";
            maxChars=3; tooltip="$STR_mplus_ov_Degrees";
        };
        class WidthTitle: mplus_Text
        {
            idc=MP_OV_WIDTH_TITLE; text="$STR_mplus_ov_Width";
            x=MP_W(0.01); y="0.156 * safeZoneH"; w=MP_W(0.103); h="0.031 * safeZoneH";
        };
        class Width: mplus_Combo
        {
            idc=MP_OV_WIDTH;
            x=MP_W(0.115); y="0.156 * safeZoneH"; w=MP_W(0.12); h="0.031 * safeZoneH";
        };
        class FillTitle: mplus_Text
        {
            idc=MP_OV_FILL_TITLE; text="$STR_mplus_ov_Fill";
            x=MP_W(0.01); y="0.1925 * safeZoneH"; w=MP_W(0.103); h="0.031 * safeZoneH";
        };
        class Fill: mplus_Combo
        {
            idc=MP_OV_FILL;
            x=MP_W(0.115); y="0.1925 * safeZoneH"; w=MP_W(0.12); h="0.031 * safeZoneH";
        };
        class ViewText: mplus_Title
        {
            idc=-1; text="$STR_mplus_ov_Visibility";
            x=MP_W(0.01); y="0.302 * safeZoneH"; w=MP_W(0.225); h="0.031 * safeZoneH";
            font="RobotoCondensedBold";
        };
        class Lines: mplus_Checkbox
        {
            idc=MP_OV_LINES;
            x=MP_W(0.01); y="0.3385 * safeZoneH"; w=MP_W(0.017); h="0.031 * safeZoneH";
            onCheckedChanged="[ctrlParent (_this select 0),'layers'] call mplus_fnc_overlayAction"; tooltip="$STR_mplus_ov_Lines";
        };
        class LinesText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Lines";
            x=MP_W(0.029); y="0.3385 * safeZoneH"; w=MP_W(0.055); h="0.031 * safeZoneH";
        };
        class Units: mplus_Checkbox
        {
            idc=MP_OV_UNITS;
            x=MP_W(0.088); y="0.3385 * safeZoneH"; w=MP_W(0.017); h="0.031 * safeZoneH";
            onCheckedChanged="[ctrlParent (_this select 0),'layers'] call mplus_fnc_overlayAction"; tooltip="$STR_mplus_ov_Units";
        };
        class UnitsText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Units";
            x=MP_W(0.107); y="0.3385 * safeZoneH"; w=MP_W(0.055); h="0.031 * safeZoneH";
        };
        class Notes: mplus_Checkbox
        {
            idc=MP_OV_NOTES;
            x=MP_W(0.163); y="0.3385 * safeZoneH"; w=MP_W(0.017); h="0.031 * safeZoneH";
            onCheckedChanged="[ctrlParent (_this select 0),'layers'] call mplus_fnc_overlayAction"; tooltip="$STR_mplus_ov_Notes";
        };
        class NotesText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Notes";
            x=MP_W(0.182); y="0.3385 * safeZoneH"; w=MP_W(0.055); h="0.031 * safeZoneH";
        };
        class LabelsTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Labels";
            x=MP_W(0.01); y="0.375 * safeZoneH"; w=MP_W(0.103); h="0.031 * safeZoneH";
        };
        class Labels: mplus_Combo
        {
            idc=MP_OV_LABELS;
            x=MP_W(0.115); y="0.375 * safeZoneH"; w=MP_W(0.12); h="0.031 * safeZoneH";
            onLBSelChanged="[ctrlParent (_this select 0),'display'] call mplus_fnc_overlayOptions";
        };
        class SizeTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Size";
            x=MP_W(0.01); y="0.4115 * safeZoneH"; w=MP_W(0.103); h="0.031 * safeZoneH";
        };
        class Size: mplus_Combo
        {
            idc=MP_OV_SIZE;
            x=MP_W(0.115); y="0.4115 * safeZoneH"; w=MP_W(0.12); h="0.031 * safeZoneH";
            onLBSelChanged="[ctrlParent (_this select 0),'display'] call mplus_fnc_overlayOptions";
        };
        class Mono: mplus_Checkbox
        {
            idc=MP_OV_MONO;
            x=MP_W(0.01); y="0.448 * safeZoneH"; w=MP_W(0.017); h="0.031 * safeZoneH";
            onCheckedChanged="[ctrlParent (_this select 0),'display'] call mplus_fnc_overlayOptions"; tooltip="$STR_mplus_ov_Mono";
        };
        class MonoText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Mono";
            x=MP_W(0.029); y="0.448 * safeZoneH"; w=MP_W(0.094); h="0.031 * safeZoneH";
        };
        class Snap: mplus_Checkbox
        {
            idc=MP_OV_SNAP;
            x=MP_W(0.13); y="0.448 * safeZoneH"; w=MP_W(0.017); h="0.031 * safeZoneH";
            onCheckedChanged="[ctrlParent (_this select 0),'display'] call mplus_fnc_overlayOptions"; tooltip="$STR_mplus_ov_Snap";
        };
        class SnapText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Snap";
            x=MP_W(0.149); y="0.448 * safeZoneH"; w=MP_W(0.086); h="0.031 * safeZoneH";
        };
        class Legend: mplus_Button
        {
            idc=MP_OV_LEGEND; text="$STR_mplus_ov_Legend";
            x=MP_W(0.01); y="0.4845 * safeZoneH"; w=MP_W(0.225); h="0.031 * safeZoneH";
            tooltip="$STR_mplus_ov_OnMap"; onButtonClick="[ctrlParent (_this select 0),'legend'] call mplus_fnc_overlayAction";
        };
        class LayersText: mplus_Title
        {
            idc=-1; text="$STR_mplus_ov_Layers";
            x=MP_W(0.01); y="0.521 * safeZoneH"; w=MP_W(0.225); h="0.031 * safeZoneH";
            font="RobotoCondensedBold";
        };
        class Manager: mplus_Combo
        {
            idc=MP_OV_MANAGER;
            x=MP_W(0.01); y="0.5575 * safeZoneH"; w=MP_W(0.225); h="0.031 * safeZoneH";
            onLBSelChanged="[ctrlParent (_this select 0),'select'] call mplus_fnc_overlayOptions";
        };
        class Visible: mplus_Checkbox
        {
            idc=MP_OV_VISIBLE;
            x=MP_W(0.01); y="0.594 * safeZoneH"; w=MP_W(0.017); h="0.031 * safeZoneH";
            onCheckedChanged="[ctrlParent (_this select 0),'prefs'] call mplus_fnc_overlayOptions"; tooltip="$STR_mplus_ov_Visible";
        };
        class VisibleText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Visible";
            x=MP_W(0.029); y="0.594 * safeZoneH"; w=MP_W(0.08); h="0.031 * safeZoneH";
        };
        class Lock: mplus_Checkbox
        {
            idc=MP_OV_LOCK;
            x=MP_W(0.12); y="0.594 * safeZoneH"; w=MP_W(0.017); h="0.031 * safeZoneH";
            onCheckedChanged="[ctrlParent (_this select 0),'prefs'] call mplus_fnc_overlayOptions"; tooltip="$STR_mplus_ov_Lock";
        };
        class LockText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Lock";
            x=MP_W(0.139); y="0.594 * safeZoneH"; w=MP_W(0.095); h="0.031 * safeZoneH";
        };
        class OpacityTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ov_Opacity";
            x=MP_W(0.01); y="0.6305 * safeZoneH"; w=MP_W(0.103); h="0.031 * safeZoneH";
        };
        class Opacity: mplus_Combo
        {
            idc=MP_OV_OPACITY;
            x=MP_W(0.115); y="0.6305 * safeZoneH"; w=MP_W(0.12); h="0.031 * safeZoneH";
            onLBSelChanged="[ctrlParent (_this select 0),'prefs'] call mplus_fnc_overlayOptions";
        };
        class NewLayer: mplus_Edit
        {
            idc=MP_OV_NEWLAYER;
            x=MP_W(0.01); y="0.667 * safeZoneH"; w=MP_W(0.145); h="0.031 * safeZoneH";
            maxChars=20; tooltip="$STR_mplus_ov_NewLayer";
        };
        class AddLayer: mplus_Button
        {
            idc=-1; text="$STR_mplus_ov_AddLayer";
            x=MP_W(0.16); y="0.667 * safeZoneH"; w=MP_W(0.075); h="0.031 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'add'] call mplus_fnc_overlayOptions";
        };
    };
};
