if (!init)
{
    var xt = x;
    var yt = y - 16;
    
    while (!(position_meeting(xt, yt - 16, oBlockPar) || position_meeting(xt, yt - 16, o38_eeAirbotSPoint)))
    {
        xBg[bgCount] = xt;
        yBg[bgCount] = yt;
        iBg[bgCount] = scrChoose(0, 0, 1);
        bgCount++;
        yt -= 16;
    }
    
    if (!(position_meeting(xt, yt, oBlockPar) || position_meeting(xt, yt, o38_eeAirbotSPoint)))
    {
        xBg[bgCount] = xt;
        yBg[bgCount] = yt;
        iBg[bgCount] = 3;
        bgCount++;
    }
    
    xt = x + 16;
    yt = y - 16;
    
    while (!(position_meeting(xt, yt - 16, oBlockPar) || position_meeting(xt, yt - 16, o38_eeAirbotSPoint)))
    {
        xBg[bgCount] = xt;
        yBg[bgCount] = yt;
        iBg[bgCount] = 2;
        bgCount++;
        yt -= 16;
    }
    
    if (!(position_meeting(xt, yt, oBlockPar) || position_meeting(xt, yt, o38_eeAirbotSPoint)))
    {
        xBg[bgCount] = xt;
        yBg[bgCount] = yt;
        iBg[bgCount] = 4;
        bgCount++;
    }
    
    xt = x;
    yt = y + 32;
    
    while (!(position_meeting(xt, yt, oBlockPar) || position_meeting(xt, yt, oCliff) || position_meeting(xt, yt, o38_eeAirbotSPoint)))
    {
        xBg[bgCount] = xt;
        yBg[bgCount] = yt;
        iBg[bgCount] = scrChoose(0, 0, 1);
        bgCount++;
        yt += 16;
    }
    
    xt = x + 16;
    yt = y + 32;
    
    while (!(position_meeting(xt, yt, oBlockPar) || position_meeting(xt, yt, oCliff) || position_meeting(xt, yt, o38_eeAirbotSPoint)))
    {
        xBg[bgCount] = xt;
        yBg[bgCount] = yt;
        iBg[bgCount] = 2;
        bgCount++;
        yt += 16;
    }
    
    init = true;
}
