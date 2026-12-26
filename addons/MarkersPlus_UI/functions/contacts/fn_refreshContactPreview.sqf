#include "\markersplus_ui\script_component.hpp"
disableSerialization;
// Show the report text below the form, moved down while Details is open.
params ["_display","_record","_position","_missing"];
private _y = [.287,.422] select (_display getVariable ["mplus_contactDetails",false]);
private _title = _display displayCtrl MP_CONTACT_PREVIEW_TITLE;
private _pos = ctrlPosition _title; _pos set [1,_y * safeZoneH]; _title ctrlSetPosition _pos; _title ctrlCommit 0;
private _preview = text "Pick the observed location on the map.";
if (_missing) then {_preview = text "Full report details are unavailable. Shared details require MarkersPlus on the server and reporting client."} else {
    if (_record isEqualTo []) then {_preview = text "Enter a count using digits, or leave it blank. Observation time must use HH:MM (00:00 to 23:59)."} else {
        if (_position isNotEqualTo []) then {_preview = ([_record,_position] call mplus_fnc_formatContact) select 2};
    };
};
// Fit the content instead of reserving a tall scrollable blank area.
private _text = _display displayCtrl MP_CONTACT_PREVIEW;
_text ctrlSetStructuredText _preview;
private _textHeight = (ctrlTextHeight _text + .006 * safeZoneH) max (.025 * safeZoneH);
_pos = ctrlPosition _text;
_pos set [3,_textHeight];
_text ctrlSetPosition _pos;
_text ctrlCommit 0;
private _previewY = _y + .022;
private _previewGroup = _display displayCtrl MP_CONTACT_PREVIEW_GROUP;
_pos = ctrlPosition _previewGroup;
_pos set [1,_previewY * safeZoneH];
_pos set [3,(.540 - _previewY) * safeZoneH];
_previewGroup ctrlSetPosition _pos;
_previewGroup ctrlCommit 0;
