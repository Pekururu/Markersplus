// Localized text in the player's chosen wording. Accepts a key or raw config text.
// Milsim variants use the same key with the suffix _ms. Other text has one version.
params ["_key"];
if (_key select [0,1] == "$") then {_key = _key select [1]};
if (_key select [0,4] != "STR_") exitWith {_key};
private _milsim = _key + "_ms";
if (missionNamespace getVariable ["mplus_terms",0] == 1 && {isLocalized _milsim}) then {localize _milsim} else {localize _key}
