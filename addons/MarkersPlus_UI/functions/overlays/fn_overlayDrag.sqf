// Works on a copy so a drag can be cancelled or undone in one step.
params ["_map","_points","_down","_mouse",["_snap",false]];
_down params ["_start","_index","_all"];
private _pos = _map ctrlMapScreenToWorld _mouse;
private _next = +_points;
if (_all) exitWith {
    private _delta = _pos vectorDiff (_map ctrlMapScreenToWorld _start);
    _next apply {(_x vectorAdd _delta) select [0,2]}
};
if (_snap) then {
    private _radius = _pos distance2D (_map ctrlMapScreenToWorld [(_mouse select 0) + 10 * pixelW,_mouse select 1]);
    private _nearest = _pos;
    {
        if (mplus_layers select (_y select 7) && {(mplus_layerPrefs getOrDefault [_y select 8,[true]]) select 0}) then {
            {
                private _distance = _x distance2D _pos;
                if (_distance < _radius) then {_radius = _distance; _nearest = _x};
            } forEach (_y select 1);
        };
    } forEach mplus_overlays;
    _pos = _nearest;
};
if (_index < 0) then {_next pushBack _pos} else {_next set [_index,_pos]};
_next
