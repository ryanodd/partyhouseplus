if (subState == 0)
{
    scrBGM(bgm42_characterSelect);
    subState = 1;
    
    if (prevState == STATE_MODE_SELECT || prevState == STATE_CHAR_SELECT)
    {
        char[0] = 0;
        char[1] = 7;
    }
    
    selected[0] = false;
    selected[1] = false;
    alt[0] = false;
    alt[1] = false;
    randSelect[0] = false;
    randSelect[1] = false;
    
    for (var i = 0; i < 8; i++)
        defeated[i] = false;
    
    scrTransition(14, 32, 0, -20, true);
    attractModeTimer = 0;
}

if (subState == 1)
{
    if (scrTransitionDone())
        subState = 2;
}

if (subState == 2)
{
    for (var p = 0; p < 2; p++)
    {
        if (!selected[p])
        {
            if (numPlayers == 1 && p == 1 && bFire2pressed[p])
            {
                scrSfx(soundP2JumpIn, 11);
                global.numPlayers = 2;
                numPlayers = 2;
                continue;
            }
            
            if (numPlayers == 2 || p == 0)
            {
                if (bPressLeft[p])
                {
                    scrSfx(soundCharselNavi, 10);
                    char[p]--;
                    
                    if (char[p] < 0)
                        char[p] = 7;
                }
                
                if (bPressRight[p])
                {
                    scrSfx(soundCharselNavi, 10);
                    char[p]++;
                    
                    if (char[p] > 7)
                        char[p] = 0;
                }
                
                if ((bHoldUp[p] || bHoldDown[p]) && !bHoldLeft[p] && !bHoldRight[p])
                    randSelect[p] = true;
                else
                    randSelect[p] = false;
                
                if (bFire2pressed[p] || bFire1pressed[p])
                {
                    if (randSelect[p])
                    {
                        scrSfx(soundCharselRandom, 15);
                        char[p] = rand(0, 7);
                        randSelect[p] = false;
                    }
                    else
                    {
                        scrSfx(soundCharselSelect, 15);
                    }
                    
                    selected[p] = true;
                    
                    if (selected[!p] && !alt[!p] && char[p] == char[!p])
                        alt[p] = true;
                    
                    if (bFire1pressed[p] && (!alt[!p] || char[p] != char[!p]))
                        alt[p] = true;
                }
            }
        }
        else if (bFire1pressed[p])
        {
            selected[p] = false;
            alt[p] = false;
            scrSfx(soundCharselSelect, 15);
        }
    }
    
    if ((numPlayers == 1 && selected[0]) || (numPlayers == 2 && selected[0] && selected[1]))
    {
        char0 = char[0];
        char1 = char[1];
        charTried[char0] = true;
        
        if (numPlayers == 2)
            charTried[char1] = true;
        
        subState = 3;
    }
}

if (subState == 3)
{
    stateTimer++;
    
    if (stateTimer >= 48)
        futureState = STATE_LEVEL_INTRO;
}
