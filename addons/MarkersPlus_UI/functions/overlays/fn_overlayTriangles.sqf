// Ear clipping keeps fill inside concave outlines. Cache results when indexing.
params ["_points"];
// inPolygon requires three-component world positions even for map polygons.
private _ring = _points apply {[_x select 0,_x select 1,0]};
private _area = 0;
{
    private _b = _points select ((_forEachIndex + 1) % count _points);
    _area = _area + (_x select 0) * (_b select 1) - (_b select 0) * (_x select 1);
} forEach _points;
if (_area < 0) then {reverse _ring};
private _result = [];
while {count _ring >= 3} do {
    private _ear = -1;
    {
        private _a = _ring select ((_forEachIndex + count _ring - 1) % count _ring);
        private _c = _ring select ((_forEachIndex + 1) % count _ring);
        private _triangle = [_a,_x,_c];
        if ((((_x vectorDiff _a) vectorCrossProduct (_c vectorDiff _a)) select 2) > 0 &&
            {_ring findIf {!(_x in _triangle) && {_x inPolygon _triangle}} < 0}) exitWith {
            _result append (_triangle apply {_x select [0,2]});
            _ear = _forEachIndex;
        };
    } forEach _ring;
    if (_ear < 0) exitWith {_result = []};
    _ring deleteAt _ear;
};
_result
