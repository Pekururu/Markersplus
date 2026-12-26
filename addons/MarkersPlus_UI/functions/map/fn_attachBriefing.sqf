// The briefing map can load before our marker library and the player are ready.
params ["_display"];
[{
    isNull (_this select 0) || {!isNil "mplus_markerLibrary" && {!isNull player}}
},{_this call mplus_fnc_attachMap},[_display]] call CBA_fnc_waitUntilAndExecute;
