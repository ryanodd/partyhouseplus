if (futureState != state)
{
    prevState = state;
    state = futureState;
    prevSubState = subState;
    subState = 0;
    stateTimer = 0;
}
