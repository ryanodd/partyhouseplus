if ((inputListenerTimer++ % 30) == 0)
    scrFixJoyDisconnect();

scrGetInputMerged();
var pauseAvail = true;

if (state == STATE_CRACKTRO || state == STATE_LASER_X || state == STATE_INTRO)
    pauseAvail = false;

if (state == STATE_GAMES && (substate == SUB_INIT || substate == SUB_GAME_CHOSEN || substate == SUB_GAME_DUST_OFF || substate == SUB_GAME_OPEN))
    pauseAvail = false;

if (state == STATE_PRE_GAMES_BUFFER)
    pauseAvail = false;

if (state == STATE_DEBUG)
    pauseAvail = false;

if (global.all50 > 0)
    pauseAvail = false;

if (attractModeInitState == 1)
{
    pauseAvail = false;
    scrInputClear();
}

if (pauseAvail && (pressStart || global.steamOverlayActivated))
{
    if (bPressStart[0] || global.steamOverlayActivated)
        scrPause(0);
    else if (bPressStart[1])
        scrPause(1);
    
    exit;
}

scrRunStateMachine();

if (global.currFile >= 1 && global.currFile <= global.NUM_PROFILES_ACCESSIBLE)
    global.backupTimer++;
