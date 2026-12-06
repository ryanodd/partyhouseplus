scrGetInput(0);
timer++;

if ((timer % 8) == 0)
    flicker8 = !flicker8;

if (futureState != state)
{
    prevState = state;
    state = futureState;
    subState = 0;
    stateTimer = 0;
}

event_user(state);
