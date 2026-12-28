// Panel config text loads in the beginner wording. Swap in Milsim terms right after creation.
disableSerialization;
params ["_container","_config"];
if ((missionNamespace getVariable ["mplus_terms",0]) != 1) exitWith {};
private _parent = if (_container isEqualType displayNull) then {controlNull} else {_container};
{
    private _control = _x;
    private _class = _config >> "controls" >> ctrlClassName _control;
    if (ctrlParentControlsGroup _control isEqualTo _parent && {isClass _class}) then {
        if (ctrlType _control == 15) then {[_control,_class] call mplus_fnc_applyTerms} else {
            private _text = getTextRaw (_class >> "text");
            if (isLocalized ((_text select [1]) + "_ms")) then {_control ctrlSetText ([_text] call mplus_fnc_text)};
            private _tooltip = getTextRaw (_class >> "tooltip");
            if (isLocalized ((_tooltip select [1]) + "_ms")) then {_control ctrlSetTooltip ([_tooltip] call mplus_fnc_text)};
        };
    };
} forEach allControls _container;
