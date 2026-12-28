// Goals in plain words. Each button opens the tool that does it.
class mplus_GuideTool: mplus_Button
{
    text="?";
    font="RobotoCondensedBold";
    sizeEx="0.026 * safeZoneH";
    colorText[]={MP_ACCENT,1};
    colorBackground[]={MP_SURFACE,1};
};
class mplus_GuidePanel: RscControlsGroupNoScrollbars
{
    idc=MP_GUIDE;
    x=0; y=0; w=MP_W(0.24); h="0.64 * safeZoneH";
    class controls
    {
        class Background: mplus_Background
        {
            x=0; y=0; w=MP_W(0.24); h="0.64 * safeZoneH";
        };
        class Title: mplus_Title
        {
            idc=-1; text="$STR_mplus_ui_Guide"; font="RobotoCondensedBold";
            x=MP_W(0.009); y="0.009 * safeZoneH"; w=MP_W(0.19); h="0.032 * safeZoneH";
        };
        class Close: mplus_Button
        {
            idc=-1; text="X";
            x=MP_W(0.206); y="0.009 * safeZoneH"; w=MP_W(0.025); h="0.032 * safeZoneH";
            onButtonClick="['close'] call mplus_fnc_guide";
        };
        class Question: mplus_Text
        {
            idc=-1; text="$STR_mplus_ui_GuideQuestion";
            x=MP_W(0.009); y="0.048 * safeZoneH"; w=MP_W(0.222); h="0.028 * safeZoneH";
        };
        class Mark: mplus_Button
        {
            idc=-1; text="$STR_mplus_ui_GuideMark";
            x=MP_W(0.009); y="0.082 * safeZoneH"; w=MP_W(0.222); h="0.034 * safeZoneH";
            onButtonClick="['markers'] call mplus_fnc_guide";
        };
        class MarkText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ui_GuideMarkText"; style=16; sizeEx="0.016 * safeZoneH";
            x=MP_W(0.009); y="0.118 * safeZoneH"; w=MP_W(0.222); h="0.042 * safeZoneH";
        };
        class Report: mplus_Button
        {
            idc=-1; text="$STR_mplus_ui_GuideReport";
            x=MP_W(0.009); y="0.170 * safeZoneH"; w=MP_W(0.222); h="0.034 * safeZoneH";
            onButtonClick="['contacts'] call mplus_fnc_guide";
        };
        class ReportText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ui_GuideReportText"; style=16; sizeEx="0.016 * safeZoneH";
            x=MP_W(0.009); y="0.206 * safeZoneH"; w=MP_W(0.222); h="0.042 * safeZoneH";
        };
        class Draw: mplus_Button
        {
            idc=-1; text="$STR_mplus_ui_GuideDraw";
            x=MP_W(0.009); y="0.258 * safeZoneH"; w=MP_W(0.222); h="0.034 * safeZoneH";
            onButtonClick="['overlay'] call mplus_fnc_guide";
        };
        class DrawText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ui_GuideDrawText"; style=16; sizeEx="0.016 * safeZoneH";
            x=MP_W(0.009); y="0.294 * safeZoneH"; w=MP_W(0.222); h="0.042 * safeZoneH";
        };
        class List: mplus_Button
        {
            idc=-1; text="$STR_mplus_ui_GuideList";
            x=MP_W(0.009); y="0.346 * safeZoneH"; w=MP_W(0.222); h="0.034 * safeZoneH";
            onButtonClick="['list'] call mplus_fnc_guide";
        };
        class ListText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ui_GuideListText"; style=16; sizeEx="0.016 * safeZoneH";
            x=MP_W(0.009); y="0.382 * safeZoneH"; w=MP_W(0.222); h="0.042 * safeZoneH";
        };
        class Plans: mplus_Button
        {
            idc=-1; text="$STR_mplus_ui_GuidePlans";
            x=MP_W(0.009); y="0.434 * safeZoneH"; w=MP_W(0.222); h="0.034 * safeZoneH";
            onButtonClick="['plans'] call mplus_fnc_guide";
        };
        class PlansText: mplus_Text
        {
            idc=-1; text="$STR_mplus_ui_GuidePlansText"; style=16; sizeEx="0.016 * safeZoneH";
            x=MP_W(0.009); y="0.470 * safeZoneH"; w=MP_W(0.222); h="0.042 * safeZoneH";
        };
        class Footer: mplus_Text
        {
            idc=-1; text="$STR_mplus_ui_GuideFooter"; style=16; sizeEx="0.016 * safeZoneH";
            x=MP_W(0.009); y="0.530 * safeZoneH"; w=MP_W(0.222); h="0.10 * safeZoneH"; colorText[]={MP_SECONDARY,1};
        };
    };
};
