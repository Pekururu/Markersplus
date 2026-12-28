class CfgPatches
{
    class mplus_ui
    {
        name="MarkersPlus - Placement UI";
        author="Pek";
        requiredVersion=2.14;
        requiredAddons[]={"mplus_markers","mplus_sync","A3_UI_F","cba_xeh","cba_keybinding","cba_settings","ace_markers","ace_interact_menu"};
        units[]={};
        weapons[]={};
    };
};

class CfgFunctions
{
    class mplus
    {
        class Overlays
        {
            file="\markersplus_ui\functions\overlays";
            class openOverlay {};
            class closeOverlay {};
            class overlayAction {};
            class overlayFields {};
            class overlayInput {};
            class overlayDrag {};
            class overlaySpec {};
            class readOverlay {};
            class indexOverlay {};
            class refreshOverlays {};
            class drawOverlays {};
            class drawGraphic {};
            class overlayOptions {};
            class editOverlay {};
            class overlayHistory {};
            class overlayTriangles {};
            class drawUnit {};
            class overlayLabel {};
        };
        class Map
        {
            file="\markersplus_ui\functions\map";
            class colors {};
            class mapDisplay {};
            class attachMap {};
            class attachBriefing {};
            class updateMapGestures {};
            class updateInterface {};
            class guide {};
            class applyTerms {};
            class updateTerms {};
            class initKeybinds {};
            class addSelfActions {};
            class controlsHint {};
            class handleMapInput {};
            class markerAtCursor {};
            class drawSelection {};
            class deleteLocalMarker {};
            class routeMarkerDialog {};
            class insertMarkerEvent {};
            class suppressMarkerDialog {};
            class channelAvailable {};
        };
        class Markers
        {
            file="\markersplus_ui\functions\markers";
            class togglePanel {};
            class closePanel {};
            class layoutPanel {};
            class filterMarkers {};
            class chooseSymbol {};
            class showPurpose {};
            class toggleFavorite {};
            class readOptions {};
            class setPlacement {};
            class drawPreview {};
            class rotationGesture {};
            class placeMarker {};
            class placeNumbered {};
            class nextMarkerLabel {};
            class selectMarker {};
            class editMarker {};
            class liveEdit {};
            class syncEdits {};
            class canEditMarker {};
            class ownsMapMarker {};
            class isLocalMarker {};
            class markerChannel {};
            class newMarkerName {};
            class untrackMarker {};
            class syncAceMarker {};
            class markerColors {};
            class markerColor {};
        };
        class Plans
        {
            file="\markersplus_ui\functions\plans";
            class openPlans {};
            class refreshPlans {};
            class planAction {};
            class planDetails {};
            class capturePlan {};
            class loadPlan {};
            class undoPlan {};
            class savedPlans {};
            class validatePlan {};
        };
        class Contacts
        {
            file="\markersplus_ui\functions\contacts";
            class initContacts {};
            class requestContacts {};
            class receiveContact {};
            class publishContact {};
            class forgetContact {};
            class isContact {};
            class canEditContact {};
            class openContacts {};
            class addContactHandlers {};
            class fillContactForm {};
            class closeContacts {};
            class contactAction {};
            class toggleContactStatus {};
            class submitContact {};
            class readContact {};
            class formatContact {};
            class contactAppearance {};
            class contactValueName {};
            class refreshContact {};
            class refreshContactTypes {};
            class refreshContactPreview {};
            class contactMapInput {};
            class drawContact {};
            class openContactList {};
            class refreshContactList {};
            class queueContactList {};
            class selectContactList {};
        };
    };
};

class Extended_PreInit_EventHandlers
{
    class mplus_ui
    {
        init="call compile preprocessFileLineNumbers '\markersplus_ui\XEH_preInit.sqf'";
    };
};
class Extended_PostInit_EventHandlers
{
    class mplus_ui
    {
        init="call compile preprocessFileLineNumbers '\markersplus_ui\XEH_postInit.sqf'";
    };
};

// Every map screen, including the briefing, loads under this vanilla class name.
class Extended_DisplayLoad_EventHandlers
{
    class RscDiary
    {
        mplus_ui="if (!isNil 'mplus_fnc_attachBriefing' && {ctrlIDD (_this select 0) in [37,52,53]}) then {_this call mplus_fnc_attachBriefing}";
    };
};

#include "ui.hpp"

// Route our markers before ACE installs its preview/editor handlers.
class RscDisplayInsertMarker
{
    onLoad="['onLoad',_this] call mplus_fnc_insertMarkerEvent";
    onUnload="['onUnload',_this] call mplus_fnc_insertMarkerEvent";
};
