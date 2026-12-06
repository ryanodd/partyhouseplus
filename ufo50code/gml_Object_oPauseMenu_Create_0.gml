if (!global.paused)
{
    instance_destroy();
    exit;
}

if (instance_number(oPauseMenu) > 1)
{
    instance_destroy();
    exit;
}

STATE_ROOT_LIBRARY = 0;
STATE_ROOT_GAME = 1;
STATE_KEYCONFIG = 2;
STATE_JOYCONFIG = 3;
STATE_VIDEO = 4;
STATE_AUDIO = 5;
STATE_NAME = 6;
STATE_UNPAUSE = 7;
STATE_TERMINAL = 8;
STATE_PROFILESET = 9;
STATE_MILESTONES = 10;
STATE_LANGUAGE = 11;
STATE_OPTIONS = 12;
STATE_GAMEINFO = 13;
STATE_BUTTON_LAYOUT = 14;
scrInitStateMachine();

if (scrInGame())
    state = STATE_ROOT_GAME;
else
    state = STATE_ROOT_LIBRARY;

scrTermOutputGen();
stenAnswer = "";

if (global.randSortLocked && global.randSortOrder[0] != -1)
{
    stenGameIDs = array_create(0);
    
    for (var i = 0; i < global.NUM_LIBRARY_GAMES; i++)
    {
        switch (global.randSortOrder[i])
        {
            case 3:
                stenGameIDs[0] = i + 1;
                break;
            
            case 12:
                stenGameIDs[1] = i + 1;
                break;
            
            case 25:
                stenGameIDs[2] = i + 1;
                break;
            
            case 30:
                stenGameIDs[3] = i + 1;
                break;
            
            case 36:
                stenGameIDs[4] = i + 1;
                break;
            
            case 40:
                stenGameIDs[5] = i + 1;
                break;
            
            case 48:
                stenGameIDs[6] = i + 1;
                break;
            
            case 49:
                stenGameIDs[7] = i + 1;
                break;
        }
    }
    
    for (var i = 0; i < 8; i++)
    {
        var _id = stenGameIDs[i];
        var _intName = scrString("game_internal_name_" + string(global.mGameID[_id]));
        stenAnswer += string_copy(_intName, 1, 1);
    }
    
    repeat (3)
    {
        var _letter = irandom_range(0, 4);
        
        switch (_letter)
        {
            case 0:
                stenAnswer = "S" + stenAnswer;
                break;
            
            case 1:
                stenAnswer = "T" + stenAnswer;
                break;
            
            case 2:
                stenAnswer = "E" + stenAnswer;
                break;
            
            case 3:
                stenAnswer = "A" + stenAnswer;
                break;
            
            case 4:
                stenAnswer = "V" + stenAnswer;
                break;
        }
        
        _letter = irandom_range(0, 4);
        
        switch (_letter)
        {
            case 0:
                stenAnswer += "U";
                break;
            
            case 1:
                stenAnswer += "C";
                break;
            
            case 2:
                stenAnswer += "G";
                break;
            
            case 3:
                stenAnswer += "R";
                break;
            
            case 4:
                stenAnswer += "P";
                break;
        }
    }
}

MENU_WIDTH = 240;
MENU_HEIGHT = 160;
MENU_SMALL_SPACER = 4;
MENU_MEDIUM_SPACER = 12;
MENU_BIG_SPACER = 20;
scrMenuInit();

if (global.cherryWins >= 50)
    numMoods = global.NUM_BGS;
else if (global.goldWins >= 50)
    numMoods = global.NUM_BGS - 1;
else
    numMoods = global.NUM_BGS - 2;

for (var i = 0; i < numMoods; i++)
    moodOptions[i] = global.BG_DISPLAY_NAME[i];

if (global.libraryBG >= numMoods)
    global.libraryBG = 0;

currentSound = -1;
currentSoundSet = 0;
pauseSoundTrig = false;
soundNavi[0] = sfx__libPauseMenu00a;
soundSubEnter[0] = sfx__libPauseMenu00b;
soundSubExit[0] = sfx__libPauseMenu00c;
soundToggle[0] = sfx__libPauseMenu00d;
soundValue[0] = sfx__libPauseMenu00e;
soundPrime[0] = sfx__libPauseMenu00f;
soundSet[0] = sfx__libPauseMenu00g;
soundPause[0] = sfx__libPauseMenu00h;
soundWarn[0] = sfx__libArm00;
player = 0;
scrInputClear();
inputListenerTimer = 0;
padCount = scrGetJoyCount();
depth = -1000;
