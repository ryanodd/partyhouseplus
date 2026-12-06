if (speed > 0 && !tripCount)
{
    if (tripSfx == -1)
        scrSfx(sfx_slip00, 20);
    
    if (tripSfx == 0)
        scrSfx(sfx_trip00, 30);
    
    if (tripSfx == 1)
        scrSfx(sfx_drop01, 30);
    
    if (tripSfx == 2)
        scrSfx(sfx_slip01, 30);
    
    tripSfx = -1;
    tTripSfx = -1;
    
    if (drugs)
        tripCount = 30;
    else
        tripCount = 100;
    
    z = -1;
    zVel = -2;
    speed += 0.05;
    
    if (o14_Game.eventType == o14_Game.EVENT_POLLUTION)
        direction = scrIRandomRange(-25, 25);
    
    if (scrIRandomRange(1, 10) == 1)
        stunCount = 300;
}

alarm[0] = scr14_SetTripTimer(clumsy, drugs);
