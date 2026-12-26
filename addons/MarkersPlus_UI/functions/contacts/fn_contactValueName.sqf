// Displayed name for a stored report value. Records keep the original English values,
// so reports and plans stay readable between languages. Compass points stay as they are.
params ["_value"];
private _key = "STR_mplus_value_" + _value;
if (isLocalized _key) then {localize _key} else {_value}
