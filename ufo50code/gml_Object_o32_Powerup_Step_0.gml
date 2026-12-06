if (!init)
{
    init = true;
    powerupType = scrChoose(TYPE_TIME_EXTEND);
    
    if (place_meeting(x, y, o32_dWaterWay))
        overWater = true;
}

if (!collected)
{
    sine += 4;
    sine %= 360;
    ySin += (dsin(sine) * 0.1);
    tBalloon = (tBalloon + 1) % 15;
    
    if (tBalloon == 0)
        imgBalloon = (imgBalloon + 1) % 4;
}
else
{
    xOffFx += 0.25;
    yspFx += 0.2;
    yOffFx += yspFx;
    
    if (tFx < 30)
    {
        if (tFx++ == 30)
            x = -99;
    }
}
