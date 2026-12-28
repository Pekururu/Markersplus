class mplus_ContactPanel: RscControlsGroupNoScrollbars
{
 idc=MP_CONTACT_PANEL; x=0; y=0; w=MP_W(0.24); h="0.64 * safeZoneH";
 class controls {
class Background: mplus_Background { x=MP_W(0); y="0 * safeZoneH"; w=MP_W(0.24); h="0.64 * safeZoneH"; };
class Title: mplus_Title { idc=MP_CONTACT_TITLE; text="$STR_mplus_ui_ContactReport"; x=MP_W(0.009); y="0.009 * safeZoneH"; w=MP_W(0.099); h="0.032 * safeZoneH"; font="RobotoCondensedBold"; };
class List: mplus_Button { idc=-1; text="$STR_mplus_ui_List"; x=MP_W(0.111); y="0.009 * safeZoneH"; w=MP_W(0.041); h="0.032 * safeZoneH"; onButtonClick="[] call mplus_fnc_openContactList"; tooltip="$STR_mplus_ui_BrowseContactReportsVisibleTo"; };
class New: mplus_Button { idc=-1; text="$STR_mplus_ui_New"; x=MP_W(0.158); y="0.009 * safeZoneH"; w=MP_W(0.042); h="0.032 * safeZoneH"; onButtonClick="[ctrlParent (_this select 0),'new'] call mplus_fnc_contactAction"; tooltip="$STR_mplus_ui_StartANewContactReport"; };
class Close: mplus_Button { idc=-1; text="X"; x=MP_W(0.206); y="0.009 * safeZoneH"; w=MP_W(0.025); h="0.032 * safeZoneH"; onButtonClick="[ctrlParent (_this select 0)] call mplus_fnc_closeContacts"; tooltip="$STR_mplus_ui_CloseContactToolUnsentChanges"; };
class Location: mplus_Button { idc=MP_CONTACT_LOCATION; text="$STR_mplus_ui_ClickMapToSetLocation"; x=MP_W(0.009); y="0.047 * safeZoneH"; w=MP_W(0.222); h="0.028 * safeZoneH"; onButtonClick="[ctrlParent (_this select 0),'pick'] call mplus_fnc_contactAction"; tooltip="$STR_mplus_ui_ChooseOrChangeTheReported"; };
class IdentificationTitle: mplus_Text { idc=-1; text="$STR_mplus_ui_Identification"; x=MP_W(0.009); y="0.08 * safeZoneH"; w=MP_W(0.108); h="0.02 * safeZoneH"; };
class MovementTitle: mplus_Text { idc=-1; text="$STR_mplus_ui_MovementDirection"; x=MP_W(0.123); y="0.19 * safeZoneH"; w=MP_W(0.108); h="0.02 * safeZoneH"; };
class Identification: mplus_Combo { idc=MP_CONTACT_AFFILIATION; text=""; x=MP_W(0.009); y="0.102 * safeZoneH"; w=MP_W(0.108); h="0.03 * safeZoneH"; onLBSelChanged="[ctrlParent (_this select 0)] call mplus_fnc_refreshContact"; };
class Movement: mplus_Combo { idc=MP_CONTACT_MOVEMENT; text=""; x=MP_W(0.123); y="0.212 * safeZoneH"; w=MP_W(0.108); h="0.03 * safeZoneH"; onLBSelChanged="[ctrlParent (_this select 0)] call mplus_fnc_refreshContact"; };
class TypeTitle: mplus_Text { idc=-1; text="$STR_mplus_ui_AskType"; x=MP_W(0.009); y="0.135 * safeZoneH"; w=MP_W(0.132); h="0.02 * safeZoneH";  };
class CountTitle: mplus_Text { idc=-1; text="$STR_mplus_ui_Count"; x=MP_W(0.147); y="0.135 * safeZoneH"; w=MP_W(0.034); h="0.02 * safeZoneH"; tooltip="$STR_mplus_ui_OptionalLeaveBlankIfThe"; };
class Estimate: mplus_Checkbox { idc=MP_CONTACT_ESTIMATE; x=MP_W(0.182); y="0.135 * safeZoneH"; w=MP_W(0.012); h="0.02 * safeZoneH"; onCheckedChanged="[ctrlParent (_this select 0)] call mplus_fnc_refreshContact"; tooltip="$STR_mplus_ui_EstimatedCountDisplays8On"; };
class EstimateTitle: mplus_Text { idc=-1; text="$STR_mplus_ui_Estimate"; x=MP_W(0.195); y="0.135 * safeZoneH"; w=MP_W(0.037); h="0.02 * safeZoneH"; sizeEx="0.015 * safeZoneH"; };
class ActivityTitle: mplus_Text { idc=-1; text="$STR_mplus_ui_AskActivity"; x=MP_W(0.009); y="0.19 * safeZoneH"; w=MP_W(0.108); h="0.02 * safeZoneH";  };
class ChannelTitle: mplus_Text { idc=-1; text="$STR_mplus_ui_ShareWith"; x=MP_W(0.123); y="0.08 * safeZoneH"; w=MP_W(0.108); h="0.02 * safeZoneH";  };
class Type: mplus_Combo { idc=MP_CONTACT_TYPE; text=""; x=MP_W(0.009); y="0.157 * safeZoneH"; w=MP_W(0.132); h="0.03 * safeZoneH"; sizeEx="0.015 * safeZoneH"; onLBSelChanged="[ctrlParent (_this select 0)] call mplus_fnc_refreshContact"; };
class Count: mplus_Edit { idc=MP_CONTACT_COUNT; text=""; x=MP_W(0.147); y="0.157 * safeZoneH"; w=MP_W(0.084); h="0.03 * safeZoneH"; onKeyUp="[ctrlParent (_this select 0)] call mplus_fnc_refreshContact"; maxChars=4; tooltip="$STR_mplus_ui_NumberObservedBlankMeansUnknown"; };
class Activity: mplus_Combo { idc=MP_CONTACT_ACTIVITY; text=""; x=MP_W(0.009); y="0.212 * safeZoneH"; w=MP_W(0.108); h="0.03 * safeZoneH"; onLBSelChanged="[ctrlParent (_this select 0)] call mplus_fnc_refreshContact"; };
class Channel: mplus_Combo { idc=MP_CONTACT_CHANNEL; text=""; x=MP_W(0.123); y="0.102 * safeZoneH"; w=MP_W(0.108); h="0.03 * safeZoneH"; onLBSelChanged="[ctrlParent (_this select 0)] call mplus_fnc_refreshContact"; };
class DetailsButton: mplus_Button { idc=MP_CONTACT_DETAILS_BUTTON; text="$STR_mplus_ui_DetailsShow"; x=MP_W(0.009); y="0.252 * safeZoneH"; w=MP_W(0.222); h="0.026 * safeZoneH"; onButtonClick="[ctrlParent (_this select 0),'details'] call mplus_fnc_contactAction"; };
class Details: RscControlsGroupNoScrollbars {
 idc=MP_CONTACT_DETAILS; x=MP_W(0.009); y="0.287 * safeZoneH";
 w=MP_W(0.222); h="0.129 * safeZoneH";
 class controls {
class AccuracyTitle: mplus_Text { idc=-1; text="$STR_mplus_ui_LocationAccuracy"; x=MP_W(0); y="0 * safeZoneH"; w=MP_W(0.108); h="0.018 * safeZoneH"; sizeEx="0.015 * safeZoneH"; };
class TimeTitle: mplus_Text { idc=-1; text="$STR_mplus_ui_ObservedHHMM"; x=MP_W(0.114); y="0 * safeZoneH"; w=MP_W(0.108); h="0.018 * safeZoneH"; sizeEx="0.015 * safeZoneH"; };
class NoteTitle: mplus_Text { idc=-1; text="$STR_mplus_ui_NoteOptional"; x=MP_W(0); y="0.052 * safeZoneH"; w=MP_W(0.108); h="0.018 * safeZoneH"; sizeEx="0.015 * safeZoneH"; };
class Accuracy: mplus_Combo { idc=MP_CONTACT_ACCURACY; text=""; x=MP_W(0); y="0.02 * safeZoneH"; w=MP_W(0.108); h="0.028 * safeZoneH"; onLBSelChanged="[ctrlParent (_this select 0)] call mplus_fnc_refreshContact"; };
class Time: mplus_Edit { idc=MP_CONTACT_TIME; text=""; x=MP_W(0.114); y="0.02 * safeZoneH"; w=MP_W(0.075); h="0.028 * safeZoneH"; onKeyUp="[ctrlParent (_this select 0)] call mplus_fnc_refreshContact"; maxChars=5; tooltip="$STR_mplus_ui_TimeOfObservationInThe"; };
class Now: mplus_Button { idc=MP_CONTACT_NOW; text="$STR_mplus_ui_Now"; x=MP_W(0.193); y="0.02 * safeZoneH"; w=MP_W(0.029); h="0.028 * safeZoneH"; onButtonClick="[ctrlParent (_this select 0),'now'] call mplus_fnc_contactAction"; sizeEx="0.014 * safeZoneH"; tooltip="$STR_mplus_ui_RecordANewObservationTime"; };
class Note: mplus_Edit { idc=MP_CONTACT_NOTE; text=""; x=MP_W(0); y="0.073 * safeZoneH"; w=MP_W(0.222); h="0.054 * safeZoneH"; onKeyUp="[ctrlParent (_this select 0)] call mplus_fnc_refreshContact"; style=16; maxChars=200; tooltip="$STR_mplus_ui_DescriptionEquipmentOrLandmark"; };
}; };
class PreviewTitle: mplus_Text { idc=MP_CONTACT_PREVIEW_TITLE; text="$STR_mplus_ui_ReportPreview"; x=MP_W(0.009); y="0.287 * safeZoneH"; w=MP_W(0.222); h="0.02 * safeZoneH"; font="RobotoCondensedBold"; sizeEx="0.016 * safeZoneH"; colorText[]={MP_ACCENT,1}; };
class PreviewGroup: RscControlsGroup {
 idc=MP_CONTACT_PREVIEW_GROUP; x=MP_W(0.009); y="0.309 * safeZoneH";
 w=MP_W(0.222); h="0.231 * safeZoneH";
 class controls {
class Preview: RscStructuredText {
 idc=MP_CONTACT_PREVIEW; text="$STR_mplus_ui_PickTheObservedLocationOn";
 x=MP_W(0); y="0 * safeZoneH"; w=MP_W(0.21); h="0.025 * safeZoneH";
 size="0.015 * safeZoneH"; colorBackground[]={MP_SURFACE,MP_FADE}; colorText[]={MP_TEXT,1};
 class Attributes { font="RobotoCondensed"; align="left"; valign="top"; shadow=0; size=1; };
};
}; };
class Create: mplus_Button { idc=MP_CONTACT_CREATE; text="$STR_mplus_ui_CreateReport"; x=MP_W(0.009); y="0.55 * safeZoneH"; w=MP_W(0.13); h="0.031 * safeZoneH"; onButtonClick="[ctrlParent (_this select 0),'submit'] call mplus_fnc_contactAction"; };
class Copy: mplus_Button { idc=MP_CONTACT_COPY; text="$STR_mplus_ui_CopyReport"; x=MP_W(0.145); y="0.55 * safeZoneH"; w=MP_W(0.086); h="0.031 * safeZoneH"; onButtonClick="[ctrlParent (_this select 0),'copy'] call mplus_fnc_contactAction"; };
class Delete: mplus_Button { idc=MP_CONTACT_DELETE; text="$STR_mplus_ui_Delete"; x=MP_W(0.009); y="0.603 * safeZoneH"; w=MP_W(0.065); h="0.028 * safeZoneH"; onButtonClick="[ctrlParent (_this select 0),'delete'] call mplus_fnc_contactAction"; tooltip="$STR_mplus_ui_DeleteThisReportForEveryone"; };
class Disable: mplus_Button { idc=MP_CONTACT_DISABLE; text="$STR_mplus_ui_MarkAsDisabled"; x=MP_W(0.08); y="0.603 * safeZoneH"; w=MP_W(0.151); h="0.028 * safeZoneH"; onButtonClick="[ctrlParent (_this select 0),'disable'] call mplus_fnc_contactAction"; };
class Status: mplus_Text { idc=MP_CONTACT_STATUS; text="$STR_mplus_ui_ChooseTheObservedLocation"; x=MP_W(0.009); y="0.584 * safeZoneH"; w=MP_W(0.177); h="0.018 * safeZoneH"; sizeEx="0.013 * safeZoneH"; };
class ControlsHint: mplus_ControlsHint { idc=MP_CONTACT_CONTROLS; x=MP_W(0.19); y="0.584 * safeZoneH"; w=MP_W(0.041); h="0.018 * safeZoneH"; onMouseEnter="[_this select 0,'contacts'] call mplus_fnc_controlsHint"; };
}; };
