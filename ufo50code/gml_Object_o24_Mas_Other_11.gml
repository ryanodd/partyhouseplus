if (state == 80)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        scrExitToTitleScreen();
        exit;
    }
    
    if (step < 2)
    {
        if (t++ >= 10)
        {
            t = 0;
            step++;
        }
    }
    else if (step == 2)
    {
        t++;
        
        if (textLine < 2 && (t % 2) == 0)
        {
            if (cutsImg == 0 && t == 2)
                scrSfx(soundTextLoop, 50, true);
            
            textCount++;
            
            if (textCount >= (string_length(cutsText[min((cutsImg * 2) + textLine, 25)]) + 1))
            {
                textCount = 1;
                textLine++;
                
                if (textLine == 2)
                    mute(soundTextLoop);
            }
        }
        
        if (t == 180)
        {
            if (cutsImg == 6 || cutsImg == 9)
            {
                textLine = 0;
                textCount = 0;
                cutsImg++;
            }
        }
        
        if (t >= 360)
        {
            t = 0;
            textLine = 0;
            textCount = 0;
            step--;
            state++;
        }
    }
}
else if (state == 81)
{
    if (t++ >= 10)
    {
        t = 0;
        step--;
        
        if (step == 0)
        {
            cutsImg++;
            
            if (cutsImg == 1)
                scrBGM(bgm24_intro);
            
            if (cutsImg < 8)
            {
                state = 80;
            }
            else
            {
                muteBGM();
                state = 82;
            }
        }
    }
}
else if (state == 82)
{
    if (t++ >= 60)
    {
        scrExitToTitleScreen();
        exit;
    }
}
