function scr02_ChangeState(arg0)
{
    prevState = state;
    futureState = arg0;
    stateTimer = 0;
    substate = 0;
    return true;
}
