if (subState == 0)
{
    scrBGM(bgm42_stingLose, false);
    titleY = 0;
    subState = 1;
}

if (subState == 1)
{
    stateTimer += 4;
    
    if (stateTimer >= 184)
        subState = 2;
}

if (subState == 2)
{
    if (pressUp || pressDown)
    {
        scrSfx(soundMenuNavi, 10);
        titleY = !titleY;
    }
    
    if (fire2pressed)
    {
        if (titleY == 0)
        {
            if (rematches >= 1)
            {
                rematches--;
                rematchesUsed++;
                futureState = STATE_LEVEL_INTRO;
                endState = END_DRAW;
                subState = 3;
            }
            else
            {
                for (var i = 0; i < 8; i++)
                    charDefeated[i] = false;
                
                rematches = NUM_REMATCHES;
                rematchesUsed = 0;
                match = 1;
                futureState = STATE_CHAR_SELECT;
                subState = 3;
            }
        }
        else
        {
            scrExitToTitleScreen();
        }
    }
}
