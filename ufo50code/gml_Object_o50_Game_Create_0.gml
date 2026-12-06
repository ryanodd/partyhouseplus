STATE_INTRO = 0;
STATE_LEVEL_GEN = 1;
STATE_START_TURN = 2;
STATE_GOD_SELECT = 3;
STATE_ACTIONS = 4;
STATE_MIRACLE = 5;
STATE_END_TURN = 6;
STATE_AI_TURN = 7;
STATE_COMBAT = 8;
STATE_END_COMBAT = 9;
STATE_END_BATTLE = 10;
STATE_SCENARIO_SELECT = 11;
STATE_ENDING = 12;
STATE_CUSTOM = 13;
STATE_FOG_WARNING = 14;
NUM_SCENARIOS = 8;
NUM_MOUNTAINS = 4;
NUM_NEUTRAL_CASTLES = 4;
NUM_CONTROL_POINTS = 0;
CASTLES_TO_WIN = 4;
STARTING_SEEDS = 10;
STARTING_WORKERS = 3;
STARTING_FOSSILS = 3;
STARTING_SOLDIERS = 2;
SECOND_PLAYER_EXTRA_SEEDS = 15;
SECOND_PLAYER_EXTRA_SOLDIERS = 0;
TELEPORT_RANGE = 2;
BUILDINGS_PER_LOCATION = 3;
TURNS_TO_HOLD_CASTLES = 2;
POWER_PER_UPGRADE = 2;
SCRAMBLED_ACTIONS = false;
REVEAL_BUILDINGS = false;
UNSURPRISE_CHANCE = 240;
GRID_LEFT = 96;
GRID_TOP = 8;
GRID_WIDTH = 56;
GRID_HEIGHT = 48;
GRID_X_NUM = 5;
GRID_Y_NUM = 4;
ACTION_TOP = 72;
ACTION_HEIGHT = 40;
HUD_LEFT = 0;
HUD_WIDTH = 88;
HUD_TEXT_LEFT = 8;
HUD_TEXT_CENTER = 48;
TRANS_TOP = -8;
TRANS_LEFT = 128;
SOLDIERS = 0;
ARCHERS = 1;
KNIGHTS = 2;
PRIESTS = 3;
BOMBERS = 4;
NUM_UNITS = 5;
UNIT_ICONS[SOLDIERS] = "x";
UNIT_ICONS[ARCHERS] = "w";
UNIT_ICONS[KNIGHTS] = "\"";
UNIT_ICONS[PRIESTS] = ";";
UNIT_ICONS[BOMBERS] = "j";
UNIT_ICONS_FROZEN[SOLDIERS] = "d";
UNIT_ICONS_FROZEN[ARCHERS] = "e";
UNIT_ICONS_FROZEN[KNIGHTS] = "f";
UNIT_ICONS_FROZEN[PRIESTS] = "g";
UNIT_ICONS_FROZEN[BOMBERS] = "k";
UNIT_OBJECTS[SOLDIERS] = o50_UnitSoldier;
UNIT_OBJECTS[ARCHERS] = o50_UnitArcher;
UNIT_OBJECTS[KNIGHTS] = o50_UnitKnight;
UNIT_OBJECTS[PRIESTS] = o50_UnitPriest;
UNIT_OBJECTS[BOMBERS] = o50_UnitBomber;
UNIT_NAMES[SOLDIERS] = scrStringExt("unit_names_1", "*", 16, 0);
UNIT_NAMES[ARCHERS] = scrStringExt("unit_names_2", "*", 16, 0);
UNIT_NAMES[KNIGHTS] = scrStringExt("unit_names_3", "*", 16, 0);
UNIT_NAMES[PRIESTS] = scrStringExt("unit_names_4", "*", 16, 0);
UNIT_NAMES[BOMBERS] = scrStringExt("unit_names_5", "*", 16, 0);
UNIT_MAX[SOLDIERS] = 999;
UNIT_MAX[KNIGHTS] = 999;
UNIT_MAX[ARCHERS] = 999;
UNIT_MAX[PRIESTS] = 999;
UNIT_MAX[BOMBERS] = 999;
UNIT_VALUE[SOLDIERS] = 4;
UNIT_VALUE[KNIGHTS] = 8;
UNIT_VALUE[ARCHERS] = 6;
UNIT_VALUE[PRIESTS] = 8;
UNIT_VALUE[BOMBERS] = 10;
UNIT_MAX_ALL = 80;
SEEDS = 0;
FOSSILS = 1;
WORKERS = 2;
NUM_RESOURCES = 3;
RES_ICONS[SEEDS] = "$";
RES_ICONS[FOSSILS] = "%";
RES_ICONS[WORKERS] = "a";
RES_NAMES[SEEDS] = scrStringExt("res_names_1", "*", 8, 0);
RES_NAMES[FOSSILS] = scrStringExt("res_names_2", "*", 8, 0);
RES_NAMES[WORKERS] = scrStringExt("res_names_3", "*", 8, 0);
RES_MAX[SEEDS] = 99;
RES_MAX[FOSSILS] = 9;
RES_MAX[WORKERS] = 9;
RES_MAP[SEEDS] = 12;
RES_MAP[WORKERS] = 3;
RES_MAP[FOSSILS] = 4;
RES_VALUE[SEEDS] = 1;
RES_VALUE[WORKERS] = 4;
RES_VALUE[FOSSILS] = 3;
TREE = 0;
HOUSE = 1;
BATH = 2;
NEST = 3;
NUM_BUILDINGS = 4;
MAX_BUILDINGS_PER_LOCATION = 3;
BLD_ICONS[TREE] = "i";
BLD_ICONS[HOUSE] = "&";
BLD_ICONS[NEST] = "v";
BLD_ICONS[BATH] = "l";
BLD_NAMES[TREE] = scrStringExt("bld_names_1", "*", 16, 0);
BLD_NAMES[HOUSE] = scrStringExt("bld_names_2", "*", 16, 0);
BLD_NAMES[NEST] = scrStringExt("bld_names_3", "*", 16, 0);
BLD_NAMES[BATH] = scrStringExt("bld_names_4", "*", 16, 0);
BLD_OBJECTS[TREE] = o50_BuildingSeedFarm;
BLD_OBJECTS[HOUSE] = o50_BuildingHouse;
BLD_OBJECTS[NEST] = o50_BuildingNest;
BLD_OBJECTS[BATH] = o50_BuildingBath;
BLD_VALUE[TREE] = 8;
BLD_VALUE[HOUSE] = 12;
BLD_VALUE[NEST] = 12;
BLD_VALUE[BATH] = 4;
OFFERING = 0;
REVEAL = 1;
EARTH_MOVE = 2;
TELEPORT = 3;
LIGHTNING = 4;
FREEZE = 5;
HAUNT = 6;
CONJURE = 7;
NUM_MIRACLES = 6;
MIR_ICONS[OFFERING] = "[";
MIR_ICONS[REVEAL] = "]";
MIR_ICONS[EARTH_MOVE] = "^";
MIR_ICONS[TELEPORT] = "_";
MIR_ICONS[LIGHTNING] = "q";
MIR_ICONS[FREEZE] = "u";
MIR_ICONS[HAUNT] = "m";
MIR_ICONS[CONJURE] = "n";
MIR_FX_ICONS[FREEZE] = "h";
MIR_NAMES[OFFERING] = scrStringExt("mir_names_1", "*", 16, 0);
MIR_NAMES[REVEAL] = scrStringExt("mir_names_2", "*", 16, 0);
MIR_NAMES[EARTH_MOVE] = scrStringExt("mir_names_3", "*", 16, 0);
MIR_NAMES[TELEPORT] = scrStringExt("mir_names_4", "*", 16, 0);
MIR_NAMES[LIGHTNING] = scrStringExt("mir_names_5", "*", 16, 0);
MIR_NAMES[FREEZE] = scrStringExt("mir_names_6", "*", 16, 0);
MIR_NAMES[HAUNT] = scrStringExt("mir_names_7", "*", 16, 0);
MIR_NAMES[CONJURE] = scrStringExt("mir_names_8", "*", 16, 0);
MIR_DESC[OFFERING] = scrStringExt("mir_desc_1", "*", 48, 0);
MIR_DESC[REVEAL] = scrStringExt("mir_desc_2", "*", 48, 0);
MIR_DESC[EARTH_MOVE] = scrStringExt("mir_desc_3", "*", 48, 0);
MIR_DESC[TELEPORT] = scrStringExt("mir_desc_4", TELEPORT_RANGE, 48, 0);
MIR_DESC[LIGHTNING] = scrStringExt("mir_desc_5", "*", 48, 0);
MIR_DESC[FREEZE] = scrStringExt("mir_desc_6", "*", 48, 0);
MIR_DESC[HAUNT] = scrStringExt("mir_desc_7", "*", 48, 0);
MIR_DESC[CONJURE] = scrStringExt("mir_desc_8", "*", 48, 0);
CASTLE = 0;
CASTLE_NEUTRAL = 0;
CASTLE_P1 = 1;
CASTLE_P2 = 2;
MOUNTAIN = 3;
FOREST = 4;
CHASM = 5;
ROCKS = 6;
GRASS = 7;
BONES = 8;
RANDOM_TERRAIN_START = 4;
RANDOM_TERRAIN_STOP = 8;
MOUNTAIN_CTRL = -3;
FOREST_CTRL = -4;
CHASM_CTRL = -5;
ROCKS_CTRL = -6;
GRASS_CTRL = -7;
BONES_CTRL = -8;
TER_ICONS[0] = "c";
TER_ICONS[1] = "r";
LEADERSHIP = 0;
WAR = 1;
PLENTY = 2;
EXPLORATION = 3;
MYSTICISM = 4;
NUM_GODS = 5;
GOD_COOLDOWN = 3;
GOD_MAX_POWER = 6 * POWER_PER_UPGRADE;
GOD_NAMES[LEADERSHIP] = scrStringExt("god_names_1", "*", 9, 0);
GOD_NAMES[WAR] = scrStringExt("god_names_2", "*", 9, 0);
GOD_NAMES[PLENTY] = scrStringExt("god_names_3", "*", 9, 0);
GOD_NAMES[EXPLORATION] = scrStringExt("god_names_4", "*", 9, 0);
GOD_NAMES[MYSTICISM] = scrStringExt("god_names_5", "*", 9, 0);
GOD_PORTRAITS[LEADERSHIP] = 0;
GOD_PORTRAITS[WAR] = 1;
GOD_PORTRAITS[PLENTY] = 2;
GOD_PORTRAITS[EXPLORATION] = 3;
GOD_PORTRAITS[MYSTICISM] = 4;
var k = 0;

