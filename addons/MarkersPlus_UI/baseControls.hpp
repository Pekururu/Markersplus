// Parent classes and shared styles for every MarkersPlus panel.
// Colours come from script_component.hpp so scripts can use the same values.
class RscText;
class RscStructuredText;
class RscEdit;
class RscXSliderH;
class RscCombo;
class RscControlsGroup;
class RscButton;
class RscCheckbox;
class RscControlsGroupNoScrollbars;
class RscListbox;
class RscListNBox;

class mplus_Text: RscText
{
    sizeEx="0.018 * safeZoneH";
    shadow=0;
    colorText[]={MP_RGB_TEXT,1};
};
class mplus_Edit: RscEdit
{
    sizeEx="0.018 * safeZoneH";
    colorBackground[]={MP_RGB_FIELD,1};
};
class mplus_Combo: RscCombo
{
    sizeEx="0.018 * safeZoneH";
    wholeHeight="0.25 * safeZoneH";
};
class mplus_Button: RscButton
{
    sizeEx="0.018 * safeZoneH";
};
class mplus_IconTile: RscButton
{
    style=2096; // Picture, keeping its aspect ratio.
    colorText[]={1,1,1,1};
    colorBackground[]={MP_RGB_TILE,1};
    colorBackgroundActive[]={MP_RGB_ACTIVE,1};
    colorFocused[]={MP_RGB_ACTIVE,1};
    shadow=0;
    borderSize=0;
    offsetX=0; offsetY=0;
    offsetPressedX=0; offsetPressedY=0;
};

class mplus_MapTool: mplus_IconTile
{
    colorBackground[]={MP_RGB_PANEL,0.98};
    colorBorder[]={MP_RGB_ACTIVE,1};
    borderSize=0.001;
};

class mplus_Background: RscText
{
    idc=-1; text="";
    colorBackground[]={MP_RGB_PANEL,0.98};
};
class mplus_ControlsHint: mplus_Text
{
    text="$STR_mplus_ui_Controls";
    sizeEx="0.013 * safeZoneH";
    colorText[]={MP_RGB_MUTED,1};
};
