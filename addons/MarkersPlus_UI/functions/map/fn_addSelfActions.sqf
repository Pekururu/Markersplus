// ACE sends [className], once per controlled class, rather than a unit object.
private _class = _this param [0,""];
if !(_class isEqualType "") exitWith {};
if (_class == "") exitWith {};
private _registered = missionNamespace getVariable ["mplus_plansActionClasses",[]];
if (_class in _registered) exitWith {};
private _category = ["mplus_menu","M+","\markersplus\data\logo.paa",{},
    {[_player,_target,[]] call ace_common_fnc_canInteractWith}] call ace_interact_menu_fnc_createAction;
private _path = [_class,1,["ACE_SelfActions"],_category] call ace_interact_menu_fnc_addActionToClass;
private _action = ["mplus_plans",localize "STR_mplus_ui_SavedPlans","\a3\ui_f\data\IGUI\Cfg\simpleTasks\types\map_ca.paa",{
    [] call mplus_fnc_openPlans;
},{[_player,_target,[]] call ace_common_fnc_canInteractWith}] call ace_interact_menu_fnc_createAction;
[_class,1,_path,_action] call ace_interact_menu_fnc_addActionToClass;
private _contactAction = ["mplus_contacts",(["STR_mplus_ui_ContactReport"] call mplus_fnc_text),"\markersplus_ui\data\contact_tool.paa",{
    [] call mplus_fnc_openContacts;
},{[_player,_target,[]] call ace_common_fnc_canInteractWith}] call ace_interact_menu_fnc_createAction;
[_class,1,_path,_contactAction] call ace_interact_menu_fnc_addActionToClass;
private _contactList = ["mplus_contactList",(["STR_mplus_ui_ContactList"] call mplus_fnc_text),"\a3\ui_f\data\IGUI\Cfg\simpleTasks\types\documents_ca.paa",{
    [] call mplus_fnc_openContactList;
},{[_player,_target,[]] call ace_common_fnc_canInteractWith}] call ace_interact_menu_fnc_createAction;
[_class,1,_path,_contactList] call ace_interact_menu_fnc_addActionToClass;
_registered pushBack _class;
missionNamespace setVariable ["mplus_plansActionClasses",_registered];
