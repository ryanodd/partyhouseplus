var tRef = tCuts[endingType][stepCuts];

if (tRef != -1)
{
    if (t++ >= tRef)
    {
        t = 0;
        stepCuts++;
        
        if (endingType == 0 && (stepCuts == 16 || stepCuts == 17))
        {
            scrSfx(soundEndingThud, 80);
            screenShake = 16;
        }
        
        if (tCuts[endingType][stepCuts] == -1)
        {
            for (var i = 0; i < 4; i++)
            {
                xFish[i] = scrIRandomRange(0, 23) * 16;
                iFish[i] = scrChoose(0, 1, 2);
                sineFish[i] = scrIRandomRange(0, 359);
            }
        }
    }
}
else
{
    scrGetInput(0);
    
    for (var i = 0; i < 4; i++)
    {
        sineFish[i] += 2;
        
        if (sineFish[i] >= 360)
            sineFish[i] -= 360;
        
        xFish[i] += dsin(sineFish[i]) * 0.5;
        xFish[i]--;
        
        if (xFish[i] < 0)
            xFish[i] += 368;
    }
    
    if (tEnd == -1)
    {
        if (fire2pressed)
        {
            muteBGM();
            tEnd = 0;
        }
    }
    else if (tEnd++ >= 30)
    {
        scrExitToTitleScreen();
    }
}
