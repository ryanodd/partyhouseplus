EVENT_BGM_CHANGE = 0;
EVENT_DEBUG = 1;
EVENT_AUDIO_SETUP = 2;
EVENT_CALCULATE_PROGRESS = 3;
EVENT_INIT_STAGE = 4;
depth = -100;
event_user(EVENT_AUDIO_SETUP);
var _BGM_NONE = -1;
lvName = array_create(101, "");
lvStartX = array_create(101, 0);
lvStartY = array_create(101, 0);
lvRoom = array_create(101, -1);
lvSize = array_create(101, 1);
lvScroll = array_create(101, 1);
lvHasCoffee = array_create(101, false);
lvBGM = array_create(101, -1);
lvName[100] = scrString("level_name_lobby");
lvStartX[100] = 944;
lvStartY[100] = 1280;
lvRoom[100] = rm16_Warptank;
lvSize[100] = 8;
lvScroll[100] = 1;
lvHasCoffee[100] = false;
lvBGM[100] = _BGM_NONE;
lvName[0] = scrString("level_name_crust_sector");
lvStartX[0] = 32;
lvStartY[0] = 784;
lvRoom[0] = rm16_WarptankH1;
lvSize[0] = 4;
lvScroll[0] = 1;
lvHasCoffee[0] = true;
lvBGM[0] = bgm16_red;
lvName[1] = scrString("level_name_yard_sector");
lvStartX[1] = 32;
lvStartY[1] = 1184;
lvRoom[1] = rm16_WarptankH1;
lvSize[1] = 5;
lvScroll[1] = 1;
lvHasCoffee[1] = true;
lvBGM[1] = bgm16_red;
lvName[2] = scrString("level_name_piston_sector");
lvStartX[2] = 32;
lvStartY[2] = 1296;
lvRoom[2] = rm16_WarptankH2;
lvSize[2] = 3;
lvScroll[2] = 1;
lvHasCoffee[2] = true;
lvBGM[2] = bgm16_red;
lvName[3] = scrString("level_name_jr_sector");
lvStartX[3] = 32;
lvStartY[3] = 1728;
lvRoom[3] = rm16_WarptankV;
lvSize[3] = 6;
lvScroll[3] = -1;
lvHasCoffee[3] = true;
lvBGM[3] = bgm16_red;
lvName[4] = scrString("level_name_bomb_sector");
lvStartX[4] = 80;
lvStartY[4] = 1616;
lvRoom[4] = rm16_WarptankH1;
lvSize[4] = 5;
lvScroll[4] = 1;
lvHasCoffee[4] = true;
lvBGM[4] = bgm16_red;
lvName[5] = scrString("level_name_meal_sector");
lvStartX[5] = 64;
lvStartY[5] = 1376;
lvRoom[5] = rm16_WarptankH2;
lvSize[5] = 3;
lvScroll[5] = 1;
lvHasCoffee[5] = true;
lvBGM[5] = bgm16_red;
lvName[6] = scrString("level_name_stare_sector");
lvStartX[6] = 32;
lvStartY[6] = 368;
lvRoom[6] = rm16_WarptankH1;
lvSize[6] = 6;
lvScroll[6] = 1;
lvHasCoffee[6] = true;
lvBGM[6] = bgm16_red;
lvName[7] = scrString("level_name_healing_sector");
lvStartX[7] = 3024;
lvStartY[7] = 1008;
lvRoom[7] = rm16_WarptankH1;
lvSize[7] = 5;
lvScroll[7] = -1;
lvHasCoffee[7] = true;
lvBGM[7] = bgm16_red;
lvName[8] = scrString("level_name_tower_sector");
lvStartX[8] = 416;
lvStartY[8] = 1728;
lvRoom[8] = rm16_WarptankV;
lvSize[8] = 8;
lvScroll[8] = -1;
lvHasCoffee[8] = true;
lvBGM[8] = bgm16_red;
lvName[9] = scrString("level_name_mazurka_sector");
lvStartX[9] = 32;
lvStartY[9] = 1424;
lvRoom[9] = rm16_WarptankH1;
lvSize[9] = 7;
lvScroll[9] = 1;
lvHasCoffee[9] = true;
lvBGM[9] = bgm16_red;
lvName[10] = scrString("level_name_nest_sector");
lvStartX[10] = 32;
lvStartY[10] = 128;
lvRoom[10] = rm16_WarptankH2;
lvSize[10] = 5;
lvScroll[10] = 1;
lvHasCoffee[10] = true;
lvBGM[10] = bgm16_red;
lvName[11] = scrString("level_name_orb_sector");
lvStartX[11] = 2768;
lvStartY[11] = 176;
lvRoom[11] = rm16_WarptankH1;
lvSize[11] = 1;
lvScroll[11] = 1;
lvHasCoffee[11] = false;
lvBGM[11] = _BGM_NONE;
lvName[12] = scrString("level_name_form_sector");
lvStartX[12] = 32;
lvStartY[12] = 64;
lvRoom[12] = rm16_WarptankH1;
lvSize[12] = 5;
lvScroll[12] = 1;
lvHasCoffee[12] = true;
lvBGM[12] = bgm16_red;
lvName[13] = scrString("level_name_sore_sector");
lvStartX[13] = 32;
lvStartY[13] = 816;
lvRoom[13] = rm16_WarptankH2;
lvSize[13] = 6;
lvScroll[13] = 1;
lvHasCoffee[13] = true;
lvBGM[13] = bgm16_red;
lvName[15] = scrString("level_name_deep_sector");
lvStartX[15] = 32;
lvStartY[15] = 608;
lvRoom[15] = rm16_WarptankH1;
lvSize[15] = 6;
lvScroll[15] = 1;
lvHasCoffee[15] = true;
lvBGM[15] = bgm16_sewer;
lvName[16] = scrString("level_name_nugget_sector");
lvStartX[16] = 1104;
lvStartY[16] = 1728;
lvRoom[16] = rm16_WarptankV;
lvSize[16] = 3;
lvScroll[16] = -1;
lvHasCoffee[16] = true;
lvBGM[16] = bgm16_sewer;
lvName[17] = scrString("level_name_garl_sector");
lvStartX[17] = 2608;
lvStartY[17] = 160;
lvRoom[17] = rm16_WarptankH1;
lvSize[17] = 1;
lvScroll[17] = 1;
lvHasCoffee[17] = false;
lvBGM[17] = _BGM_NONE;
lvName[18] = scrString("level_name_axon_sector");
lvStartX[18] = 1392;
lvStartY[18] = 384;
lvRoom[18] = rm16_WarptankH2;
lvSize[18] = 6;
lvScroll[18] = 1;
lvHasCoffee[18] = true;
lvBGM[18] = bgm16_palace;
lvName[19] = scrString("level_name_sacrum_sector");
lvStartX[19] = 32;
lvStartY[19] = 608;
lvRoom[19] = rm16_WarptankH2;
lvSize[19] = 7;
lvScroll[19] = 1;
lvHasCoffee[19] = true;
lvBGM[19] = bgm16_palace;
lvName[20] = scrString("level_name_dyad_sector");
lvStartX[20] = 2464;
lvStartY[20] = 1168;
lvRoom[20] = rm16_WarptankH1;
lvSize[20] = 5;
lvScroll[20] = -1;
lvHasCoffee[20] = true;
lvBGM[20] = bgm16_palace;
lvName[23] = scrString("level_name_port_sector");
lvStartX[23] = 32;
lvStartY[23] = 1056;
lvRoom[23] = rm16_WarptankH2;
lvSize[23] = 5;
lvScroll[23] = 1;
lvHasCoffee[23] = true;
lvBGM[23] = bgm16_sewer;
lvName[24] = scrString("level_name_shock_sector");
lvStartX[24] = 32;
lvStartY[24] = 1632;
lvRoom[24] = rm16_WarptankH2;
lvSize[24] = 4;
lvScroll[24] = 1;
lvHasCoffee[24] = true;
lvBGM[24] = bgm16_palace;
lvName[25] = scrString("level_name_soft_sector");
lvStartX[25] = 3024;
lvStartY[25] = 128;
lvRoom[25] = rm16_WarptankH2;
lvSize[25] = 4;
lvScroll[25] = -1;
lvHasCoffee[25] = true;
lvBGM[25] = bgm16_red;
lvName[26] = scrString("level_name_kraft_sector");
lvStartX[26] = 1984;
lvStartY[26] = 160;
lvRoom[26] = rm16_WarptankH1;
lvSize[26] = 1;
lvScroll[26] = 1;
lvHasCoffee[26] = false;
lvBGM[26] = _BGM_NONE;
lvName[27] = scrString("level_name_guide_sector");
lvStartX[27] = 1184;
lvStartY[27] = 1728;
lvRoom[27] = rm16_WarptankV;
lvSize[27] = 1;
lvScroll[27] = -1;
lvHasCoffee[27] = true;
lvBGM[27] = bgm16_red;
lvName[28] = scrString("level_name_riot_sector");
lvStartX[28] = 1872;
lvStartY[28] = 1728;
lvRoom[28] = rm16_WarptankV;
lvSize[28] = 4;
lvScroll[28] = -1;
lvHasCoffee[28] = true;
lvBGM[28] = bgm16_red;
lvName[30] = scrString("level_name_final_sector");
lvStartX[30] = 48;
lvStartY[30] = 1936;
lvRoom[30] = rm16_WarptankH2;
lvSize[30] = 9;
lvScroll[30] = 1;
lvHasCoffee[30] = false;
lvBGM[30] = bgm16_special;
strRetrySector = scrString("retry_sector");
strReturnToStation = scrString("return_to_station");
var _NA = -1;
xCoffeeSpawn = array_create(30);
yCoffeeSpawn = array_create(30);
xCoffeeSpawn[0] = 480;
yCoffeeSpawn[0] = 704;
xCoffeeSpawn[1] = 1248;
yCoffeeSpawn[1] = 1216;
xCoffeeSpawn[2] = 288;
yCoffeeSpawn[2] = 1248;
xCoffeeSpawn[3] = 288;
yCoffeeSpawn[3] = 576;
xCoffeeSpawn[4] = 976;
yCoffeeSpawn[4] = 1632;
xCoffeeSpawn[5] = 768;
yCoffeeSpawn[5] = 1408;
xCoffeeSpawn[6] = 736;
yCoffeeSpawn[6] = 336;
xCoffeeSpawn[7] = 1952;
yCoffeeSpawn[7] = 992;
xCoffeeSpawn[8] = 704;
yCoffeeSpawn[8] = 704;
xCoffeeSpawn[9] = 1088;
yCoffeeSpawn[9] = 1376;
xCoffeeSpawn[10] = 656;
yCoffeeSpawn[10] = 80;
xCoffeeSpawn[11] = _NA;
yCoffeeSpawn[11] = _NA;
xCoffeeSpawn[12] = 1408;
yCoffeeSpawn[12] = 128;
xCoffeeSpawn[13] = 2208;
yCoffeeSpawn[13] = 816;
xCoffeeSpawn[14] = _NA;
yCoffeeSpawn[14] = _NA;
xCoffeeSpawn[15] = 1344;
yCoffeeSpawn[15] = 592;
xCoffeeSpawn[16] = 976;
yCoffeeSpawn[16] = 1680;
xCoffeeSpawn[17] = _NA;
yCoffeeSpawn[17] = _NA;
xCoffeeSpawn[18] = 1712;
yCoffeeSpawn[18] = 320;
xCoffeeSpawn[19] = 832;
yCoffeeSpawn[19] = 544;
xCoffeeSpawn[20] = 1744;
yCoffeeSpawn[20] = 1184;
xCoffeeSpawn[21] = _NA;
yCoffeeSpawn[21] = _NA;
xCoffeeSpawn[22] = _NA;
yCoffeeSpawn[22] = _NA;
xCoffeeSpawn[23] = 496;
yCoffeeSpawn[23] = 960;
xCoffeeSpawn[25] = 3008;
yCoffeeSpawn[25] = 32;
xCoffeeSpawn[24] = 1280;
yCoffeeSpawn[24] = 1712;
xCoffeeSpawn[26] = _NA;
yCoffeeSpawn[26] = _NA;
xCoffeeSpawn[27] = 1376;
yCoffeeSpawn[27] = 112;
xCoffeeSpawn[28] = 1808;
yCoffeeSpawn[28] = 1072;
tRespawn = -1;
tStart = 30;
tChainBlock = -1;
lobbyTrans = false;
inLobby = false;
multiScroll = false;
blackScreen = false;
menuSel = 0;
screenClear = false;
lvTimer = 0;
hudMode = 0;
stageInitiated = false;
state = 0;
substate = 0;
step = 0;
t = 0;
finalCoffee = -4;
scrInputClear();
scrLoadGame();
displaySectorInfo = false;
sectorClearStatus = 0;
strTime = "";
strDestination = "";

