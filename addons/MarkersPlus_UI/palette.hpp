// Colors shared by config arrays and SQF. fn_colors builds mplus_colors from the player's settings.
// ui.hpp defines MP_CONFIG: Arma evaluates string array entries when the display opens.
#ifdef MP_CONFIG
#define MP_COMPONENT(i,c) MP_QUOTE(((missionNamespace getVariable 'mplus_colors') select i) select c)
#define MP_FADE MP_QUOTE(1 - (missionNamespace getVariable 'mplus_transparency'))
#else
#define MP_COMPONENT(i,c) ((mplus_colors select i) select c)
#endif
#define MP_SHADE(i) MP_COMPONENT(i,0),MP_COMPONENT(i,1),MP_COMPONENT(i,2)

#define MP_MAIN MP_SHADE(0)
#define MP_SURFACE MP_SHADE(1)
#define MP_SLOT MP_SHADE(2)
#define MP_EDGE MP_SHADE(3)
#define MP_ACCENT MP_SHADE(4)
#define MP_TEXT MP_SHADE(5)
#define MP_SECONDARY MP_SHADE(6)
#define MP_PREVIEW MP_SHADE(7)
#define MP_SELECTED MP_SHADE(8)
#define MP_SECONDARY_HTML (mplus_colors select 9)
#define MP_TEXT_HTML (mplus_colors select 10)
#define MP_INVALID 0.83922,0.41961,0.39608
