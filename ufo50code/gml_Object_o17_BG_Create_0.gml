depth = 1000;
wave = 0;
transition = false;
waveScrollSpeed[0] = 16;
waveScrollSpeed[1] = 8;
waveScrollSpeed[2] = 6;
waveScrollSpeed[3] = 8;
waveScrollSpeed[4] = 8;
waveScrollSpeed[5] = 2;
scrollSpeed = waveScrollSpeed[0];
scrollSpeedAim = scrollSpeed;
yScroll = -64;

for (var i = 0; i < 6; i++)
{
    for (var j = 0; j < 5; j++)
    {
        if (i == 0)
        {
            if (o17__Game.WAVE1_DARK)
                sBG[i][j] = s17_bgCratersDark;
            else
                sBG[i][j] = s17_bgCraters;
            
            iBG[i][j] = 5;
        }
        else if (i == 2)
        {
            if (o17__Game.WAVE1_DARK)
                sBG[i][j] = s17_bgPlatformDark;
            else
                sBG[i][j] = s17_bgPlatform;
            
            iBG[i][j] = 0;
        }
        else if (i == 3)
        {
            if (o17__Game.WAVE1_DARK)
                sBG[i][j] = s17_bgPlatformDark;
            else
                sBG[i][j] = s17_bgPlatform;
            
            iBG[i][j] = 1;
        }
        else if (i == 5)
        {
            if (o17__Game.WAVE1_DARK)
                sBG[i][j] = s17_bgCratersDark;
            else
                sBG[i][j] = s17_bgCraters;
            
            iBG[i][j] = 6;
        }
        else
        {
            if (o17__Game.WAVE1_DARK)
                sBG[i][j] = s17_bgCratersDark;
            else
                sBG[i][j] = s17_bgCraters;
            
            iBG[i][j] = scrIRandomRange(0, 4);
        }
    }
}