if (room == rm16_Warptank)
{
    inLobby = true;
    multiScroll = true;
}

LEVEL_COUNT = 0;
COFFEE_COUNT = 0;
LEVEL_CLEAR_COUNT = 0;
COFFEE_CLEAR_COUNT = 0;
TOTAL_LEVEL_POINTS = 0;

for (var i = 0; i < 31; i++)
{
    if (lvRoom[i] == -1)
        continue;
    
    levelSelector[LEVEL_COUNT] = i;
    LEVEL_COUNT++;
    
    if (lvHasCoffee[i])
        COFFEE_COUNT++;
}

COFFEE_COUNT++;
TOTAL_LEVEL_POINTS = LEVEL_COUNT + COFFEE_COUNT;
TOTAL_LEVEL_POINTS += 20;
event_user(EVENT_CALCULATE_PROGRESS);

if (inLobby && (global.g16_bossClear == UnknownEnum.Value_0 || global.g16_bossClear == UnknownEnum.Value_1))
    instance_create(768, 1264, o16_MechoD);

if (global.cheatID == 1)
{
    global.g16_tankCurr = 5;
    
    if (global.g16_levelSelectState == 0)
    {
        global.g16_levelSelectState = 1;
        blackScreen = true;
        tStart = -1;
        state = 150;
        exit;
    }
}

