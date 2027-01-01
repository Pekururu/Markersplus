// Another addon replaced our dialog event. After handling a double-click ourselves,
// cancel the dialog the engine may still open for it.
if !(missionNamespace getVariable ["mplus_dialogReplaced",false]) exitWith {};
[{!isNull findDisplay 54},{(findDisplay 54) closeDisplay 2},[],0.25] call CBA_fnc_waitUntilAndExecute;
