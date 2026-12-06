function scr20_SeedSelection()
{
    if (subState == 0)
    {
        subState = 1;
        digitSel = 0;
        digitMin = 0;
        digitMax = 5;
        
        for (var i = digitMin; i <= digitMax; i++)
            digit[i] = 0;
    }
    
    if (subState == 1)
    {
        stateTimer++;
        
        if (pressUp)
        {
            scrSfx(soundNaviC, 20);
            digit[digitSel]++;
            
            if (digit[digitSel] > 9)
                digit[digitSel] = 0;
            
            stateTimer = 0;
        }
        else if (pressDown)
        {
            scrSfx(soundNaviC, 20);
            digit[digitSel]--;
            
            if (digit[digitSel] < 0)
                digit[digitSel] = 9;
            
            stateTimer = 0;
        }
        else if (pressLeft)
        {
            scrSfx(soundNaviC, 20);
            digitSel--;
            
            if (digitSel < digitMin)
                digitSel = digitMax;
        }
        else if (pressRight)
        {
            scrSfx(soundNaviC, 20);
            digitSel++;
            
            if (digitSel > digitMax)
                digitSel = digitMin;
        }
        else if (fire2pressed)
        {
            randSeed = (digit[0] * 100000) + (digit[1] * 10000) + (digit[2] * 1000) + (digit[3] * 100) + (digit[4] * 10) + digit[5];
            futureState = STATE_LEVEL_GEN;
            skipStreakMenu = true;
        }
    }
}
