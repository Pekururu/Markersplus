class RscListNBox;
class mplus_ContactListPanel: RscControlsGroupNoScrollbars
{
    idc=MP_CONTACT_LIST_PANEL;
    x=0; y=0; w=MP_W(0.44); h="0.36 * safeZoneH";
    class controls
    {
        class Background: RscText
        {
            idc=-1; text=""; style=0;
            x=0; y=0; w=MP_W(0.44); h="0.36 * safeZoneH";
            colorBackground[]={0.07,0.08,0.09,0.98};
        };
        class Title: mplus_Text
        {
            idc=-1; text="Contact reports"; font="RobotoCondensedBold";
            x=MP_W(0.009); y="0.009 * safeZoneH";
            w=MP_W(0.38); h="0.032 * safeZoneH";
        };
        class Close: mplus_Button
        {
            idc=-1; text="X"; tooltip="Collapse the report list";
            x=MP_W(0.406); y="0.009 * safeZoneH";
            w=MP_W(0.025); h="0.032 * safeZoneH";
            onButtonClick="[] call mplus_fnc_openContactList";
        };
        class IdTitle: mplus_Text
        {
            idc=-1; text="IDENTIFICATION"; sizeEx="0.014 * safeZoneH"; font="RobotoCondensedBold";
            x=MP_W(0.012); y="0.051 * safeZoneH";
            w=MP_W(0.083); h="0.022 * safeZoneH";
        };
        class TypeTitle: IdTitle { text="TYPE / COUNT"; x=MP_W(0.096); };
        class ActivityTitle: IdTitle { text="ACTIVITY"; x=MP_W(0.18); w=MP_W(0.112); };
        class GridTitle: IdTitle { text="GRID"; x=MP_W(0.298); w=MP_W(0.06); };
        class TimeTitle: IdTitle { text="OBSERVED"; x=MP_W(0.361); w=MP_W(0.07); };
        class Reports: RscListNBox
        {
            idc=MP_CONTACT_LIST;
            x=MP_W(0.009); y="0.078 * safeZoneH";
            w=MP_W(0.422); h="0.229 * safeZoneH";
            columns[]={0,0.20,0.40,0.68,0.83};
            sizeEx="0.016 * safeZoneH"; rowHeight="0.03 * safeZoneH";
            colorText[]={0.94,0.94,0.94,1};
            colorBackground[]={0.10,0.11,0.12,1};
            colorSelectBackground[]={0.28,0.30,0.32,1};
            colorSelectBackground2[]={0.28,0.30,0.32,1};
            drawSideArrows=0; idcLeft=-1; idcRight=-1;
            tooltip="Click a report to center the map and open its details";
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