for (var i = 0; i < NUM_GODS; i++)
{
    for (var j = 0; j < 3; j++)
    {
        GOD_ACTIONS[i][j] = k;
        k++;
    }
}

NONE = 0;
PRODUCE = 1;
RECRUIT = 2;
MIRACLE = 3;
MOVE = 4;
BUILD = 5;
TRADE = 6;
MUSTER = 7;
NUM_ACTIONS_PER_GOD = 3;
ACT_NAMES[NONE] = "";
ACT_NAMES[PRODUCE] = scrStringExt("act_names_1", "*", 7, 0);
ACT_NAMES[RECRUIT] = scrStringExt("act_names_2", "*", 7, 0);
ACT_NAMES[MIRACLE] = scrStringExt("act_names_3", "*", 7, 0);
ACT_NAMES[MOVE] = scrStringExt("act_names_4", "*", 7, 0);
ACT_NAMES[BUILD] = scrStringExt("act_names_5", "*", 7, 0);
ACT_NAMES[TRADE] = scrStringExt("act_names_6", "*", 7, 0);
ACT_NAMES[MUSTER] = scrStringExt("act_names_7", "*", 7, 0);
MOVE_DIAGONAL = 0;
MOVE_MOUNTAIN = 1;
MOVE_ATTACK = 2;
RIGHT = 0;
UP = 1;
LEFT = 2;
DOWN = 3;
ATTACKER = 1;
DEFENDER = 2;
COMBAT_LEFT = 4;
COMBAT_TOP = 4;
COMBAT_BOTTOM = 192;
COMBAT_RIGHT = 380;
COMBAT_RES = 8;
COMBAT_GRID_X = (COMBAT_RIGHT - COMBAT_LEFT) / COMBAT_RES;
COMBAT_GRID_Y = (COMBAT_BOTTOM - COMBAT_TOP) / COMBAT_RES;
ORDER_NONE = 0;
ORDER_ATTACK = 1;
ORDER_HOLD = 2;
ORDER_RAZE = 3;
ORDER_FLEE = 4;
ICON_CHECK = "o";
ICON_CLOCK = "s";
ICON_CLOCK_2 = "t";
SEVENTH_FLAG_DEFAULT_2P = 36;
SEVENTH_FLAG_NOTIFY = 12;
SEVENTH_FLAG_CUSTOM[0] = -1;
SEVENTH_FLAG_CUSTOM[1] = 6;
SEVENTH_FLAG_CUSTOM[2] = 12;
SEVENTH_FLAG_CUSTOM[3] = 18;
SEVENTH_FLAG_CUSTOM[4] = 24;
SEVENTH_FLAG_CUSTOM[5] = 30;
SEVENTH_FLAG_CUSTOM[6] = 36;
SEVENTH_FLAG_CUSTOM[7] = 42;
SEVENTH_FLAG_CUSTOM[8] = 48;
SEVENTH_FLAG_CUSTOM[9] = 54;
SEVENTH_FLAG_CUSTOM[10] = 60;
timer = 0;
flicker20 = false;
flicker8 = false;
hudShiftX = 0;
scenarioY = 0;
newBuildType = -1;
newBuildX = 0;
newBuildY = 0;
newBuildTimer = 0;
combatFlash = false;
combatWinner = ATTACKER;
numPlayers = global.numPlayers;
player = 1;
controller = 1;

