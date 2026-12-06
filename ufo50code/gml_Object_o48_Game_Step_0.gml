scrGetInput(0);

if (state != STATE_ENDING && state != STATE_GAME_OVER && state != STATE_MESSAGE && endState != END_GAME_OVER)
    timer++;

if ((timer % 8) == 0)
    flicker8 = !flicker8;

if (timer >= MAX_TIME)
    timer = MAX_TIME;

resTimer++;

if (timer >= CHERRY_GOAL)
{
    with (o48_UFO)
    {
        if (sprite_index != s48_UFOGraff && !scrOnScreen())
            sprite_index = s48_UFOGraff;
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

if (state <= 8)
    event_user(state);
else if (state == 9)
    scr48_SeedSelection();
