// Drop a deleted marker from ACE's list and our personal plan icons.
params ["_marker"];
ace_markers_userPlacedMarkers = ace_markers_userPlacedMarkers - [_marker];
missionNamespace setVariable ["mplus_personalPlanIcons",(missionNamespace getVariable ["mplus_personalPlanIcons",[]]) - [_marker]];
