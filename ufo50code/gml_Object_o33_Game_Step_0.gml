if (numPlayers == 0 || (numPlayers == 1 && player == 2))
    aiTurn = true;
else
    aiTurn = false;

if (!aiTurn)
{
    scrGetInput(player - 1);
}
else
{
    holdUp = false;
    holdDown = false;
    holdLeft = false;
    holdRight = false;
    pressUp = false;
    pressDown = false;
    pressLeft = false;
    pressRight = false;
    fire1 = false;
    fire2 = false;
    fire1pressed = false;
    fire2pressed = false;
    pressDown = false;
    pressUp = false;
    pressLeft = false;
    pressRight = false;
}

timer++;
aiTimer++;

if ((timer % 10) == 0)
    flicker10 = !flicker10;

if ((timer % 8) == 0)
    flicker8 = !flicker8;

if ((timer % 12) == 0)
    flicker12 = !flicker12;

if ((timer % 24) == 0)
    flicker8by24 = false;
else if ((timer % 8) == 0)
    flicker8by24 = true;

if (state == STATE_PLAY)
{
    if (futureSubState != subState)
    {
        subState = futureSubState;
        stateTimer = 0;
    }
}

if (futureState != state)
{
    prevState = state;
    state = futureState;
    subState = 0;
    futureSubState = 0;
    stateTimer = 0;
}

event_user(state);
