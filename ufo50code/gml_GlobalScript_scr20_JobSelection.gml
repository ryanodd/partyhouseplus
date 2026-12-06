function scr20_JobSelection()
{
    if (subState == 0)
    {
        subState = 1;
        jobSel = 1;
        jobMin = 1;
        jobMax = 15;
    }
    
    if (subState == 1)
    {
        if (pressRight)
        {
            scrSfx(soundNaviC, 20);
            jobSel++;
            
            if (jobSel > jobMax)
                jobSel = jobMin;
        }
        else if (pressLeft)
        {
            scrSfx(soundNaviC, 20);
            jobSel--;
            
            if (jobSel < jobMin)
                jobSel = jobMax;
        }
        else if (fire2pressed)
        {
            job = jobSel - 1;
            futureState = STATE_LEVEL_GEN;
            skipStreakMenu = true;
        }
    }
}
