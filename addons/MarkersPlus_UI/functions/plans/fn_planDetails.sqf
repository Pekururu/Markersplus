#include "\markersplus_ui\script_component.hpp"
disableSerialization;
params ["_display","_plan"];
private _details = localize "STR_mplus_ui_NoSavedPlansOnThis";
if (_plan isNotEqualTo []) then {
    (_display displayCtrl MP_PLAN_NAME) ctrlSetText (_plan select 2);
    private _entries = _plan select 3;
    private _icons = {_x select 7 == "ICON"} count _entries;
    private _lines = {_x select 7 == "POLYLINE"} count _entries;
    private _areas = count _entries - _icons - _lines;
    private _contacts = {count _x == 12 && {(_x select 11) isNotEqualTo []}} count _entries;
    _details = format [localize "STR_mplus_ui_IconsReportsLinesAreas",_icons,_contacts,_lines,_areas,
        if ((_plan select 1) != worldName) then {" / " + localize "STR_mplus_ui_OtherTerrainLoadUnavailable"} else {""}];
} else {(_display displayCtrl MP_PLAN_NAME) ctrlSetText ""};
(_display displayCtrl MP_PLAN_DETAILS) ctrlSetText _details;
