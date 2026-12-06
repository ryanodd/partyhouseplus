if (scrollSpeed != scrollSpeedAim)
{
    scrollSpeed = lerp(scrollSpeed, scrollSpeedAim, 0.03);
    
    if (abs(scrollSpeed - scrollSpeedAim) < 0.5)
    {
        yScroll = round(yScroll);
        scrollSpeed = scrollSpeedAim;
    }
}

yScroll += scrollSpeed;

if (yScroll >= 0)
{
    yScroll -= 64;
    
    for (var i = 0; i < 6; i++)
    {
        for (var j = 4; j > 0; j--)
        {
            sBG[i][j] = sBG[i][j - 1];
            iBG[i][j] = iBG[i][j - 1];
        }
        
        sBG[i][0] = -1;
        
        if (wave == 0)
        {
            if (i == 0)
            {
                if (o17__Game.WAVE1_DARK)
                    sBG[i][0] = s17_bgCratersDark;
                else
                    sBG[i][0] = s17_bgCraters;
                
                iBG[i][0] = 5;
            }
            else if (i == 2)
            {
                if (o17__Game.WAVE1_DARK)
                    sBG[i][0] = s17_bgPlatformDark;
                else
                    sBG[i][0] = s17_bgPlatform;
                
                iBG[i][0] = 0;
            }
            else if (i == 3)
            {
                if (o17__Game.WAVE1_DARK)
                    sBG[i][0] = s17_bgPlatformDark;
                else
                    sBG[i][0] = s17_bgPlatform;
                
                iBG[i][0] = 1;
            }
            else if (i == 5)
            {
                if (o17__Game.WAVE1_DARK)
                    sBG[i][0] = s17_bgCratersDark;
                else
                    sBG[i][0] = s17_bgCraters;
                
                iBG[i][0] = 6;
            }
            else
            {
                if (o17__Game.WAVE1_DARK)
                    sBG[i][0] = s17_bgCratersDark;
                else
                    sBG[i][0] = s17_bgCraters;
                
                iBG[i][0] = scrIRandomRange(0, 4);
            }
        }
        else if (wave == 1)
        {
            if (o17__Game.WAVE1_DARK)
                sBG[i][0] = s17_bgCratersDark;
            else
                sBG[i][0] = s17_bgCraters;
            
            if (i == 0)
            {
                iBG[i][0] = 5;
            }
            else if (i == 5)
            {
                iBG[i][0] = 6;
            }
            else if (scrIRandomRange(0, 2) != 0)
            {
                if (i == 1 || i == 4)
                    iBG[i][0] = scrChoose(3, 4);
                else
                    iBG[i][0] = 0;
            }
            else
            {
                iBG[i][0] = scrIRandomRange(0, 4);
            }
            
            if (transition)
            {
                if (i == 2)
                {
                    if (o17__Game.WAVE1_DARK)
                        sBG[i][0] = s17_bgPlatformDark;
                    else
                        sBG[i][0] = s17_bgPlatform;
                    
                    iBG[i][0] = 2;
                }
                else if (i == 3)
                {
                    if (o17__Game.WAVE1_DARK)
                        sBG[i][0] = s17_bgPlatformDark;
                    else
                        sBG[i][0] = s17_bgPlatform;
                    
                    iBG[i][0] = 3;
                }
            }
        }
        else if (wave == 2)
        {
            if (o17__Game.WAVE2_DARK)
                sBG[i][0] = s17_bgCloudsDark2;
            else
                sBG[i][0] = s17_bgClouds;
            
            if (transition)
            {
                if (i == 0)
                    iBG[i][0] = 4;
                else if (i == 5)
                    iBG[i][0] = 5;
                else
                    iBG[i][0] = 0;
            }
            else
            {
                iBG[i][0] = scrIRandomRange(1, 3);
            }
        }
        else if (wave == 3)
        {
            if (transition)
            {
                if (o17__Game.WAVE2_DARK)
                    sBG[i][0] = s17_bgSpaceDark;
                else
                    sBG[i][0] = s17_bgSpace;
                
                iBG[i][0] = 0;
            }
        }
        else if (wave == 4)
        {
            sBG[i][0] = s17_bgMetal;
            
            if (transition)
            {
                if (i == 2)
                    iBG[i][0] = 4;
                else if (i == 3)
                    iBG[i][0] = 5;
                else
                    iBG[i][0] = 0;
            }
            else if (i == 2)
            {
                iBG[i][0] = 6;
            }
            else if (i == 3)
            {
                iBG[i][0] = 7;
            }
            else
            {
                iBG[i][0] = 1;
            }
        }
        else if (wave == 5)
        {
            sBG[i][0] = s17_bgVines;
            
            if (transition)
            {
                if (i == 0)
                    iBG[i][0] = 4;
                else if (i == 5)
                    iBG[i][0] = 5;
                else
                    iBG[i][0] = 0;
            }
            else if (i == 0)
            {
                iBG[i][0] = 6;
            }
            else if (i == 5)
            {
                iBG[i][0] = 7;
            }
            else
            {
                iBG[i][0] = 1;
            }
        }
    }
    
    if (transition)
    {
        scrollSpeedAim = waveScrollSpeed[wave];
        transition = false;
    }
}
