#define MP_CONFIG
#include "script_component.hpp"

#include "baseControls.hpp"

class mplus_Panel: RscControlsGroupNoScrollbars
{
    idc=MP_PANEL;
    x=0; y=0;
    w=MP_W(0.24);
    h="0.64 * safeZoneH";
    class controls
    {
        class Background: mplus_Background
        {
            x=0; y=0;
            w=MP_W(0.24); h="0.64 * safeZoneH";
        };
        class Title: mplus_Title
        {
            idc=MP_TITLE; text="$STR_mplus_ui_Markers";
            font="RobotoCondensedBold";
            x=MP_W(0.009); y="0.009 * safeZoneH";
            w=MP_W(0.088); h="0.032 * safeZoneH";
        };
        class Overlays: mplus_Button
        {
            idc=-1; text="$STR_mplus_ov_Overlays"; tooltip="$STR_mplus_ov_Title";
            x=MP_W(0.100); y="0.009 * safeZoneH";
            w=MP_W(0.056); h="0.032 * safeZoneH";
            onButtonClick="[] call mplus_fnc_openOverlay";
        };
        class Plans: mplus_Button
        {
            idc=MP_PLANS; text="$STR_mplus_ui_Plans"; tooltip="$STR_mplus_ui_SaveAndLoadYourMap";
            x=MP_W(0.161); y="0.009 * safeZoneH";
            w=MP_W(0.039); h="0.032 * safeZoneH";
            onButtonClick="[] call mplus_fnc_openPlans";
        };
        class Close: mplus_Button
        {
            idc=MP_CLOSE; text="X"; tooltip="$STR_mplus_ui_CloseMarkerPanel";
            x=MP_W(0.206); y="0.009 * safeZoneH";
            w=MP_W(0.025); h="0.032 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0)] call mplus_fnc_closePanel";
        };
        class Search: mplus_Edit
        {
            idc=MP_SEARCH; text=""; tooltip="$STR_mplus_ui_SearchMarkersByNameClear";
            x=MP_W(0.009); y="0.047 * safeZoneH";
            w=MP_W(0.133); h="0.030 * safeZoneH";
            onKeyUp="[ctrlParent (_this select 0)] call mplus_fnc_filterMarkers";
        };
        class Category: mplus_Combo
        {
            idc=MP_CATEGORY; tooltip="$STR_mplus_ui_MarkerCategory";
            x=MP_W(0.147); y="0.047 * safeZoneH";
            w=MP_W(0.084); h="0.030 * safeZoneH";
            onLBSelChanged="[ctrlParent (_this select 0)] call mplus_fnc_filterMarkers";
        };
        class Markers: RscControlsGroup
        {
            idc=MP_GRID;
            x=MP_W(0.009); y="0.086 * safeZoneH";
            w=MP_W(0.222); h="0.255 * safeZoneH";
            class controls {};
        };
        class GridEmpty: mplus_Text
        {
            idc=MP_GRID_EMPTY; text=""; style=18;
            x=MP_W(0.015); y="0.155 * safeZoneH";
            w=MP_W(0.210); h="0.10 * safeZoneH";
            sizeEx="0.017 * safeZoneH";
        };
        class Favorite: mplus_Button
        {
            idc=MP_FAVORITE; text="+"; tooltip="$STR_mplus_ui_AddSelectedSymbolToFavoritesRight";
            x=MP_W(0.207); y="0.349 * safeZoneH";
            w=MP_W(0.024); h="0.022 * safeZoneH";
            onButtonClick="[_this select 0] call mplus_fnc_toggleFavorite";
        };
        class PurposeName: mplus_Text
        {
            idc=MP_PURPOSE_NAME; text="";
            font="RobotoCondensedBold";
            sizeEx="0.017 * safeZoneH";
            x=MP_W(0.009); y="0.349 * safeZoneH";
            w=MP_W(0.193); h="0.022 * safeZoneH";
        };
        class Purpose: mplus_Text
        {
            idc=MP_PURPOSE; text="$STR_mplus_ui_ChooseAMarkerToSee";
            style=16; sizeEx="0.015 * safeZoneH";
            x=MP_W(0.009); y="0.372 * safeZoneH";
            w=MP_W(0.222); h="0.034 * safeZoneH";
        };
        class LabelTitle: mplus_Text
        {
            idc=MP_LABEL_TITLE; text="$STR_mplus_ui_Label";
            x=MP_W(0.009); y="0.412 * safeZoneH";
            w=MP_W(0.039); h="0.028 * safeZoneH";
        };
        class Label: mplus_Edit
        {
            idc=MP_LABEL; text=""; maxChars=100; tooltip="$STR_mplus_ui_OptionalMarkerLabelEditsSave";
            onKeyUp="[ctrlParent (_this select 0)] call mplus_fnc_liveEdit";
            x=MP_W(0.053); y="0.412 * safeZoneH";
            w=MP_W(0.178); h="0.028 * safeZoneH";
        };
        class ColorTitle: mplus_Text
        {
            idc=MP_COLOR_TITLE; text="$STR_mplus_ui_Colour";
            x=MP_W(0.009); y="0.442 * safeZoneH";
            w=MP_W(0.108); h="0.020 * safeZoneH";
        };
        class ChannelTitle: ColorTitle
        {
            idc=MP_CHANNEL_TITLE; text="$STR_mplus_ui_ShareWith"; x=MP_W(0.123);
        };
        class Color: mplus_Combo
        {
            idc=MP_COLOR; tooltip="$STR_mplus_ui_AllPublicMarkerColoursFrom";
            onLBSelChanged="[ctrlParent (_this select 0)] call mplus_fnc_liveEdit";
            x=MP_W(0.009); y="0.464 * safeZoneH";
            w=MP_W(0.108); h="0.028 * safeZoneH";
        };
        class Channel: Color
        {
            idc=MP_CHANNEL; tooltip="$STR_mplus_ui_SharingChannelLockedWhenEditing";
            x=MP_W(0.123);
        };
        class SizeTitle: ColorTitle
        {
            idc=MP_SIZE_TITLE; text="$STR_mplus_ui_Size"; y="0.494 * safeZoneH"; w=MP_W(0.108);
        };
        class DirectionTitle: SizeTitle
        {
            idc=MP_DIRECTION_TITLE; text="$STR_mplus_ui_Angle"; x=MP_W(0.123);
        };
        class Size: mplus_Slider
        {
            idc=MP_SIZE; tooltip="$STR_mplus_ui_SizeMultiplierFrom025";
            sliderRange[]={0.25,4}; sliderPosition=1; sliderStep=0.05; lineSize=0.05;
            onSliderPosChanged="[ctrlParent (_this select 0)] call mplus_fnc_liveEdit";
            onMouseButtonDown="if ((_this select 1) != 1) exitWith {false}; (_this select 0) sliderSetPosition 1; [ctrlParent (_this select 0)] call mplus_fnc_liveEdit; true";
            x=MP_W(0.009); y="0.516 * safeZoneH";
            w=MP_W(0.108); h="0.028 * safeZoneH";
        };
        class Direction: Size
        {
            idc=MP_DIRECTION;
            sliderRange[]={0,360}; sliderPosition=0; sliderStep=1; lineSize=1;
            onMouseButtonDown="if ((_this select 1) != 1) exitWith {false}; (_this select 0) sliderSetPosition 0; [ctrlParent (_this select 0)] call mplus_fnc_liveEdit; true";
            tooltip="$STR_mplus_ui_DegreesClockwiseFromNorthRight"; x=MP_W(0.123);
        };
        class Delete: mplus_Button
        {
            idc=MP_DELETE; text="$STR_mplus_ui_Delete"; tooltip="$STR_mplus_ui_DeleteSelectedMarker";
            x=MP_W(0.009); y="0.520 * safeZoneH";
            w=MP_W(0.108); h="0.028 * safeZoneH";
            onButtonClick="[ctrlParent (_this select 0),'delete'] call mplus_fnc_editMarker";
        };
        class New: Delete
        {
            idc=MP_NEW; text="$STR_mplus_ui_Duplicate"; tooltip="$STR_mplus_ui_CopyThisMarkerThenClick";
            x=MP_W(0.123);
            onButtonClick="[ctrlParent (_this select 0),'duplicate'] call mplus_fnc_editMarker";
        };
        class Place: mplus_Button
        {
            idc=MP_PLACE; text="$STR_mplus_ui_PlaceMarker";
            tooltip="$STR_mplus_ui_ChooseASymbolToStart";
            x=MP_W(0.009); y="0.556 * safeZoneH";
            w=MP_W(0.140); h="0.034 * safeZoneH";
            onButtonClick="private _display=ctrlParent (_this select 0); [_display,!(_display getVariable ['mplus_placing',false])] call mplus_fnc_setPlacement";
        };
        class Keep: mplus_Checkbox
        {
            idc=MP_KEEP; tooltip="$STR_mplus_ui_StayInPlacementModeAfter";
            x=MP_W(0.154); y="0.562 * safeZoneH";
            w=MP_W(0.0165); h="0.022 * safeZoneH";
            onCheckedChanged="missionNamespace setVariable ['mplus_keepPlacing',(_this select 1) == 1]";
        };
        class KeepTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ui_KeepPlacing"; sizeEx="0.015 * safeZoneH";
            x=MP_W(0.170); y="0.562 * safeZoneH";
            w=MP_W(0.061); h="0.022 * safeZoneH";
        };
        class Status: mplus_Text
        {
            idc=MP_STATUS; text="$STR_mplus_ui_ChooseASymbolThenClick";
            style=16; sizeEx="0.015 * safeZoneH";
            x=MP_W(0.009); y="0.596 * safeZoneH";
            w=MP_W(0.177); h="0.036 * safeZoneH";
        };
        class ControlsHint: mplus_ControlsHint
        {
            idc=MP_CONTROLS;
            x=MP_W(0.19); y="0.596 * safeZoneH";
            w=MP_W(0.041); h="0.025 * safeZoneH";
            onMouseEnter="[_this select 0,'markers'] call mplus_fnc_controlsHint";
        };
    };
};

#include "guide.hpp"
#include "overlays.hpp"
#include "plans.hpp"

#include "contacts.hpp"
#include "contactList.hpp"
