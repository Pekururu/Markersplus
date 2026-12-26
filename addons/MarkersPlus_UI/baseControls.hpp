// Parent classes and shared styles for every MarkersPlus panel.
// Config and dynamically created controls share palette.hpp.
class RscText;
class RscStructuredText;
class RscEdit;
class RscXSliderH;
class RscCombo;
class RscControlsGroup;
class RscButton;
class RscCheckBox;
class RscControlsGroupNoScrollbars;
class RscListBox;
class RscListNBox;

class mplus_Text: RscText
{
    sizeEx="0.018 * safeZoneH";
    shadow=0;
    colorText[]={MP_TEXT,1};
};
class mplus_Title: mplus_Text
{
    colorText[]={MP_ACCENT,1};
};
class mplus_Edit: RscEdit
{
    sizeEx="0.018 * safeZoneH";
    colorText[]={MP_TEXT,1};
    colorDisabled[]={MP_SECONDARY,1};
    colorSelection[]={MP_ACCENT,0.42};
    colorBackground[]={MP_SLOT,1};
};
// Do not replay vanilla hover and selection samples while rebuilding the UI.
#define MP_SILENT_BUTTON \
    soundEnter[]={"",0,1}; \
    soundPush[]={"",0,1}; \
    soundClick[]={"",0,1}; \
    soundEscape[]={"",0,1}
#define MP_LIST_COLORS \
    soundSelect[]={"",0,1}; \
    colorText[]={MP_TEXT,1}; \
    colorDisabled[]={MP_SECONDARY,1}; \
    colorSelect[]={MP_MAIN,1}; \
    colorSelect2[]={MP_MAIN,1}; \
    colorSelectBackground[]={MP_ACCENT,1}; \
    colorSelectBackground2[]={MP_ACCENT,1}; \
    colorScrollbar[]={MP_ACCENT,1}

class mplus_List: RscListBox
{
    MP_LIST_COLORS;
    colorBackground[]={MP_SURFACE,1};
};
class mplus_Reports: RscListNBox
{
    MP_LIST_COLORS;
    colorBackground[]={MP_SURFACE,1};
};
class mplus_Combo: RscCombo
{
    sizeEx="0.018 * safeZoneH";
    MP_LIST_COLORS;
    colorBackground[]={MP_SLOT,1};
    colorActive[]={MP_ACCENT,1};
    colorPicture[]={MP_TEXT,1};
    colorPictureSelected[]={MP_MAIN,1};
    colorPictureDisabled[]={MP_SECONDARY,1};
    soundExpand[]={"",0,1};
    soundCollapse[]={"",0,1};
    wholeHeight="0.25 * safeZoneH";
};
class mplus_Slider: RscXSliderH
{
    color[]={MP_ACCENT,1};
    colorActive[]={MP_PREVIEW,1};
    colorDisabled[]={MP_SECONDARY,1};
    colorBackground[]={MP_SLOT,1};
};
class mplus_Checkbox: RscCheckBox
{
    MP_SILENT_BUTTON;
    color[]={MP_TEXT,1};
    colorFocused[]={MP_ACCENT,1};
    colorHover[]={MP_ACCENT,1};
    colorPressed[]={MP_PREVIEW,1};
    colorDisabled[]={MP_SECONDARY,1};
    colorBackground[]={MP_SLOT,1};
    colorBackgroundFocused[]={MP_EDGE,1};
    colorBackgroundHover[]={MP_EDGE,1};
    colorBackgroundPressed[]={MP_EDGE,1};
    colorBackgroundDisabled[]={MP_SURFACE,1};
};
class mplus_Button: RscButton
{
    MP_SILENT_BUTTON;
    sizeEx="0.018 * safeZoneH";
    colorText[]={MP_TEXT,1};
    colorDisabled[]={MP_SECONDARY,1};
    colorBackground[]={MP_SLOT,1};
    colorBackgroundDisabled[]={MP_SURFACE,1};
    colorBackgroundActive[]={MP_EDGE,1};
    colorFocused[]={MP_EDGE,1};
    colorBorder[]={MP_EDGE,1};
};
class mplus_IconTile: mplus_Button
{
    style=2096; // Picture, keeping its aspect ratio.
    shadow=0;
    borderSize=0;
    offsetX=0; offsetY=0;
    offsetPressedX=0; offsetPressedY=0;
};

class mplus_MapTool: mplus_IconTile
{
    colorText[]={MP_ACCENT,1};
    colorBackground[]={MP_SURFACE,1};
    borderSize=0.001;
};

class mplus_Background: RscText
{
    idc=-1; text="";
    colorBackground[]={MP_MAIN,MP_FADE};
};
class mplus_ControlsHint: mplus_Text
{
    text="$STR_mplus_ui_Controls";
    sizeEx="0.013 * safeZoneH";
    colorText[]={MP_SECONDARY,1};
};
