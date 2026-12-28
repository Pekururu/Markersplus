// Interface width: the full screen up to 16:9, then capped so panels stay compact.
// Safe zone units can have different pixel scales on the two axes.
#define MP_UI_W (safeZoneW min (safeZoneH * pixelW / pixelH * 16 / 9))
#define MP_QUOTE(VALUE) #VALUE
// Config expressions: a width, and a horizontal position kept around the screen centre.
#define MP_W(FACTOR) MP_QUOTE(FACTOR * MP_UI_W)
#define MP_CENTER_X(FACTOR) MP_QUOTE(safeZoneX + 0.5 * safeZoneW + (FACTOR - 0.5) * MP_UI_W)

#include "palette.hpp"

// Single-player, multiplayer host and multiplayer client briefing screens.
#define MP_BRIEFING_IDDS [37,52,53]

#define MP_BUTTON 81000
#define MP_PANEL 81001
#define MP_SEARCH 81010
#define MP_CATEGORY 81011
#define MP_GRID 81012
#define MP_LABEL 81013
#define MP_COLOR 81014
#define MP_SIZE 81015
#define MP_DIRECTION 81016
#define MP_CHANNEL 81017
#define MP_PLACE 81019
#define MP_STATUS 81020
#define MP_CLOSE 81021
#define MP_DELETE 81024
#define MP_NEW 81025
#define MP_PURPOSE 81026
#define MP_PURPOSE_NAME 81027
#define MP_LABEL_TITLE 81028
#define MP_COLOR_TITLE 81029
#define MP_CHANNEL_TITLE 81030
#define MP_SIZE_TITLE 81031
#define MP_DIRECTION_TITLE 81032
#define MP_CONTROLS 81037
#define MP_KEEP 81038

#define MP_PLANS 81033
#define MP_PLANS_DISPLAY 81100
#define MP_PLAN_LIST 81101
#define MP_PLAN_NAME 81102
#define MP_PLAN_CHANNEL 81103
#define MP_PLAN_STATUS 81104
#define MP_PLAN_TERRAIN 81105

#define MP_TITLE 81034
#define MP_FAVORITE 81035
#define MP_GRID_EMPTY 81036
#define MP_PLAN_DETAILS 81116

#define MP_CONTACT_BUTTON 81200
#define MP_CONTACT_PANEL 81201
#define MP_CONTACT_TITLE 81202
#define MP_CONTACT_LOCATION 81203
#define MP_CONTACT_TYPE 81204
#define MP_CONTACT_COUNT 81205
#define MP_CONTACT_ACTIVITY 81206
#define MP_CONTACT_CHANNEL 81207
#define MP_CONTACT_DETAILS_BUTTON 81208
#define MP_CONTACT_DETAILS 81209
#define MP_CONTACT_AFFILIATION 81210
#define MP_CONTACT_ACCURACY 81211
#define MP_CONTACT_MOVEMENT 81212
#define MP_CONTACT_TIME 81213
#define MP_CONTACT_NOTE 81214
#define MP_CONTACT_PREVIEW_GROUP 81215
#define MP_CONTACT_PREVIEW 81216
#define MP_CONTACT_CREATE 81217
#define MP_CONTACT_COPY 81218
#define MP_CONTACT_DELETE 81219
#define MP_CONTACT_STATUS 81220
#define MP_CONTACT_PREVIEW_TITLE 81221
#define MP_CONTACT_NOW 81222
#define MP_CONTACT_DISABLE 81223
#define MP_CONTACT_ESTIMATE 81224
#define MP_CONTACT_CONTROLS 81225
#define MP_PLAN_CONTROLS 81117
#define MP_PLAN_EMPTY 81118
#define MP_PLAN_SCOPE 81119

#define MP_CONTACT_LIST_PANEL 81300
#define MP_CONTACT_LIST 81301
#define MP_CONTACT_LIST_STATUS 81304

