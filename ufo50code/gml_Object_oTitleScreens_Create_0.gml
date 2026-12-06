game_set_speed(global.STANDARD_FPS, gamespeed_fps);
global.playIntro = false;
global.attractMode = false;
var resetFlag = global.resetGame;
global.resetGame = false;
global.textboxExists = false;
menuStyle = global.mGameMenuStyle[global.currGame];
introStyle = global.mGameIntroStyle[global.currGame];

switch (introStyle)
{
    case 0:
    case 1:
        if (global.roomPrev == rmLibrary || global.roomPrev == rmTitleScreens || resetFlag)
            playUFOSoft = true;
        else
            playUFOSoft = false;
        
        timeUntilIntro = false;
        break;
    
    case 2:
        if (global.roomPrev == rmLibrary || global.roomPrev == rmTitleScreens || resetFlag)
        {
            playUFOSoft = true;
            timeUntilIntro = 1;
        }
        else
        {
            playUFOSoft = false;
            timeUntilIntro = false;
        }
        
        break;
    
    case 3:
        if (global.roomPrev == rmLibrary || global.roomPrev == rmTitleScreens || resetFlag)
        {
            playUFOSoft = true;
            timeUntilIntro = 240;
        }
        else
        {
            playUFOSoft = false;
            timeUntilIntro = false;
        }
        
        break;
    
    case 4:
        playUFOSoft = true;
        timeUntilIntro = 1;
        break;
}

logoStyle = global.mGameLogoStyle[global.currGame];
scrOpenCurrFile();
saveFileExists = scrReadSaveStatus();
newGameStarted = scrReadNewGameStatus();
newGame2PStarted = scrReadNewGame2PStatus();
scrCloseCurrFile();
timeUntilAttract = global.mGameAttractModeTimer[global.currGame];

if (global.cheatID > 0)
{
    if (global.cheatedBypassTitle)
        menuStyle = -1;
    
    global.numPlayers = global.cheatedNumPlayers;
}

STATE_BLACKSCREEN = 0;
STATE_INTRO = 1;
STATE_TITLE = 2;
STATE_START_GAME = 3;
STATE_HIGHSCORE = 4;
state = STATE_BLACKSCREEN;
substate = 0;
stateCounter = 0;
statePrev = -1;
subPrev = -1;

dataIsLoaded = function()
{
    if (global.currGameID != 40 && !audio_group_is_loaded(global.AUDIOGROUP_BGM[global.currGameID]))
        return false;
    
    if (texturegroup_get_status(global.TEXTUREGROUP[global.currGameID]) != 3)
        return false;
    
    return true;
};

pointerSprite = sMenuHand;

if (global.currGameID == 49 || global.currGameID == 27 || global.currGameID == 29 || global.currGameID == 2 || global.currGameID == 26 || global.currGameID == 50 || global.currGameID == 11 || global.currGameID == 22)
    pointerSprite = sMenuHandProto;
else if (global.currGameID == 33 || global.currGameID == 35)
    pointerSprite = sMenuHandSword;
else if (global.currGameID == 12)
    pointerSprite = sMenuHandPistol;
else if (global.currGameID == 39)
    pointerSprite = sMenuHandKnife;
else if (global.currGameID == 25)
    pointerSprite = sMenuHandAnt;

soundNavi = sfx_title01a;
soundSelect = sfx_title01b;
soundToggle = sfx_title01c;
soundDeselect = sfx_deselect02;

if (introStyle == 1)
{
    soundNavi = sfx_title00;
}
else if (global.currGameID == 12 || global.currGameID == 19 || global.currGameID == 39)
{
    soundNavi = sfx_title02a;
    soundSelect = sfx_title02b;
}
else if (global.currGameID == 31 || global.currGameID == 37 || global.currGameID == 41 || global.currGameID == 44)
{
    soundNavi = sfx_title03a;
    soundSelect = sfx_title03b;
}

scrInputClear();
