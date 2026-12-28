// Contact report relay and the rules it shares with the UI. It needs only CBA, so a
// dedicated server can load this PBO without the interface.
class CfgPatches
{
    class mplus_sync
    {
        name="MarkersPlus - Contact sync";
        author="Pek";
        requiredVersion=2.14;
        requiredAddons[]={"cba_xeh","cba_events"};
        units[]={};
        weapons[]={};
    };
};

class CfgFunctions
{
    class mplus
    {
        class Sync
        {
            file="\markersplus_sync\functions";
            class changedContacts {};
            class contactAudience {};
            class contactTypes {};
            class isContactName {};
            class validateContact {};
            class text {};
        };
    };
};

class Extended_PostInit_EventHandlers
{
    class mplus_sync
    {
        init="call compile preprocessFileLineNumbers '\markersplus_sync\XEH_postInit.sqf'";
    };
};
