flickerTimer++;

if (flickerTimer > 9999999)
    flickerTimer = 0;

if ((flickerTimer % 8) == 0)
    flicker10 = !flicker10;

for (var i = 0; i <= 1; i++)
{
    flickerCustomTimer[i]++;
    
    if (flickerCustomTimer[i] >= 16 && flickerCustom[i])
    {
        flickerCustom[i] = false;
        flickerCustomTimer[i] = 0;
    }
    else if (flickerCustomTimer[i] >= 8 && !flickerCustom[i])
    {
        flickerCustom[i] = true;
        flickerCustomTimer[i] = 0;
    }
}

scrGetInputBoth();

if (players == 1 && state == STATE_PLAY && substate >= 2 && fire1)
{
    if (!fastForward)
    {
        scrSfx(soundFastForward, 70);
        fastForward = true;
    }
}
else
{
    fastForward = false;
}

scrRunStateMachine();

if (state == STATE_PLAY)
{
    for (var p = 1; p <= players; p++)
    {
        var i = p - 1;
        
        if (!selGrab[p])
        {
            var oldX = selX[p];
            var oldY = selY[p];
            
            if (bPressRight[i])
                selX[p] += 32;
            else if (bPressLeft[i])
                selX[p] -= 32;
            else if (bPressUp[i])
                selY[p] -= 32;
            else if (bPressDown[i])
                selY[p] += 32;
            
            if (selX[p] < LEFT_EDGE)
                selX[p] = LEFT_EDGE;
            
            if (selX[p] > RIGHT_EDGE)
                selX[p] = RIGHT_EDGE;
            
            if (selY[p] < TOP_EDGE)
                selY[p] = TOP_EDGE;
            
            if (selY[p] > BOTTOM_EDGE)
                selY[p] = BOTTOM_EDGE;
            
            if (p == RED && selX[p] > 160)
                selX[p] = 160;
            else if (p == BLUE && selX[p] < 192)
                selX[p] = 192;
            
            if (selX[p] != oldX || selY[p] != oldY)
                selSwapping[p] = false;
        }
    }
}
