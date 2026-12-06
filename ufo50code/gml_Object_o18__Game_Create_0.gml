roomX = 0;
roomY = 6;
justCreated = true;
GAMESTATE_INTRO = -2;
GAMESTATE_GAME_MENU = -1;
GAMESTATE_NORMAL = 0;
GAMESTATE_GOTO_LEVEL = 10;
GAMESTATE_GOTO_CUSTOM_LEVEL = 11;
GAMESTATE_GOTO_OVERWORLD = 12;
GAMESTATE_GOTO_CUSTOM_LOBBY = 13;
GAMESTATE_WAITING_FOR_STAR = 100;
GAMESTATE_VICTORY = 101;
GAMESTATE_CUSTOM_LOBBY = 200;
GAMESTATE_CUSTOM_LEVEL_EDIT = 201;
GAMESTATE_CUSTOM_LEVEL_TEST = 202;
GAMESTATE_ENDING = 1000;
GAMESTATE_ARE_YOU_SURE_RESTART = 2000;
GAMESTATE_ARE_YOU_SURE_OVERWRITE_UNDO = 2001;
GAMESTATE_ARE_YOU_SURE_CLEAR_UNDO = 2002;
GAMESTATE_ARE_YOU_SURE_EXIT_LEVEL = 2003;
GAMESTATE_RESTART_LEVEL = 2004;
GAMESTATE_EXIT_LEVEL = 2005;
GAMESTATE_EXIT_CUSTOM_LEVEL = 2006;
state = -2;
substate = 0;
prevState = 0;
MODE_STORY = 0;
MODE_CUSTOM = 1;
mode = 0;
t = 0;
currLevel = 0;
currName = "NULL";
playerType = 0;
levelsCompleted = 0;

for (var i = 0; i < 50; i++)
    mapComplete[i] = 0;

menuSel = 0;
activate = false;
yesNo = -1;
yesNoWaiting = false;
scrInputClear();
skipFrame = false;
scrLoadGame();
set_view(2688, 1344);
mapX = 0;
mapY = 0;
areaX = 3168;
areaY = 0;
areaWidth = 672;
areaHeight = 672;
screenWidth = 384;
screenHeight = 216;
EDIT_EMPTY = 0;
EDIT_PLAYER = 25;
EDIT_BUSH = 10;
EDIT_FLOWERS = 11;
EDIT_FOUNTAIN = 12;
EDIT_BLOCK_R1 = 1;
EDIT_BLOCK_R2 = 2;
EDIT_BLOCK_R3 = 3;
EDIT_BLOCK_R4 = 4;
EDIT_BLOCK_5 = 5;
EDIT_BLOCK_BK1 = 6;
EDIT_BLOCK_BK2 = 7;
EDIT_BLOCK_BK3 = 8;
EDIT_BLOCK_BK4 = 9;
EDIT_BLOCK_BL1 = 13;
EDIT_BLOCK_BL2 = 14;
EDIT_BLOCK_BL3 = 15;
EDIT_BLOCK_BL4 = 16;
EDIT_ROCKS = 21;
EDIT_ONEWAY_U = 17;
EDIT_ONEWAY_D = 18;
EDIT_ONEWAY_L = 19;
EDIT_ONEWAY_R = 20;
EDIT_DOOR = 22;
EDIT_SWITCH = 23;
EDIT_FROG = 24;
EDIT_STAR = 26;
EDIT_STAR_BLOCK = 27;

for (var j = 0; j < 12; j++)
{
    for (var i = 0; i < 16; i++)
        mapOrig[i + (j * 16)] = EDIT_EMPTY;
}

saveLevelMap = false;
undoList = ds_list_create();
mapUpdate = false;
undoPointExists = false;
undoPointIndex = -1;
saveUndoMap = false;
drawUndoMsgCount = 0;

for (var j = 0; j < 12; j++)
{
    for (var i = 0; i < 16; i++)
        mapUndoTemp[i + (j * 16)] = EDIT_EMPTY;
}

EDIT_MODE_PLAY = 0;
EDIT_MODE_EDIT = 1;
editMode = EDIT_MODE_PLAY;
codeBlink = false;

for (var j = 0; j < 12; j++)
{
    for (var i = 0; i < 16; i++)
        mapEdit[i + (j * 16)] = EDIT_EMPTY;
}

playerSprite = 0;
frogSprite = 0;
currFrogTX = 0;
currFrogTY = 0;
currFrogTD = 0;
visibilityTrig = false;
debug = false;

if (inRecordOrPlayback())
{
    scr18_AttractMode();
}
else if (global.cheatID == 1)
{
    with (o18__Gate)
        instance_destroy();
    
    state = GAMESTATE_GOTO_OVERWORLD;
    scr18_Visibility(1);
}
else if (global.numPlayers == 0)
{
    with (oGame)
        fadeOut = true;
    
    state = GAMESTATE_GOTO_CUSTOM_LOBBY;
}
else if (!newGameStarted)
{
    playerType = 0;
    obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        image = s18_cutIntro;
        imageEnd = 5;
        imageLen[0] = 1;
        imageLen[1] = 1;
        imageLen[2] = 1;
        imageLen[3] = 1;
        imageLen[4] = 1;
        autoPlay = false;
        
        for (var i = 0; i < 5; i++)
        {
            var s = scrStringSplit("intro_" + string(i + 1), 42, 3);
            str1[i] = s[0];
            str2[i] = s[1];
            str3[i] = s[2];
        }
    }
    
    scrResetSpeedRun();
    state = -2;
}
else
{
    oGame.fadeOut = true;
    state = 12;
}

bgmTrig = false;
