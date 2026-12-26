// Lay out the example once at the presentation zoom. All subsequent edits use world coordinates.
params ["_map","_width"];
private _entries = [];
{
    _x params ["_kind","_name","_key","_color","_coords",["_planned",0],["_level",0],["_type","mil_dot"],
        ["_side",0],["_parent",""],["_mod",0],["_strength",0],["_bearing",""],["_time","-"],["_fill",0]];
    private _points = _coords apply {
        _map ctrlMapScreenToWorld [safeZoneX + safeZoneW / 2 + ((_x select 0) - 0.5) * _width,safeZoneY + (_x select 1) * safeZoneH]
    };
    private _line = [];
    if (count _points > 1) then {{_line append (_x select [0,2])} forEach _points};
    private _text = ["M+2",_kind,str _planned,str _level,_name,_time,_key,str _side,"~" + _parent,str _mod,str _strength,"~" + _bearing,"1",str _fill] joinString "|";
    _entries pushBack [0,"Solid",_color,0,_line,_points select 0,false,["ICON","POLYLINE"] select (count _points > 1),[1,1],_text,_type,[]];
} forEach [
    ["AO","NORTH","MAN","ColorBlack",[[0.19,0.25],[0.32,0.16],[0.67,0.16],[0.81,0.26],[0.81,0.70],[0.69,0.82],[0.29,0.82],[0.19,0.72]]],
    ["BND","WEST","MAN","ColorBlack",[[0.393,0.19],[0.38,0.39],[0.403,0.63],[0.39,0.79]],0,5],
    ["PL","COBALT","MAN","ColorBlue",[[0.24,0.54],[0.34,0.55],[0.47,0.59],[0.62,0.54],[0.756,0.51]]],
    ["OBJ","PINE","MAN","ColorRed",[[0.52,0.26],[0.59,0.21],[0.66,0.26],[0.65,0.36],[0.55,0.375],[0.51,0.33]],0,0,"mil_dot",0,"",0,0,"","-",2],
    ["AXIS","LARK","@Phase two","ColorBlue",[[0.55,0.72],[0.615,0.62],[0.64,0.495],[0.60,0.39]],1],
    ["UNIT","A","FR","ColorBLUFOR",[[0.29,0.692]],0,5,"b_inf",0,"1-6",1,1,"025"],
    ["UNIT","B","FR","ColorBLUFOR",[[0.464,0.704]],0,4,"b_mech_inf",0,"1-6",2,0,""],
    ["UNIT","2","EN","ColorOPFOR",[[0.744,0.32]],0,4,"o_armor",1,"3-2",0,2],
    ["UNIT","REC","INT","ColorYellow",[[0.45,0.283]],1,2,"b_recon",3,"",0,0,"","08:20"],
    ["UNIT","OBS","INT","ColorIndependent",[[0.29,0.354]],0,2,"n_inf",2],
    ["UNIT","MED","MED","ColorBLUFOR",[[0.707,0.69]],0,3,"b_med",0,"1-6"],
    ["NOTE","RALLY","LOG","ColorBlack",[[0.292,0.779]],0,0,"mil_dot",0,"",0,0,"","08:30"],
    ["NOTE","CHECKPOINT 4","ANN","ColorBlack",[[0.727,0.593]],0,0,"mil_dot",0,"",0,0,"","08:45"]
];
[2,worldName,"Northern Light",_entries]
