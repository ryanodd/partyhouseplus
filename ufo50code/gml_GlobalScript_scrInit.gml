function scrInit()
{
    global.QUICK_PLAY = 0;
    global.SKIP_INTRO = false;
    global.PROFILE_PRELOAD = 0;
    global.EXCLUDE_ABSENT_GAMES = false;
    global.SKIP_GAME_INTRO = false;
    global.CUSTOM_ACHIEVEMENT_NOTIFICATIONS = false;
    global.steamReady = false;
    global.steamOverlayActivated = false;
    instance_create_depth(-32, -32, -10000, oController);
    global.screenShotNum = 1;
    global.ON_STEAM_DECK = runningOnSteamDeck();
    global.arcadeCabinetMode = false;
    global.arcadeCabinetConfig = false;
    global.parameters = false;
    var _numParam = parameter_count();
    
    if (_numParam > 0)
    {
        for (var i = 0; i < _numParam; i++)
        {
            global.parameters[i] = parameter_string(i + 1);
            
            if (global.parameters[i] == "-arcade")
                global.arcadeCabinetMode = true;
        }
    }
    
    global.CONFIG_FILE = "config.json";
    global.CONFIG_BACKUP = "backup\\config.bak";
    global.ACCOUNT_FILE = "account.ufo";
    global.SAVE_FILE = "save*.ufo";
    global.EXTERNAL_TEXT_FILE = working_directory + "ext\\#\\*_Text.json";
    global.currProfileSaveData = {};
    global.currProfileSaveNum = 0;
    global.configSaveData = {};
    global.accountSaveData = {};
    global.needToSaveProfile = false;
    global.needToSaveConfig = false;
    global.needToSaveProfileSettings = false;
    global.needToSaveAccount = false;
    global.NUM_GAMES = 51;
    global.paused = false;
    global.textboxExists = false;
    scrInitText();
    scrInitFonts();
    scrFontDefault();
    global.CARRIAGE_RETURN = "\n";
    global.CARRIAGE_RETURN_SIMPLIFIED = "~";
    global.STANDARD_FPS = 60;
    scrInitDisplay();
    scrInitAudio();
    scrInitTerminal();
    global.NUM_LIBRARY_GAMES = 50;
    global.currGame = 0;
    global.currGameID = 0;
    global.lastGamePlayed = 0;
    global.numPlayers = 1;
    global.playIntro = false;
    global.resetGame = false;
    global.currWin = 0;
    global.currGardenWin = 0;
    scrDefineGenres();
    scrDefinePillars();
    scrDefineMeta();
    global.NUM_GAME_DETAILS = 10;
    global.halfTime = 0;
    global.selSort = 0;
    global.randSortLocked = false;
    
    for (var i = 0; i < global.NUM_LIBRARY_GAMES; i++)
        global.randSortOrder[i] = -1;
    
    if (!scrLoadGameText())
    {
    }
    
    scrInitInput();
    global.attractMode = false;
    global.attractModeLibrary = false;
    global.attractModeLibraryTimer = 0;
    global.AM_LIB_TIME = 4000;
    global.AM_LIB_TIME_PER_GAME = 1200;
    global.attractModePlaylist = ds_list_create();
    
    for (var i = 1; i <= global.NUM_LIBRARY_GAMES; i++)
    {
        if (global.mGameAttractModeTimer[i] && global.mGameRoom[i] != -1)
            ds_list_add(global.attractModePlaylist, i);
    }
    
    global.attractModeIndex = 0;
    global.playbackMode = false;
    global.inputPlayback = array_create(0);
    global.inputFrame = 0;
    global.newInputFrame = true;
    global.playbackOver = false;
    global.INPUT_RECORD = false;
    global.NUM_PROFILES = 4;
    global.ARCADE_MODE_PROFILE = global.NUM_PROFILES;
    global.NUM_PROFILES_ACCESSIBLE = global.NUM_PROFILES - 1;
    global.currFile = 0;
    global.currFileName = "";
    global.MAX_PROFILE_NAME_LENGTH = 10;
    global.sortDefault = 0;
    global.profileLanguage = global.defaultLanguage;
    global.timeStamp = 0;
    global.timeStampGame = 0;
    global.timeStampSpeedRun = 0;
    global.speedRunPrevious = 0;
    global.timeStampIncremental = -1;
    global.timeSumIncremental = 0;
    global.GOLD_WIN = 1;
    global.CHERRY_WIN = 2;
    global.GARDEN_WIN = 3;
    global.GENERIC_WIN = 4;
    global.GOLD_WIN_FAST = 5;
    global.CHERRY_WIN_FAST = 6;
    global.GARDEN_WIN_FAST = 7;
    global.goldWins = 0;
    global.cherryWins = 0;
    global.gardenWins = 0;
    global.all50 = 0;
    global.goldTimeAll = 0;
    global.cherryTimeAll = 0;
    global.roomPrev = room;
    scrDefineFilter();
    scrDefineLibraryBG();
    global.drawLibraryBG = false;
    global.libraryBG = 0;
    global.selGame = 1;
    global.crashToTerminal = 0;
    global.currCutscene = -1;
    scrInitAch();
    scrInitRandomness();
    scrShuffle(global.attractModePlaylist);
    global.BACKUP_MINIMUM_TIME = 72000;
    global.NUM_BACKUPS = 20;
    
    for (var i = 1; i <= global.NUM_PROFILES_ACCESSIBLE; i++)
        global.backupSaveNum[i] = 0;
    
    global.backupTimer = global.BACKUP_MINIMUM_TIME;
}
