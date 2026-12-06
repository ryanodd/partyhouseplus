if (state != STATE_ROUND_OVER && state != STATE_GAME_OVER && state != STATE_VICTORY && state != STATE_INTRO && state != STATE_GENERATE_NEXT_ROUND)
    secs += 1;

if (secs == 60)
{
    mins += 1;
    secs -= 60;
}

if (mins == 60)
{
    hours += 1;
    mins -= 60;
}

if (state != -1 && state != 100)
    alarm[0] = 60;
