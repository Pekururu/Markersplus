// The ring stores revision N at (N - 1) modulo its capacity.
// Fall back to the full index if any requested revision was overwritten.
params ["_since","_current","_cache","_changes","_limit"];
if (_since < 0 || {_current - _since > _limit}) exitWith {keys _cache};
private _markers = [];
for "_i" from _since to (_current - 1) do {
    _markers pushBack (_changes select (_i % _limit));
};
_markers arrayIntersect _markers