if (!saveExists)
    scrResetSpeedRun();

endType = 0;
currPage = 0;
currString = 0;
currChar = 0;
str[0] = "";
str[1] = "";
tImg = 0;
imgFade = 0;
strEndingA[0][0] = scrString("ending_A_0_0");
strEndingA[1][0] = scrString("ending_A_1_0");
strEndingA[0][1] = scrString("ending_A_0_1");
strEndingA[1][1] = scrString("ending_A_1_1");
strEndingA[0][2] = scrString("ending_A_0_2");
strEndingA[1][2] = scrString("ending_A_1_2");
strEndingB[0][0] = scrString("ending_B_0_0");
strEndingB[1][0] = scrString("ending_B_1_0");
strEndingB[0][1] = scrString("ending_B_0_1");
strEndingB[1][1] = scrString("ending_B_1_1");
strEndingB[0][2] = scrString("ending_B_0_2");
strEndingB[1][2] = scrString("ending_B_1_2");

if (global.g16_cs != -1)
{
    if (global.g16_cs == 0)
    {
        xv = 768;
        yv = 1120;
    }
    else if (global.g16_cs == 1)
    {
        xv = 768;
        yv = 1120;
    }
    else if (global.g16_cs == 2)
    {
        xv = 384;
        yv = 448;
    }
    else if (global.g16_cs == 3)
    {
        xv = 1152;
        yv = 896;
    }
    else if (global.g16_cs == 4)
    {
        xv = 768;
        yv = 672;
    }
    else if (global.g16_cs == 5)
    {
        xv = 768;
        yv = 1120;
    }
    else if (global.g16_cs == 6)
    {
        xv = 768;
        yv = 1568;
    }
    
    set_view(xv, yv);
    tStart = -1;
    t = 0;
    state = 50;
    exit;
}

