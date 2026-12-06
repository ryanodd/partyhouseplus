depth = -1;
game_set_speed(global.STANDARD_FPS, gamespeed_fps);
sortMap = ds_map_create();
sortCategory = ds_list_create();

if (room != rmLibrary)
{
    show_message("Extra oLibrary object!");
    instance_destroy();
    exit;
}

if (instance_number(oLibrary) > 1)
{
    show_message("Extra oLibrary object!");
    instance_destroy();
    exit;
}

global.currGame = 0;
global.currGameID = 0;
STATE_CRACKTRO = 0;
STATE_LASER_X = 1;
STATE_INTRO = 2;
STATE_LOGO = 3;
STATE_PROFILE = 4;
STATE_GAMES = 5;
STATE_PRE_GAMES_BUFFER = 6;
STATE_DEBUG = 7;
STATE_CORRUPT_FILE = 8;
debugSelX = 0;
debugSelY = 0;
numRegularOptions = 6;
maxTime = false;
cheevosResetAll = 0;
scrInitStateMachine();

if (global.roomPrev == rmInit)
{
    if (global.SKIP_INTRO)
        state = STATE_LOGO;
    else
        state = STATE_CRACKTRO;
}
else
{
    state = STATE_PRE_GAMES_BUFFER;
}

PARALLAX_SPEED = 0.1;
parallaxCounter = 0;
profileSelFinal = 0;
screenShakeCount = 0;
screenShakeCountMax = 15;
preloadedGameTexture = -1;
attractModeInitState = 0;
currentSound = -1;
soundIntroStep = sfx__libIntro00a;
soundIntroJumpLow = sfx__libIntro00b;
soundIntroJumpHi = sfx__libIntro00c;
soundIntroGrab = sfx__libIntro00d;
soundIntroPull = sfx__libIntro00e;
soundIntroSpinJump = sfx__libIntro00f;
soundIntroKick = sfx__libIntro00g;
soundIntroThud = sfx__libIntro01;
soundTitleConfirm = sfx__libTitle00a;
soundProfileNavi = sfx__libSubNavi00;
soundProfileLoad = sfx__libTitle00b;
soundProfileCancel = sfx__libSubOpen01b;
soundProfileEditArm = sfx__libSubOpen00;
soundProfileArm = sfx__libArm00;
soundProfileWarn = sfx__libWarn00;
soundProfileDeleteConfirm = sfx__libTitle00c;
soundProfileCopyConfirm = sfx__libCopy00;
soundGameNavi = sfx__libGameNavi00;
soundCartFocus = sfx__libGameSelect00a;
soundCartDustOff = sfx__libGameSelect00b;
soundCartSelect = sfx__libGameSelect00c;
soundInspectOpen = sfx__libSubOpen01a;
soundInspectClose = sfx__libSubOpen01b;
soundInspectNavi = sfx__libSubNavi00;
soundFavoriteSet = sfx__libFavorite00a;
soundFavoriteClear = sfx__libFavorite00b;
soundFilterAccess = sfx__libFilter00;
soundFilterNavi = sfx__libFilter01a;
soundFilterSubNavi = sfx__libFilter01b;
soundFilterRandomize = sfx__libFilter02;
soundFilterDefault = sfx__libFilter03;
soundGardenListOpen = sfx__libGardenList00a;
soundGardenListClose = sfx__libGardenList00b;
soundGardenListNavi[0] = sfx__libGardenList01a;
soundGardenListNavi[1] = sfx__libGardenList01b;
soundGardenListNavi[2] = sfx__libGardenList01c;
scrInputClear();
inputListenerTimer = 0;
padCount = scrGetJoyCount();

if (false && global.QUICK_PLAY)
{
    var _getGame = 0;
    
    for (var i = 1; i <= global.NUM_GAMES; i++)
    {
        if (global.mGameID[i] == global.QUICK_PLAY)
            _getGame = i;
    }
    
    if (_getGame)
    {
        load_datagroup(global.QUICK_PLAY, true, true);
        state = STATE_GAMES;
        global.SKIP_INTRO = true;
        
        if (!global.PROFILE_PRELOAD)
            scrLoadProfile(1);
        else
            scrLoadProfile(global.PROFILE_PRELOAD);
        
        scrPlayGame(_getGame);
    }
}

if (global.arcadeCabinetMode)
{
    instance_create_depth(-32, -32, 0, oIdleTimer);
    global.AM_LIB_TIME = 1200;
    scrLoadProfile(global.ARCADE_MODE_PROFILE);
    state = STATE_PRE_GAMES_BUFFER;
}
