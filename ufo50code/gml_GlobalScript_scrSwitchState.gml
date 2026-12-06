function scrSwitchState(arg0)
{
    scrInputClear(false);
    statePrev = state;
    state = arg0;
    subPrev = 0;
    substate = 0;
    stateCounter = 0;
    return true;
}