#define MP_GUIDE_BUTTON 81500
#define MP_GUIDE 81501
// Symbols most players need first.
#define MP_COMMON ["mplus_aapoint","mplus_waypoint","mplus_rallypoint","mplus_linkuppoint","mplus_checkpoint","mplus_ammopoint","mplus_r3p","mplus_ccppoint","mplus_medevac","mplus_mainattack","mplus_clear","mplus_secure","mplus_ambush","mplus_supportbyfire","mplus_exfiltrate"]

#define MP_OV_KINDS ["PL","BND","AXIS","OBJ","AO","UNIT","NOTE"]
#define MP_OVERLAY_BUTTON 81400
#define MP_OVERLAY 81401
#define MP_OV_KIND 81402
#define MP_OV_NAME 81403
#define MP_OV_STATUS 81404
#define MP_OV_TIME 81405
#define MP_OV_SIDE 81406
#define MP_OV_ROLE 81407
#define MP_OV_LEVEL 81408
#define MP_OV_COLOR 81409
#define MP_OV_CHANNEL 81410
#define MP_OV_UNDO 81411
#define MP_OV_RESET 81412
#define MP_OV_SAVE 81413
#define MP_OV_HINT 81414
#define MP_OV_LINES 81415
#define MP_OV_UNITS 81416
#define MP_OV_NOTES 81417
#define MP_OV_LIST 81418
#define MP_OV_DELETE 81419
#define MP_OV_CENTER 81420
#define MP_OV_COUNT 81421
#define MP_OV_DETAILS 81422
#define MP_OV_TOGGLE 81423
#define MP_OV_LAYER 81424
#define MP_OV_MANAGER 81425
#define MP_OV_NEWLAYER 81426
#define MP_OV_VISIBLE 81427
#define MP_OV_LOCK 81428
#define MP_OV_OPACITY 81429
#define MP_OV_PARENT 81430
#define MP_OV_MOD 81431
#define MP_OV_STRENGTH 81432
#define MP_OV_BEARING 81433
#define MP_OV_WIDTH 81434
#define MP_OV_FILL 81435
#define MP_OV_MONO 81436
#define MP_OV_SIZE 81437
#define MP_OV_LABELS 81438
#define MP_OV_SNAP 81439
#define MP_OV_REDO 81440
#define MP_OV_EDIT 81441
#define MP_OV_COPY 81442
#define MP_OV_LEGEND 81443
// Type buttons follow the MP_OV_KINDS order.
#define MP_OV_TYPE_PL 81450
#define MP_OV_TYPE_BND 81451
#define MP_OV_TYPE_AXIS 81452
#define MP_OV_TYPE_OBJ 81453
#define MP_OV_TYPE_AO 81454
#define MP_OV_TYPE_UNIT 81455
#define MP_OV_TYPE_NOTE 81456
#define MP_OV_NAME_TITLE 81457
#define MP_OV_SIDE_TITLE 81458
#define MP_OV_ROLE_TITLE 81459
#define MP_OV_LEVEL_TITLE 81460
#define MP_OV_COLOR_TITLE 81461
#define MP_OV_PARENT_TITLE 81462
#define MP_OV_MOD_TITLE 81463
#define MP_OV_STRENGTH_TITLE 81464
#define MP_OV_BEARING_TITLE 81465
#define MP_OV_WIDTH_TITLE 81466
#define MP_OV_FILL_TITLE 81467
// Map drawIcon skips the text when its texture is empty.
#define MP_OV_BLANK "#(argb,8,8,3)color(0,0,0,0)"
#define MP_OV_CLOCK "^([01][0-9]|2[0-3]):[0-5][0-9]$"
#define MP_OV_DTG "^(0[1-9]|[12][0-9]|3[01])([01][0-9]|2[0-3])[0-5][0-9][A-Z](JAN|FEB|MAR|APR|MAY|JUN|JUL|AUG|SEP|OCT|NOV|DEC)[0-9]{2}$"
