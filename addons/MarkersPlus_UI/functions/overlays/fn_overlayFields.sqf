#include "\markersplus_ui\script_component.hpp"
/* -----------------------------------------------------------------------------
	Function: mplus_fnc_overlayFields

	Description:
		Shows only the drawing fields that the selected type uses.

	Parameters:
		0: Map display <DISPLAY>

	Returns:
		None

	Examples:
		(begin example)
			[findDisplay 12] call mplus_fnc_overlayFields;
		(end)

	Author:
		Pek
----------------------------------------------------------------------------- */
disableSerialization;
params [
	["_display", displayNull, [displayNull]]
];

private _index = lbCurSel (_display displayCtrl MP_OV_KIND);
if (_index < 0) exitWith {};

private _kind = MP_OV_KINDS select _index;
private _unit = _kind isEqualTo "UNIT";

{
	_x params ["_show", "_ids"];
	{
		(_display displayCtrl _x) ctrlShow _show;
	} forEach _ids;
} forEach [
	[_unit, [
		MP_OV_SIDE, MP_OV_SIDE_TITLE, MP_OV_ROLE, MP_OV_ROLE_TITLE, MP_OV_PARENT, MP_OV_PARENT_TITLE,
		MP_OV_MOD, MP_OV_MOD_TITLE, MP_OV_STRENGTH, MP_OV_STRENGTH_TITLE, MP_OV_BEARING, MP_OV_BEARING_TITLE
	]],
	[_kind in ["UNIT", "BND"], [MP_OV_LEVEL, MP_OV_LEVEL_TITLE]],
	[!_unit, [MP_OV_COLOR, MP_OV_COLOR_TITLE]],
	[!(_kind in ["UNIT", "NOTE"]), [MP_OV_WIDTH, MP_OV_WIDTH_TITLE]],
	[_kind in ["OBJ", "AO"], [MP_OV_FILL, MP_OV_FILL_TITLE]]
];
