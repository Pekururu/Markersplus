if (!hasInterface) exitWith {};
[] spawn {
    disableSerialization;
    waitUntil {uiSleep 0.1; !isNull player && {time > 0}};
    player allowDamage false;
    if (isNil "mplus_fnc_openOverlay" || {isNil "mplus_fnc_overlayOptions"}) exitWith {
        hint "Load the MarkersPlus dev build with CBA_A3 and ACE3 to run this showcase.";
    };
    openMap true;
    waitUntil {uiSleep 0.1; visibleMap && {!isNull (call mplus_fnc_mapDisplay)}};
    uiSleep 0.5;
    private _d = call mplus_fnc_mapDisplay;
    private _map = _d displayCtrl 51;
    private _w = safeZoneW min (safeZoneH * pixelW / pixelH * 16 / 9);
    private _centre = [3570,5230];
    _map ctrlMapAnimAdd [0,0.135,_centre];
    ctrlMapAnimCommit _map;
    uiSleep 0.25;
    private _pan = _map ctrlMapScreenToWorld [safeZoneX + safeZoneW / 2 + 0.14 * _w,safeZoneY + safeZoneH / 2];
    _d setVariable ["showcase_centres",[_centre,_pan]];
    _d setVariable ["showcase_plan",[_map,_w] call compile preprocessFileLineNumbers "scene.sqf"];
    showcase_page = compile preprocessFileLineNumbers "page.sqf";
    private _controls = [];
    private _create = {
        params ["_class","_id","_text","_x","_y","_width","_height"];
        private _ctrl = _d ctrlCreate [_class,_id];
        _ctrl ctrlSetPosition [safeZoneX + safeZoneW / 2 + (_x - 0.5) * _w,safeZoneY + _y * safeZoneH,_width * _w,_height * safeZoneH];
        _ctrl ctrlSetText _text;
        _ctrl ctrlCommit 0;
        _controls pushBack _ctrl;
        _ctrl
    };
    private _bar = ["mplus_Text",89900,"",0.125,0.064,0.75,0.061] call _create;
    _bar ctrlSetBackgroundColor [0.026,0.036,0.044,0.96];
    private _title = ["mplus_Title",89901,"M+   /   NORTHERN LIGHT",0.137,0.073,0.19,0.042] call _create;
    _title ctrlSetFont "RobotoCondensedBold";
    _title ctrlSetTextColor [1,0.73,0.29,1];
    {
        private _button = ["mplus_Button",89910 + _forEachIndex,_x,0.333 + 0.089 * _forEachIndex,0.074,0.084,0.041] call _create;
        _button ctrlAddEventHandler ["ButtonClick",{
            private _index = ctrlIDC (_this select 0) - 89910;
            if (_index == 5) exitWith {{_x ctrlShow false} forEach ((ctrlParent (_this select 0)) getVariable "showcase_controls")};
            [ctrlParent (_this select 0),_index] spawn showcase_page;
        }];
    } forEach ["01   Overview","02   Units","03   Layers","04   Edit","Reset","Hide   [Home]"];
    private _caption = ["mplus_Text",89902,"",0.175,0.879,0.65,0.044] call _create;
    _caption ctrlSetBackgroundColor [0.026,0.036,0.044,0.94];
    _caption ctrlSetTextColor [1,1,1,1];
    _d setVariable ["showcase_controls",_controls];
    _d displayAddEventHandler ["KeyDown",{
        params ["_d","_key"];
        if (_key != 199) exitWith {false};
        private _show = !ctrlShown (_d displayCtrl 89900);
        {_x ctrlShow _show} forEach (_d getVariable "showcase_controls");
        true
    }];
    [_d,4] call showcase_page;
};
