if (state == STATE_LEVEL_PREVIEW && numPlayers == 2)
    scrGetInputBoth();
else if (state == STATE_LEVEL_GEN && numPlayers == 2)
    scrGetInputBoth();
else if (state == STATE_MATCH_OVER && numPlayers == 2)
    scrGetInput(0);
else if (switchSides)
    scrGetInput(!(player - 1));
else
    scrGetInput(player - 1);

if (futureState != state)
{
    prevState = state;
    state = futureState;
    subState = 0;
    futureSubState = 0;
    stateTimer = 0;
}

event_user(state);
timer++;

if ((timer % 8) == 0)
    flicker8 = !flicker8;

if ((timer % 12) == 0)
    flicker12 = !flicker12;

if ((timer % 16) == 0)
    flicker16 = !flicker16;
