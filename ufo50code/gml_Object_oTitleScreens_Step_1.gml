scrGetInputMerged();
var _prior, _priorSub;

do
{
    _prior = state;
    _priorSub = substate;
    event_user(state);
}
until (state == _prior && substate == _priorSub);

if (state != STATE_BLACKSCREEN && state != STATE_START_GAME)
{
    if (bPressStart[0] || global.steamOverlayActivated)
        scrPause(0);
    else if (bPressStart[1])
        scrPause(1);
}

if (global.currFile >= 1 && global.currFile <= global.NUM_PROFILES_ACCESSIBLE)
    global.backupTimer++;
