scrInputClear();
depth = -200;
scr38_ItemConstants();
scr38_lvData();
EVENT_DEBUG = 0;
EVENT_LEVEL_GENERATION = 1;
EVENT_AUDIO_SETUP = 2;
EVENT_GENERATE_OVERWORLD_MAP = 5;
EVENT_GENERATE_OVERWORLD_INSTANCES = 6;
EVENT_INITIALIZE_OVERWORLD_INSTANCES = 9;
MODE_OVERWORLD = 0;
MODE_CAVE = 1;
CAVE_STAR = 0;
CAVE_SMALL = 1;
CAVE_NPC = 2;
CAVE_SHOP = 3;
CAVE_SAGE = 4;
CAVE_SHORTCUT = 5;
CAVE_EMPTY = 6;
CAVE_SWITCH = 7;
CAVE_MEGA_STORE = 8;
CAVE_ITEM_BUFFET = 9;
CAVE_BOSS = 10;
BIOME_BURROWS = 0;
BIOME_MOIRE_WOODS = 1;
BIOME_THE_RINK = 2;
BIOME_VAALPOLIS = 3;
BIOME_GUT = 4;
BIOME_TEMPLE_GROUNDS = 5;
BIOME_CREPELIA = 6;
TILE_VOID = 0;
TILE_VOID_FILL = 0.5;
TILE_SOLID = 1;
TILE_SOLID_HALF = 1.5;
TILE_SOLID_NON_DESTRUCTIBLE = 2;
TILE_SOLID_WITH_LADDER = 3;
TILE_SOLID_HALF_WITH_LADDER = 3.5;
TILE_OPEN_FREE = 10;
TILE_OPEN_ALIGN_S = 11;
TILE_OPEN_ALIGN_N = 12;
TILE_OPEN_ALIGN_W = 13;
TILE_OPEN_ALIGN_E = 14;
TILE_OPEN_ALIGN_NW = 15;
TILE_OPEN_ALIGN_NE = 16;
TILE_OPEN_ALIGN_SW = 17;
TILE_OPEN_ALIGN_SE = 18;
TILE_OPEN_VERT_WALL_END_S = 19;
TILE_CORRIDOR_HORI = 20;
TILE_CORRIDOR_VERT = 21;
TILE_CORRIDOR_CORNER_TOP = 22;
TILE_CORRIDOR_CORNER_BOTTOM = 23;
TILE_CORRIDOR_JUNCTION = 24;
TILE_CORRIDOR_DEAD_END = 25;
TILE_CORRIDOR_VERT_MOUTH_S = 29;
TILE_LADDER = 30;
TILE_STAGE_START = 50;
TILE_STAGE_START_UFO = 50.5;

isVoid = function(arg0)
{
    if (arg0 > TILE_VOID_FILL)
        return false;
    
    return true;
};

isCorridor = function(arg0)
{
    if (arg0 < TILE_CORRIDOR_HORI)
        return false;
    
    if (arg0 > TILE_CORRIDOR_DEAD_END)
        return false;
    
    return true;
};

isOpen = function(arg0)
{
    if (arg0 < TILE_OPEN_FREE)
        return false;
    
    return true;
};

t = 0;

if (global.g38_level == 100)
    state = 50;
else if (global.g38_level > 100)
    state = 10;
else
    state = 15;

