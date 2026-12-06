function scrSwitchSub(arg0)
{
    scrInputClear(false);
    subPrev = substate;
    substate = arg0;
    stateCounter = 0;
    return true;
}
