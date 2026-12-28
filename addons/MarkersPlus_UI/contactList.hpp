class mplus_ContactListPanel: RscControlsGroupNoScrollbars
{
    idc=MP_CONTACT_LIST_PANEL;
    x=0; y=0; w=MP_W(0.44); h="0.36 * safeZoneH";
    class controls
    {
        class Background: mplus_Background
        {
            x=0; y=0; w=MP_W(0.44); h="0.36 * safeZoneH";
        };
        class Title: mplus_Title
        {
            idc=-1; text="$STR_mplus_ui_ContactReports"; font="RobotoCondensedBold";
            x=MP_W(0.009); y="0.009 * safeZoneH";
            w=MP_W(0.38); h="0.032 * safeZoneH";
        };
        class Close: mplus_Button
        {
            idc=-1; text="X"; tooltip="$STR_mplus_ui_CollapseTheReportList";
            x=MP_W(0.406); y="0.009 * safeZoneH";
            w=MP_W(0.025); h="0.032 * safeZoneH";
            onButtonClick="[] call mplus_fnc_openContactList";
        };
        class IdTitle: mplus_Text
        {
            idc=-1; text="$STR_mplus_ui_IdentificationHeading"; sizeEx="0.014 * safeZoneH"; font="RobotoCondensedBold";
            x=MP_W(0.012); y="0.051 * safeZoneH";
            w=MP_W(0.07); h="0.022 * safeZoneH";
        };
        class TypeTitle: IdTitle { text="$STR_mplus_ui_TypeCountHeading"; x=MP_W(0.084); w=MP_W(0.12); };
        class ActivityTitle: IdTitle { text="$STR_mplus_ui_ActivityHeading"; x=MP_W(0.206); w=MP_W(0.104); };
        class GridTitle: IdTitle { text="$STR_mplus_ui_GridHeading"; x=MP_W(0.312); w=MP_W(0.06); };
        class TimeTitle: IdTitle { text="$STR_mplus_ui_ObservedHeading"; x=MP_W(0.375); w=MP_W(0.056); };
        class Reports: mplus_Reports
        {
            idc=MP_CONTACT_LIST;
            x=MP_W(0.009); y="0.078 * safeZoneH";
            w=MP_W(0.422); h="0.229 * safeZoneH";
            columns[]={0,0.17,0.46,0.71,0.86};
            sizeEx="0.016 * safeZoneH"; rowHeight="0.03 * safeZoneH";
            drawSideArrows=0; idcLeft=-1; idcRight=-1;
            tooltip="$STR_mplus_ui_ClickAReportToCenter";
            onLBSelChanged="_this call mplus_fnc_selectContactList";
        };
        class Status: mplus_Text
        {
            idc=MP_CONTACT_LIST_STATUS; text=""; sizeEx="0.015 * safeZoneH";
            x=MP_W(0.009); y="0.321 * safeZoneH";
            w=MP_W(0.422); h="0.028 * safeZoneH";
        };
    };
};
