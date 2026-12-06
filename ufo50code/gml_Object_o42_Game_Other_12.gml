if (subState == 0)
{
    scrBGM(bgm42_stingStart, false);
    subState = 1;
    
    if (numPlayers == 1 && endState != END_DRAW)
    {
        if (match < 8)
        {
            char[1] = rand(0, 7);
            var loopEscape = 0;
            
            while (charDefeated[char[1]] || char[0] == char[1])
            {
                loopEscape++;
                
                if (loopEscape >= 10)
                    break;
                
                char[1]++;
                
                if (char[1] > 7)
                    char[1] = 0;
            }
            
            char1 = char[1];
        }
        else
        {
            char[1] = char[0];
            char1 = char[1];
            alt[1] = !alt[0];
        }
        
        if (NUM_FIGHTERS == 3)
        {
            var i = match;
            
            do
            {
                i++;
                
                if (i > 7)
                    i = 0;
            }
            until (i != char0 && i != char1);
            
            char[2] = i;
            char2 = char[2];
            alt[2] = true;
        }
    }
    
    portraitX[0] = 24;
    portraitX[1] = 360;
}

if (subState == 1)
{
    portraitX[0] += 3;
    portraitX[1] -= 3;
    
    if (portraitX[0] >= 120)
        subState = 2;
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer >= 128)
    {
        subState = 3;
        scrTransition(-1, 24, 0, -1, false);
    }
}

if (subState == 3)
{
    if (scrTransitionDone())
    {
        futureState = STATE_LEVEL_GEN;
        exit;
    }
}
