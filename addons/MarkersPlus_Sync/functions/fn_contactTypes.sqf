// Stable record key, displayed name, map abbreviation, NATO suffix, civilian symbol.
// Keep the original keys so existing reports and saved plans remain readable.
private _terms = missionNamespace getVariable ["mplus_terms",0];
private _cache = missionNamespace getVariable ["mplus_typeCache",[]];
if (_cache param [0,-1] == _terms) exitWith {_cache select 1};
private _types = [
    ["Unknown",["STR_mplus_type_Unknown"] call mplus_fnc_text,"UNK","unknown","c_unknown"],
    ["Infantry",["STR_mplus_type_Infantry"] call mplus_fnc_text,"INF","inf","c_unknown"],
    ["MotorizedInfantry",["STR_mplus_type_MotorizedInfantry"] call mplus_fnc_text,"MOT INF","motor_inf","c_unknown"],
    ["MechanizedInfantry",["STR_mplus_type_MechanizedInfantry"] call mplus_fnc_text,"MECH INF","mech_inf","c_unknown"],
    ["Armour",["STR_mplus_type_Armour"] call mplus_fnc_text,"ARM","armor","c_unknown"],
    ["Reconnaissance",["STR_mplus_type_Reconnaissance"] call mplus_fnc_text,"RECON","recon","c_unknown"],
    ["Artillery",["STR_mplus_type_Artillery"] call mplus_fnc_text,"ART","art","c_unknown"],
    ["Mortar",["STR_mplus_type_Mortar"] call mplus_fnc_text,"MORT","mortar","c_unknown"],
    ["AntiAir",["STR_mplus_type_AntiAir"] call mplus_fnc_text,"AD","antiair","c_unknown"],
    ["Helicopter",["STR_mplus_type_Helicopter"] call mplus_fnc_text,"HELI","air","c_air"],
    ["FixedWing",["STR_mplus_type_FixedWing"] call mplus_fnc_text,"FIXED WING","plane","c_air"],
    ["UAV",["STR_mplus_type_UAV"] call mplus_fnc_text,"UAV","uav","c_air"],
    ["Naval",["STR_mplus_type_Naval"] call mplus_fnc_text,"NAV","naval","c_unknown"],
    ["HQ",["STR_mplus_type_HQ"] call mplus_fnc_text,"HQ","hq","c_unknown"],
    ["Support",["STR_mplus_type_Support"] call mplus_fnc_text,"SUP","support","c_unknown"],
    ["Medical",["STR_mplus_type_Medical"] call mplus_fnc_text,"MED","med","c_unknown"],
    ["Maintenance",["STR_mplus_type_Maintenance"] call mplus_fnc_text,"MAINT","maint","c_unknown"],
    ["Service",["STR_mplus_type_Service"] call mplus_fnc_text,"LOG","service","c_unknown"],
    ["Installation",["STR_mplus_type_Installation"] call mplus_fnc_text,"INST","installation","c_unknown"],
    ["Ordnance",["STR_mplus_type_Ordnance"] call mplus_fnc_text,"EOD","Ordnance","c_unknown"],
    ["Vehicle",["STR_mplus_type_Vehicle"] call mplus_fnc_text,"VEH","unknown","c_car"],
    ["Air",["STR_mplus_type_Air"] call mplus_fnc_text,"AIR","unknown","c_air"]
];
missionNamespace setVariable ["mplus_typeCache",[_terms,_types]];
_types
