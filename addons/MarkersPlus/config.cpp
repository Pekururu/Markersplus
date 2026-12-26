class CfgPatches
{
    class mplus_markers
    {
        author="Pek";
        requiredVersion=2.14;
        requiredAddons[]={"A3_Data_F"};
        units[]={};
        weapons[]={};
    };
};

class CfgMods
{
    class Mod_Base;
    class MarkerPlus: Mod_Base
    {
        dir="MarkersPlus";
        name="MarkersPlus";
        author="Pek";
        picture="\markersplus\data\logo.paa";
        logo="\markersplus\data\logo.paa";
        logoOver="\markersplus\data\logoOver.paa";
        logoSmall="\markersplus\data\logo.paa";
        tooltip="MarkersPlus";
        tooltipOwned="MarkersPlus";
        actionName="GitHub";
        action="https://github.com/Pekururu/Markersplus";
        overview="Tactical map symbols, contact reports and saved plans for Arma 3. Requires CBA_A3 and ACE3.";
        dlcColor[]={1,0.7294,0.1490,1};
        hideName=0;
        hidePicture=0;
    };
};

class CfgAddons
{
    class PreloadAddons
    {
        class MarkersPlus
        {
            list[]=
            {
                "mplus_markers"
            };
        };
    };
};

class CfgMarkers
{
    // Base Classes
    class mplus_BaseMarker
    {
        name="Base Marker";
        icon="markersplus\data\img\aapoint_ca.paa";
        color[]={0,0,0,1};
        size=32;
        shadow=0;
        scope=0;
        showEditorMarkerColor=1;
        markerClass="mplus_movement";
    };
    class mplus_aapoint: mplus_BaseMarker
    {
        name="$STR_mplus_marker_aapoint";
        mplus_purpose="$STR_mplus_purpose_aapoint";
        icon="markersplus\data\img\aapoint_ca.paa";
        scope=2;
        markerClass="mplus_points";
        size=16;
    };
    class mplus_ambush: mplus_BaseMarker
    {
        name="$STR_mplus_marker_ambush";
        mplus_purpose="$STR_mplus_purpose_ambush";
        icon="markersplus\data\img\ambush_ca.paa";
        scope=2;
        markerClass="mplus_tasks";
        size=40;
    };