var xpl, ypl;

if (room == rm16_Warptank)
{
    xpl = global.g16_xHub;
    ypl = global.g16_yHub;
}
else if (global.g16_xCP != -1)
{
    xpl = global.g16_xCP;
    ypl = global.g16_yCP - 16;
}
else
{
    xpl = lvStartX[global.g16_lvCurr];
    ypl = lvStartY[global.g16_lvCurr];
}

player = instance_create(xpl, ypl, o16_TankMove);

with (player)
{
    dir = 90;
    dirPrev = 90;
    die = 0;
    tank = instance_create(x + 4, y + 4, o16_Tank);
    tank.dad = id;
    tank.die = 0;
    tank.mySprite = global.g16_tankCurr;
    scr16_TankUpdate();
}

if (global.g16_xCP == -1)
    tStart = 60;

if (room == rm16_Warptank)
    global.g16_camera_mode = global.g16_camera_mode_stored;
else if (lvSize[global.g16_lvCurr] == 1)
    global.g16_camera_mode = UnknownEnum.Value_0;
else if (room == rm16_WarptankV)
    global.g16_camera_mode = UnknownEnum.Value_2;
else
    global.g16_camera_mode = UnknownEnum.Value_1;

scrollDir = 1;
var _xviewSet = 0;
var _yviewSet = 0;

