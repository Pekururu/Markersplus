// Execute Local with panels closed. Restore client variables without saving CBA preferences.
private _settings = ["mplus_palette","mplus_transparency","mplus_colorBackground","mplus_colorAccent","mplus_colorText"];
private _saved = _settings apply {missionNamespace getVariable _x};
private _failures = [];
private _record = [1,"Infantry","8","Moving","Hostile","Precise","NE","<test>","09:05","Tester",[0,0,0],[2035,7,4,9,5]];
private _report = {([_record,[100,100,0]] call mplus_fnc_formatContact) select [0,2]};
private _plain = call _report;
private _alpha = compile ((getArray (configFile >> "mplus_Background" >> "colorBackground")) select 3);
mplus_colorBackground = [0,0,0];
mplus_colorAccent = [1,0,0];
mplus_colorText = [1,1,1];
{
    mplus_palette = _forEachIndex;
    mplus_colors = call mplus_fnc_colors;
    private _index = _forEachIndex;
    private _rgb = [0,4,5] apply {(mplus_colors select _x) apply {round (_x * 255)}};
    if (_rgb isNotEqualTo _x) then {_failures pushBack ["palette",_index,_rgb]};
    if (call _report isNotEqualTo _plain) then {_failures pushBack ["shared text",_index]};
    {
        mplus_transparency = _x;
        if (call _alpha != (1 - _x)) then {_failures pushBack ["transparency",_index,_x]};
    } forEach [0,1];
} forEach [
    [[20,23,24],[255,181,71],[230,233,232]],
    [[21,24,16],[175,196,91],[230,232,220]],
    [[17,22,29],[102,178,242],[227,233,240]],
    [[22,20,28],[184,151,244],[233,230,239]],
    [[18,18,18],[217,217,217],[235,235,235]],
    [[0,0,0],[255,0,0],[255,255,255]]
];
{
    _x params ["_index","_expected"];
    if ((mplus_colors select _index) vectorDistance _expected > 0.00001) then {_failures pushBack ["shade",_index]};
} forEach [[1,[0.06,0.06,0.06]],[2,[0.125,0.125,0.125]],[3,[0.23,0.23,0.23]],[6,[0.74,0.74,0.74]],[7,[1,0.56,0.56]]];
{missionNamespace setVariable [_x,_saved select _forEachIndex]} forEach _settings;
mplus_colors = call mplus_fnc_colors;
hint format ["Appearance failures: %1",_failures];
_failures
