#include "\markersplus_ui\script_component.hpp"
if (!hasInterface) exitWith {};
mplus_colors = call mplus_fnc_colors;
call mplus_fnc_initContacts;
mplus_layers = [true,true,true];
mplus_layerKeys = ["FR","EN","INT","MAN","FS","LOG","MED","ANN"];
mplus_layerNames = [];
call mplus_fnc_updateTerms;
// Per-viewer settings. Never take local locks or visibility from the network.
mplus_layerPrefs = createHashMap;
mplus_overlayScale = 1;
mplus_overlayLabels = 0;
mplus_overlayMono = false;
mplus_overlaySnap = false;
mplus_unitRoles = createHashMap;
{
    private _suffix = toLower (_x select 3);
    if !(_suffix in mplus_unitRoles) then {mplus_unitRoles set [_suffix,_x select 2]};
} forEach (call mplus_fnc_contactTypes);
mplus_overlays = createHashMap;
{[_x,false,true] call mplus_fnc_indexOverlay} forEach allMapMarkers;
{
    addMissionEventHandler [_x,{[_this select 0] call mplus_fnc_indexOverlay}];
} forEach ["MarkerCreated","MarkerUpdated"];
addMissionEventHandler ["MarkerDeleted",{[_this select 0,true] call mplus_fnc_indexOverlay}];

// ACE's mover asks this event before broadcasting the final position. Personal
// markers use its drag gesture but commit locally after ACE finishes cleanup.
["ace_markers_markerMoveEnded",{
    params ["_unit","_marker","_originalPos","_finalPos"];
    if (!([_marker] call mplus_fnc_ownsMapMarker) || {!([_marker] call mplus_fnc_isLocalMarker)}) exitWith {};
    [{
        params ["_marker","_position"];
        if (_marker in allMapMarkers) then {_marker setMarkerPosLocal _position};
    },[_marker,+_finalPos]] call CBA_fnc_execNextFrame;
    true // Suppress ACE's global move event for this personal marker.
}] call CBA_fnc_addEventHandler;

// The contact list shows marker positions, so refresh it on marker changes too.
{
    addMissionEventHandler [_x,{
        if ([_this select 0] call mplus_fnc_isContactName) then {call mplus_fnc_queueContactList};
    }];
} forEach ["MarkerCreated","MarkerUpdated","MarkerDeleted"];

// Keep ACE map gestures paused if their setting changes while a panel is open.
["CBA_SettingChanged",{
    params ["_setting"];
    if (_setting == "ace_map_gestures_enabled") then {call mplus_fnc_updateMapGestures};
}] call CBA_fnc_addEventHandler;

// Addons loaded after us can replace the marker dialog's events. Fall back to closing it.
if ((getText (configFile >> "RscDisplayInsertMarker" >> "onLoad")) find "mplus_fnc_insertMarkerEvent" < 0) then {
    missionNamespace setVariable ["mplus_dialogReplaced",true];
    diag_log "[MarkersPlus] Another addon replaced the marker dialog's onLoad event. Using the fallback for double-clicks on MarkersPlus markers.";
};

private _markers = [];
{
    private _name = getText (_x >> "name");
    // Search both wordings of the description, so everyday words such as "medic" find the right symbol.
    _markers pushBack [toLower ([_name,getText (_x >> "mplus_purpose"),localize ((getTextRaw (_x >> "mplus_purpose") select [1]) + "_ms")] joinString " "), configName _x, _name, getText (_x >> "icon"), getText (_x >> "markerClass")];
} forEach ("getNumber (_x >> 'scope') == 2 && {(configName _x select [0,6]) == 'mplus_'}" configClasses (configFile >> "CfgMarkers"));
_markers sort true;
missionNamespace setVariable ["mplus_markerLibrary", _markers];
missionNamespace setVariable ["mplus_markerSerial", 0];

addMissionEventHandler ["Map", {
    params ["_opened"];
    if (!_opened) exitWith {["close"] call mplus_fnc_guide; [findDisplay 12] call mplus_fnc_closePanel; [findDisplay 12] call mplus_fnc_closeContacts; [findDisplay 12] call mplus_fnc_closeOverlay};
    [] call mplus_fnc_requestContacts;
    [{!isNull findDisplay 12 || {!visibleMap}}, {
        if (!visibleMap) exitWith {};
        [findDisplay 12] call mplus_fnc_attachMap;
        // Introduce the tools once per player profile. The ? button reopens the guide.
        if (missionNamespace getVariable ["mplus_showToolbar",true] && {!(profileNamespace getVariable ["mplus_guideSeen",false])}) then {
            profileNamespace setVariable ["mplus_guideSeen",true];
            saveProfileNamespace;
            [] call mplus_fnc_guide;
        };
    }, [], 2] call CBA_fnc_waitUntilAndExecute;
}];
if (!isNull (call mplus_fnc_mapDisplay)) then {[call mplus_fnc_mapDisplay] call mplus_fnc_attachMap};

["ace_interact_menu_newControllableObject",{call mplus_fnc_addSelfActions}] call CBA_fnc_addEventHandler;
if (!isNull player) then {[typeOf player] call mplus_fnc_addSelfActions};

call mplus_fnc_initKeybinds;
