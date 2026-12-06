scrInputClear();
scrRandomize(39);
EVENT_DEBUG = 0;
EVENT_AUDIO_SETUP = 1;
EVENT_TEXT_SETUP = 2;
EVENT_CARD_EXCHANGE = 3;
var n = 0;
STATE_GAMEPLAY = n++;
STATE_STAGE_START = n++;
STATE_STAGE_END = n++;
STATE_GAME_OVER = n++;
STATE_MAP_SCREEN = n++;
STATE_MINIGAME_MENU = n++;
STATE_GAME_CLEAR = n++;
STATE_INTRO = n++;
STATE_ENDING = n++;
STATE_BUFFER = n++;
event_user(EVENT_AUDIO_SETUP);
event_user(EVENT_TEXT_SETUP);

if (global.g31_level == 0)
    scrLoadGame();

startInMinigame = false;
initState = false;
subState = 0;
stateBuffered = -4;
instance_create(x, y, o31_Shadows);

if (global.g31_intro)
    state = STATE_INTRO;
else
    state = STATE_MAP_SCREEN;

global.g31_intro = false;
step = 0;
t = 0;
tBlink = 0;
tLevelEnd = 0;
blackScreen = false;
blackBars = 0;

if (global.g31_level == 0)
    cameraMode = UnknownEnum.Value_1;
else if (global.g31_level == 1)
    cameraMode = UnknownEnum.Value_0;
else if (global.g31_level == 2)
    cameraMode = UnknownEnum.Value_3;
else if (global.g31_level == 3)
    cameraMode = UnknownEnum.Value_1;
else if (global.g31_level == 4)
    cameraMode = UnknownEnum.Value_0;

cameraModePrevious = cameraMode;
vBorder = 160;
xCam = scrQuantize(x, 384, 1);
yCam = scrQuantize(y, 224, 1);
set_view(xCam, yCam);
yCMin = 0;
yCMax = room_height - 224;
xCMin = 0;
xCMax = room_width - 384;
cameraFreeze[0] = false;
cameraFreeze[1] = false;
screenshake = false;
yCamBump = 0;
cutsImg = 0;
endType = 0;
endImg[0] = s31_EndA;
endImg[1] = s31_EndB;
pic[0] = 0;
pic[1] = 0;
tPic[0] = 0;
tPic[1] = 0;
tMap = -60;
tMapWalk = 0;
mapWalk = 1;

if (global.g31_map == 0)
{
    mapOffset = 0;
}
else if (global.g31_map == 1)
{
    mapOffset = -2;
}
else if (global.g31_map == 2)
{
    global.g31_map = 1;
    state = STATE_MINIGAME_MENU;
}

textCount = 0;
textLine = 0;
mgSelect = 0;
tPointer = 0;

for (var i = 0; i < 2; i++)
{
    if (global.g31_powerup[i][UnknownEnum.Value_2] == 2)
        playerLifeMax[i] = 4;
    else
        playerLifeMax[i] = 3;
    
    playerLife[i] = playerLifeMax[i];
    
    for (var j = 0; j < 3; j++)
        cardSlot[i][j] = UnknownEnum.Value_5;
    
    cardCount[i] = 0;
    cardTime[i] = 0;
    cardPower[i] = UnknownEnum.Value_5;
    cardLv[i] = -1;
}

tTicket = 0;
level[0] = rm31_Elfazar_lv1;
level[1] = rm31_Elfazar_lv2;
level[2] = rm31_Elfazar_lv3;
level[3] = rm31_Elfazar_lv4;
level[4] = rm31_Elfazar_lv5;
depth = -1000;
metaTrigger = 0;
scr31_AttractMode();

update_depth = function(arg0)
{
    with (o31__Destructible)
        depth = -(y - arg0) + 50;
};

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_5 = 5
}
