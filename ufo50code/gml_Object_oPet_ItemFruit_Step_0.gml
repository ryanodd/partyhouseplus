event_inherited();

if (state == 0)
{
    timer++;
    
    if (timer >= timerMax)
    {
        with (oPet_Buddy)
            scrPetSfx(soundFall);
        
        state = 1;
        timer = 0;
        hasShadow = true;
        shadowY = floorY;
    }
}
else if (state == 1)
{
    if (vspeed < 8)
        vspeed += 0.2;
    
    if (y >= floorY)
    {
        state = 2;
        timer = 0;
        vspeed = 0;
        y = floorY;
        canBounce = true;
        timerMax = scrIRandomRange(1, 4) * 60 * 60;
    }
}
else if (state == 2)
{
}
else if (state == 3)
{
    active = false;
    timer++;
    
    if (timer >= timerMax)
    {
        state = 0;
        active = true;
        canBounce = false;
        hasShadow = false;
        x = origX;
        y = origY;
        timer = 0;
        timerMax = scrIRandomRange(1600, 3200);
    }
}
