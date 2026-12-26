// Draft geometry only. Nothing goes over the network until Place or Apply.
params ["_panel","_action",["_next",[]]];
private _points = _panel getVariable ["mplus_points",[]];
private _undo = _panel getVariable ["mplus_undo",[]];
private _redo = _panel getVariable ["mplus_redo",[]];
switch (_action) do {
    case "undo": {if (_undo isNotEqualTo []) then {_redo pushBack _points; _points = _undo deleteAt (count _undo - 1)}};
    case "redo": {if (_redo isNotEqualTo []) then {_undo pushBack _points; _points = _redo deleteAt (count _redo - 1)}};
    case "reset": {_undo = []; _redo = []; _points = []};
    default {
        if (_points isNotEqualTo _next) then {
            _undo pushBack _points;
            if (count _undo > 64) then {_undo deleteAt 0};
            _redo = [];
            _points = _next;
        };
    };
};
_panel setVariable ["mplus_points",_points];
_panel setVariable ["mplus_undo",_undo];
_panel setVariable ["mplus_redo",_redo];
_points