if (numPlayers == 1)
    fogOfWar = true;
else if (numPlayers == 2)
    fogOfWar = false;
else if (numPlayers == 0)
    fogOfWar = true;

hotseat = false;
aiVersus = false;

if (numPlayers == 1)
    firstPlayer = 1;
else if (numPlayers == 2)
    firstPlayer = 0;
else if (numPlayers == 0)
    firstPlayer = 0;

if (numPlayers == 0)
    custom = true;
else
    custom = false;

matchType = 0;
aiDifficulty = 0;
secondPlayerBonus = 15;
ancestors = 0;
mapBalance = 2;
god = 0;
action = -4;
program = -4;
actionIndex = -1;
actionHighlight = -2;
upgradeIndex = 0;
subY = 0;
subChoice = false;
nextActionPrompt = false;
transfer = false;
mirX = 0;
mirChoice = false;
selX = 0;
selY = 0;
fromX = 0;
fromY = 0;
selectMode = 0;

for (var i = 0; i < GRID_X_NUM; i++)
{
    for (var j = 0; j < GRID_Y_NUM; j++)
        selectable[i][j] = false;
}

numSelectable = 0;

for (var p = 1; p <= 2; p++)
{
    for (var i = 0; i < NUM_RESOURCES; i++)
    {
        resources[p][i] = 0;
        resourceDelta[p][i] = 0;
    }
}