    // Tasks - Use inheritance to specify unique icons
    class mplus_attackbyfire: mplus_ambush 
    {
        name="$STR_mplus_marker_attackbyfire";
        mplus_purpose="$STR_mplus_purpose_attackbyfire";
        icon="markersplus\data\img\attackbyfire_ca.paa";
    };
    class mplus_breach: mplus_ambush 
    {
        name="$STR_mplus_marker_breach";
        mplus_purpose="$STR_mplus_purpose_breach";
        icon="markersplus\data\img\breach_ca.paa";
    };
    class mplus_bypass: mplus_ambush 
    {
        name="$STR_mplus_marker_bypass";
        mplus_purpose="$STR_mplus_purpose_bypass";
        icon="markersplus\data\img\bypass_ca.paa";
    };
    class mplus_clear: mplus_ambush 
    {
        name="$STR_mplus_marker_clear";
        mplus_purpose="$STR_mplus_purpose_clear";
        icon="markersplus\data\img\clear_ca.paa";
    };
    class mplus_disengage: mplus_ambush 
    {
        name="$STR_mplus_marker_disengage";
        mplus_purpose="$STR_mplus_purpose_disengage";
        icon="markersplus\data\img\disengage_ca.paa";
    };
    class mplus_exfiltrate: mplus_ambush 
    {
        name="$STR_mplus_marker_exfiltrate";
        mplus_purpose="$STR_mplus_purpose_exfiltrate";
        icon="markersplus\data\img\exfiltrate_ca.paa";
    };
    class mplus_followassume: mplus_ambush 
    {
        name="$STR_mplus_marker_followassume";
        mplus_purpose="$STR_mplus_purpose_followassume";
        icon="markersplus\data\img\followassume_ca.paa";
    };
    class mplus_followsupport: mplus_ambush 
    {
        name="$STR_mplus_marker_followsupport";
        mplus_purpose="$STR_mplus_purpose_followsupport";
        icon="markersplus\data\img\followsupport_ca.paa";
    };
    class mplus_occupy: mplus_ambush 
    {
        name="$STR_mplus_marker_occupy";
        mplus_purpose="$STR_mplus_purpose_occupy";
        icon="markersplus\data\img\occupy_ca.paa";
    };
    class mplus_retain: mplus_ambush 
    {
        name="$STR_mplus_marker_retain";
        mplus_purpose="$STR_mplus_purpose_retain";
        icon="markersplus\data\img\retain_ca.paa";
    };
    class mplus_secure: mplus_ambush 
    {
        name="$STR_mplus_marker_secure";
        mplus_purpose="$STR_mplus_purpose_secure";
        icon="markersplus\data\img\secure_ca.paa";
    };
    class mplus_seize: mplus_ambush 
    {
        name="$STR_mplus_marker_seize";
        mplus_purpose="$STR_mplus_purpose_seize";
        icon="markersplus\data\img\seize_ca.paa";
    };
    class mplus_supportbyfire: mplus_ambush 
    {
        name="$STR_mplus_marker_supportbyfire";
        mplus_purpose="$STR_mplus_purpose_supportbyfire";
        icon="markersplus\data\img\supportbyfire_ca.paa";
    };
    class mplus_block: mplus_ambush 
    {
        name="$STR_mplus_marker_block";
        mplus_purpose="$STR_mplus_purpose_block";
        icon="markersplus\data\img\block_ca.paa";
    };
    class mplus_canalize: mplus_ambush 
    {
        name="$STR_mplus_marker_canalize";
        mplus_purpose="$STR_mplus_purpose_canalize";
        icon="markersplus\data\img\canalize_ca.paa";
    };
    class mplus_contain: mplus_ambush 
    {
        name="$STR_mplus_marker_contain";
        mplus_purpose="$STR_mplus_purpose_contain";
        icon="markersplus\data\img\contain_ca.paa";
    };
    class mplus_destroy: mplus_ambush 
    {
        name="$STR_mplus_marker_destroy";
        mplus_purpose="$STR_mplus_purpose_destroy";
        icon="markersplus\data\img\destroy_ca.paa";
    };
    class mplus_disrupt: mplus_ambush 
    {
        name="$STR_mplus_marker_disrupt";
        mplus_purpose="$STR_mplus_purpose_disrupt";
        icon="markersplus\data\img\disrupt_ca.paa";
    };
    class mplus_fix: mplus_ambush 
    {
        name="$STR_mplus_marker_fix";
        mplus_purpose="$STR_mplus_purpose_fix";
        icon="markersplus\data\img\fix_ca.paa";
    };
    class mplus_isolate: mplus_ambush 
    {
        name="$STR_mplus_marker_isolate";
        mplus_purpose="$STR_mplus_purpose_isolate";
        icon="markersplus\data\img\isolate_ca.paa";
    };
    class mplus_interdict: mplus_ambush 
    {
        name="$STR_mplus_marker_interdict";
        mplus_purpose="$STR_mplus_purpose_interdict";
        icon="markersplus\data\img\interdict_ca.paa";
    };
    class mplus_neutralize: mplus_ambush 
    {
        name="$STR_mplus_marker_neutralize";
        mplus_purpose="$STR_mplus_purpose_neutralize";
        icon="markersplus\data\img\neutralize_ca.paa";
    };
    class mplus_supress: mplus_ambush 
    {
        // Keep the original identifier for existing missions.
        name="$STR_mplus_marker_suppress";
        mplus_purpose="$STR_mplus_purpose_suppress";
        icon="markersplus\data\img\suppress_ca.paa";
    };
    class mplus_turn: mplus_ambush 
    {
        name="$STR_mplus_marker_turn";
        mplus_purpose="$STR_mplus_purpose_turn";
        icon="markersplus\data\img\turn_ca.paa";
    };
    class mplus_cordonknock: mplus_ambush 
    {
        name="$STR_mplus_marker_cordonknock";
        mplus_purpose="$STR_mplus_purpose_cordonknock";
        icon="markersplus\data\img\cordonknock_ca.paa";
    };
    class mplus_cordonsearch: mplus_ambush 
    {
        name="$STR_mplus_marker_cordonsearch";
        mplus_purpose="$STR_mplus_purpose_cordonsearch";
        icon="markersplus\data\img\cordonsearch_ca.paa";
    };
    class mplus_guard: mplus_ambush 
    {
        name="$STR_mplus_marker_guard";
        mplus_purpose="$STR_mplus_purpose_guard";
        icon="markersplus\data\img\guard_ca.paa";
    };
    class mplus_screen: mplus_ambush 
    {
        name="$STR_mplus_marker_screen";
        mplus_purpose="$STR_mplus_purpose_screen";
        icon="markersplus\data\img\screen_ca.paa";
    };
    class mplus_cover: mplus_ambush 
    {
        name="$STR_mplus_marker_cover";
        mplus_purpose="$STR_mplus_purpose_cover";
        icon="markersplus\data\img\cover_ca.paa";
    };

    // Movement and Maneuver
    class mplus_feintattack: mplus_BaseMarker
    {
        name="$STR_mplus_marker_feintattack";
        mplus_purpose="$STR_mplus_purpose_feintattack";
        icon="markersplus\data\img\feintattack_ca.paa";
        scope=2;
        markerClass="mplus_movement";
        size=40;
    };
    class mplus_mainattack: mplus_feintattack 
    {
        name="$STR_mplus_marker_mainattack";
        mplus_purpose="$STR_mplus_purpose_mainattack";
        icon="markersplus\data\img\mainattack_ca.paa";
    };
    class mplus_phaseline: mplus_feintattack 
    {
        name="$STR_mplus_marker_phaseline";
        mplus_purpose="$STR_mplus_purpose_phaseline";
        icon="markersplus\data\img\phaseline_ca.paa";
    };

