function scr02_SwitchSub(arg0)
{
    scrInputClear(false);
    scrInputClearBoth();
    subPrev = substate;
    substate = arg0;
    stateCounter = 0;
    return true;
}