switch (global.g16_camera_mode)
{
    case UnknownEnum.Value_0:
        _xviewSet = clamp(scrQuantize(player.x, 384, 1), 0, room_width - 384);
        _yviewSet = clamp(scrQuantize(player.y, 224, 1), 0, room_height - 216);
        break;
    
    case UnknownEnum.Value_1:
        if (lvScroll[global.g16_lvCurr] == 1)
        {
            _xviewSet = clamp(player.x - 176, 0, (lvSize[global.g16_lvCurr] - 1) * 384);
        }
        else
        {
            scrollDir = -1;
            _xviewSet = clamp(player.x - 192, room_width - (lvSize[global.g16_lvCurr] * 384), room_width - 384);
        }
        
        _yviewSet = scrQuantize(player.y, 224, 1);
        break;
    
    case UnknownEnum.Value_2:
        _xviewSet = scrQuantize(player.x, 384, 1);
        
        if (lvScroll[global.g16_lvCurr] == 1)
        {
            _yviewSet = clamp(player.y - 96, 0, (lvSize[global.g16_lvCurr] - 1) * 224);
        }
        else
        {
            scrollDir = -1;
            _yviewSet = clamp(player.y - 112, room_height - (lvSize[global.g16_lvCurr] * 224), room_height - 224);
        }
        
        break;
}

if (inLobby)
{
    _xviewSet = global.g16_xCam;
    _yviewSet = global.g16_yCam;
}

xCamMin = global.g16_xCamMin;
xCamMax = global.g16_xCamMax;
yCamMin = global.g16_yCamMin;
yCamMax = global.g16_yCamMax;
xv = _xviewSet;
yv = _yviewSet;
set_view(_xviewSet, _yviewSet);
player.inLobby = inLobby;

if (global.g16_gameStart && inLobby)
{
    global.testLevel = 1;
    
    with (o16_IntroPad)
        y += 64;
    
    with (oPlayer)
    {
        y += 64;
        scr16_TankUpdate();
    }
    
    t = -60;
    tStart = -1;
    state = 80;
    scr16_AttractMode();
    global.g16_gameStart = false;
}

if (global.g16_lvCurr == 30)
{
    multiScroll = true;
    xCamMin = 0;
    xCamMax = 1536;
    yCamMin = 1792;
    yCamMax = 1792;
    
    if (global.g16_yCP == 1216)
    {
        xCamMin = 1536;
        xCamMax = 2688;
        yCamMin = 1120;
        yCamMax = 1120;
    }
    
    xv = clamp(xv, xCamMin, xCamMax);
    yv = clamp(yv, yCamMin, yCamMax);
    set_view(xv, yv);
}

if (inLobby)
{
    hudMode = 1;
    
    for (var i = 0; i < COFFEE_CLEAR_COUNT; i++)
    {
        var _x = 1728 + (16 * i);
        var bridgePart = instance_create(_x, 592, oBlockSq);
        bridgePart.sprite_index = s16_CoffeeBridge;
        bridgePart.depth = 90;
        bridgePart.visible = true;
    }
    
    if (global.g16_bossClear == UnknownEnum.Value_3)
    {
        hudMode = 2;
        var block = instance_create(1536, 1472, oBlockSq);
        block.sprite_index = s16_CaveinBlock;
        block.visible = true;
        block = instance_create(1552, 1472, oBlockSq);
        block.sprite_index = s16_CaveinBlock;
        block.visible = true;
        block = instance_create(1536, 1488, oBlockSq);
        block.sprite_index = s16_CaveinBlock;
        block.visible = true;
        block = instance_create(1552, 1488, oBlockSq);
        block.sprite_index = s16_CaveinBlock;
        block.visible = true;
        block = instance_create(1568, 1488, oBlockSq);
        block.sprite_index = s16_CaveinBlock;
        block.visible = true;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}