    // Points
    class mplus_checkpoint: mplus_aapoint 
    {
        name="$STR_mplus_marker_checkpoint";
        mplus_purpose="$STR_mplus_purpose_checkpoint";
        icon="markersplus\data\img\checkpoint_ca.paa";
        size=40;
    };
    class mplus_linkuppoint: mplus_checkpoint 
    {
        name="$STR_mplus_marker_linkuppoint";
        mplus_purpose="$STR_mplus_purpose_linkuppoint";
        icon="markersplus\data\img\linkuppoint_ca.paa";
    };
    class mplus_passagepoint: mplus_checkpoint 
    {
        name="$STR_mplus_marker_passagepoint";
        mplus_purpose="$STR_mplus_purpose_passagepoint";
        icon="markersplus\data\img\passagepoint_ca.paa";
    };
    class mplus_rallypoint: mplus_checkpoint 
    {
        name="$STR_mplus_marker_rallypoint";
        mplus_purpose="$STR_mplus_purpose_rallypoint";
        icon="markersplus\data\img\rallypoint_ca.paa";
    };
    class mplus_releasepoint: mplus_checkpoint 
    {
        name="$STR_mplus_marker_releasepoint";
        mplus_purpose="$STR_mplus_purpose_releasepoint";
        icon="markersplus\data\img\releasepoint_ca.paa";
    };
    class mplus_startpoint: mplus_checkpoint 
    {
        name="$STR_mplus_marker_startpoint";
        mplus_purpose="$STR_mplus_purpose_startpoint";
        icon="markersplus\data\img\startpoint_ca.paa";
    };
    class mplus_departurepoint: mplus_checkpoint 
    {
        name="$STR_mplus_marker_departurepoint";
        mplus_purpose="$STR_mplus_purpose_departurepoint";
        icon="markersplus\data\img\departurepoint_ca.paa";
    };
    class mplus_civpoint: mplus_checkpoint 
    {
        name="$STR_mplus_marker_civpoint";
        mplus_purpose="$STR_mplus_purpose_civpoint";
        icon="markersplus\data\img\civpoint_ca.paa";
    };
    class mplus_detaineepoint: mplus_checkpoint
    {
        name="$STR_mplus_marker_detaineepoint";
        mplus_purpose="$STR_mplus_purpose_detaineepoint";
        icon="markersplus\data\img\detaineepoint_ca.paa";
    };
    class mplus_iprp: mplus_checkpoint 
    {
        name="$STR_mplus_marker_iprp";
        mplus_purpose="$STR_mplus_purpose_iprp";
        icon="markersplus\data\img\iprp_ca.paa";
    };
    class mplus_sarpoint: mplus_checkpoint 
    {
        name="$STR_mplus_marker_sarpoint";
        mplus_purpose="$STR_mplus_purpose_sarpoint";
        icon="markersplus\data\img\sarpoint_ca.paa";
    };
    class mplus_ammopoint: mplus_checkpoint 
    {
        name="$STR_mplus_marker_ammopoint";
        mplus_purpose="$STR_mplus_purpose_ammopoint";
        icon="markersplus\data\img\ammopoint_ca.paa";
    };
    class mplus_ccppoint: mplus_checkpoint 
    {
        name="$STR_mplus_marker_ccppoint";
        mplus_purpose="$STR_mplus_purpose_ccppoint";
        icon="markersplus\data\img\ccppoint_ca.paa";
    };
    class mplus_medevac: mplus_checkpoint 
    {
        name="$STR_mplus_marker_medevac";
        mplus_purpose="$STR_mplus_purpose_medevac";
        icon="markersplus\data\img\medevac_ca.paa";
    };
    class mplus_r3p: mplus_checkpoint 
    {
        name="$STR_mplus_marker_r3p";
        mplus_purpose="$STR_mplus_purpose_r3p";
        icon="markersplus\data\img\r3p_ca.paa";
    };
    class mplus_waypoint: mplus_checkpoint 
    {
        name="$STR_mplus_marker_waypoint";
        mplus_purpose="$STR_mplus_purpose_waypoint";
        icon="markersplus\data\img\waypoint_ca.paa";
    };
};

class CfgMarkerClasses
{
    class mplus_tasks 
    {
        displayName="$STR_mplus_marker_tasks";
    };
    class mplus_movement 
    {
        displayName="$STR_mplus_marker_movement";
    };
    class mplus_points 
    {
        displayName="$STR_mplus_marker_points";
    };
};