scrRandomize(39);
mapDraw = false;
mapArrow = -1;
screenshake = 0;
tTrans = 24;
cb = 0;
tLifeBlink = 0;
tDeath = 0;
bossClear = false;
tEnd = -1;
tEndFreeze = 0;
xRespawn = 0;
yRespawn = 0;
loopCount = 0;
eBActivated = false;
scrLoadGame();
coinBuffer = 0;
fuelBuffer = 0;
tResourceBuffer = 0;
coinDisplay = global.g38_coin;
fuelDisplay = global.g38_fuel;
ghoulSpawn = -1;
ghoulSpawnDir = 180;
lvInit = false;
overworldWidth = 0;
overworldHeight = 0;
currCave = 0;
caveType = array_create(10, 0);
caveWidth = array_create(10, 384);
caveBGM = array_create(10, -1);
corridorCount = 0;
corridorCountH = 0;
wallTreatPos = 0;
xDoorShop = -1;
yDoorShop = -1;
xDoorFairy = -1;
yDoorFairy = -1;
mapSel = 0;
mapPDraw = 0;
xMap[0] = 80;
yMap[0] = 160;
xMap[1] = 128;
yMap[1] = 112;
xMap[2] = 160;
yMap[2] = 176;
xMap[3] = 160;
yMap[3] = 48;
xMap[4] = 208;
yMap[4] = 112;
xMap[5] = 224;
yMap[5] = 160;
xMap[6] = 272;
yMap[6] = 64;
aTil[0] = s38_atFanShade;
aTil[1] = sBlank;
aTil[2] = sBlank;
aTil[3] = sBlank;
aTil[4] = sBlank;
aTil[5] = sBlank;
aTil[6] = sBlank;
aTil[10] = s38_atFan;
aTil[11] = sBlank;
aTil[12] = sBlank;
aTil[13] = sBlank;
aTil[14] = sBlank;
aTil[15] = sBlank;
aTil[16] = sBlank;
mapImg[0] = scrChoose(0, 1, 2);
mapImg[1] = scrChoose(0, 1, 2);
mapImg[2] = scrChoose(0, 1, 2);
mapImg[3] = scrChoose(0, 1, 2);
mapImg[4] = 0;
mapImg[5] = 0;
tMapImg = 0;
tLvName = 270;
lvStringSiz = 0;
lvName[0] = scrString("lvName_00");
lvName[1] = scrString("lvName_01");
lvName[2] = scrString("lvName_02");
lvName[3] = scrString("lvName_03");
lvName[4] = scrString("lvName_04");
lvName[5] = scrString("lvName_05");
lvName[6] = scrString("lvName_06");
lvName[7] = scrString("lvName_07");
lvName[8] = scrString("lvName_08");
lvName[9] = scrString("lvName_09");
lvName[10] = scrString("lvName_10");
lvName[11] = scrString("lvName_11");
lvName[12] = scrString("lvName_12");
lvName[13] = scrString("lvName_13");
lvName[14] = scrString("lvName_14");
cutsType = 0;
yTextOff = 248;
csText[0][0] = scrString("intro_1");
csText[0][1] = global.CARRIAGE_RETURN;
csText[0][2] = global.CARRIAGE_RETURN;
csText[0][3] = scrString("intro_2");
csText[0][4] = global.CARRIAGE_RETURN;
csText[0][5] = global.CARRIAGE_RETURN;
csText[0][6] = scrString("intro_3");
csText[0][7] = scrString("intro_4");
csText[0][8] = global.CARRIAGE_RETURN;
csText[0][9] = scrString("intro_5");
csText[0][10] = scrString("intro_6");
csText[1][0] = scrString("end_1_1");
csText[1][1] = global.CARRIAGE_RETURN;
csText[1][2] = scrString("end_1_2");
csText[1][3] = global.CARRIAGE_RETURN;
csText[1][4] = scrString("end_1_3");
csText[2][0] = scrString("end_2_1");
csText[2][1] = global.CARRIAGE_RETURN;
csText[2][2] = scrString("end_2_2");
csText[2][3] = global.CARRIAGE_RETURN;
csText[2][4] = scrString("end_2_3");
csText[3][0] = scrString("end_3_1");
csText[3][1] = global.CARRIAGE_RETURN;
csText[3][2] = scrString("end_3_2");
csText[3][3] = global.CARRIAGE_RETURN;
csText[3][4] = scrString("end_3_3");
csText[3][5] = global.CARRIAGE_RETURN;
csText[3][6] = scrString("end_3_4");
cherry = false;

if (global.g38_level == 14)
{
    var _xPark, _yPark;
    
    if (global.g38_shortcut)
    {
        cherry = true;
        x = 1440;
        y = 1504;
        instance_create(192, -2944, o38_eeKlordHead);
        _xPark = 1192;
        _yPark = 1308;
        global.g38_shortcut = false;
    }
    else
    {
        instance_create(192, -2944, o38_eeQueen);
        _xPark = x + 24;
        _yPark = y + 12;
    }
    
    var parku = instance_create(_xPark, _yPark, o38_UfoParked);
    
    if (global.g38_item[ITEM_LEGENDARY_ARMOR])
        parku.sprite_index = sUFOArmor;
    
    caveType[0] = CAVE_SMALL;
    caveType[1] = CAVE_SMALL;
    caveType[2] = CAVE_BOSS;
    gameMode = MODE_OVERWORLD;
    starCount = 0;
    state = 0;
    p1 = instance_create(x + 8, y + 12, o38_Isa);
    p1.face = 1;
    xCamMax = room_width - 384;
    yCamMax = room_height - 216;
    xDoorFairy = 96;
    yDoorFairy = 1408;
    xDoorShop = 64;
    yDoorShop = 1408;
    overworldWidth = 98;
    overworldHeight = 98;
}

event_user(EVENT_AUDIO_SETUP);
global.g38_bg_back = layer_create(100);
global.g38_bg_mid = layer_create(95);
global.g38_bg_front = layer_create(90);

if (global.cheatID == 1)
{
    global.g38_livesMax = 16;
    global.g38_lives = global.g38_livesMax;
    global.g38_fuelMax = 1600;
    global.g38_fuel = global.g38_fuelMax;
    scr38_ItemGet(ITEM_MIRROR_SLASH);
    scr38_ItemGet(ITEM_HOMING_MISSILES);
    scr38_ItemGet(ITEM_LASER_SHOT);
    scr38_ItemGet(ITEM_WING_BOOTS);
    scr38_ItemGet(ITEM_ASSIST_SHOT);
    scr38_ItemGet(ITEM_CRAWL_BOMBS);
    scr38_ItemGet(ITEM_FRIENDSHIP_BRACELET);
    scr38_ItemGet(ITEM_LEGENDARY_ARMOR);
}

scr38_AttractMode();