mapGrid = mp_grid_create(COMBAT_LEFT, COMBAT_TOP, COMBAT_GRID_X, COMBAT_GRID_Y, COMBAT_RES, COMBAT_RES);
pathGrid = mp_grid_create(COMBAT_LEFT, COMBAT_TOP, COMBAT_GRID_X, COMBAT_GRID_Y, COMBAT_RES, COMBAT_RES);
flightGrid = mp_grid_create(COMBAT_LEFT, COMBAT_TOP, COMBAT_GRID_X, COMBAT_GRID_Y, COMBAT_RES, COMBAT_RES);
seventhFlagTimer = -1;
seventhFlagIndex = 0;
scrSetFont(global.fontAvianos);
scrRandomize(0);
scrMessageSet("");
instance_deactivate_object(o50__Spawn);
instance_deactivate_object(o50__ObstacleHigh);
instance_deactivate_object(o50__ObstacleMid);
instance_deactivate_object(o50__ObstacleNoPlat);
instance_deactivate_object(o50__SideHigh);
instance_deactivate_object(o50__SideMid);
instance_deactivate_object(o50__SideShortHigh);
instance_deactivate_object(o50__HighPlatWide);
instance_deactivate_object(o50__MidPlatWide);
instance_deactivate_object(o50__MidPlatNarrow);
scrInputClear();
scrInputClearBoth();
scrLoadGame();

if (global.attractMode)
{
    state = STATE_COMBAT;
}
else if (numPlayers == 1)
{
    if (!newGameStarted)
        state = STATE_INTRO;
    else
        state = STATE_SCENARIO_SELECT;
}
else if (numPlayers == 2)
{
    state = STATE_LEVEL_GEN;
}
else if (numPlayers == 0)
{
    state = STATE_CUSTOM;
}

if (global.cheatID == 1)
{
    for (var i = 0; i < NUM_SCENARIOS; i++)
        scenarioWins[i] = true;
    
    highestScenario = 8;
    state = STATE_SCENARIO_SELECT;
}

futureState = state;
prevState = state;
subState = 0;
stateTimer = 0;
potMoves = ds_list_create();
potBuys = ds_list_create();
global.g50_AllUnits = ds_list_create();
global.g50_UnitsTeam1 = ds_list_create();
global.g50_UnitsTeam2 = ds_list_create();

if (!newGameStarted)
    scrResetSpeedRun();

soundGodNavi = sfx_navi06;
soundGodSelect = sfx_polyHoly00;
soundGodUnlockUpgrade = sfx_unlock01;
soundNavi = sfx_navi07;
soundActionFizzled = sfx_nope02;
soundNextAction = sfx_select11;
soundUndo = sfx_deselect01;
soundMapNaviA = sfx_navi05;
soundMapNaviB = sfx_crack01a;
soundMapSelect = sfx_switch00;
soundMiracleNavi = sfx_navi03;
soundMiracle = sfx_magic03;
soundResourceAdd = sfx_collect02;
soundRecruitUnit = sfx_select10;
soundBuild = sfx_build00;
soundUnitTransfer = sfx_crack00;
soundMissionStart = sfx_time00;
soundBattleTransition = sfx_transition01;
soundPlayerTransition = sfx_transition03;
soundMoveUnits = sfx_move01;
soundFlagGained = sfx_powerup02;
soundBattleNavi = sfx_navi01;
soundBattleSelect = sfx_switch00;
soundArcherAttack = sfx_shot09;
soundSoldierAttack = sfx_slash04;
soundPriestAttack = sfx_magic04;
soundBombExplode = sfx_explosion02;
soundArrowHitShield = sfx_glass00;
soundUnitRetreat = sfx_shot02;
soundBattleOver = sfx_time00;
