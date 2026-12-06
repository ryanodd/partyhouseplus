if (stateTimer == 0)
    scrBGM(bgm05_stingLose, false);

if (subState == 4)
{
    scrSaveGame(0);
    subState = 5;
}

if (stateTimer < 240)
    stateTimer++;

if (fire2pressed && stateTimer >= 240)
{
    state = STATE_RESTART;
    subState = 0;
}
