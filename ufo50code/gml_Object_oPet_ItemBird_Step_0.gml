event_inherited();
timer++;

if (state == 0)
{
    if (timer >= timerMax)
    {
        state = 1;
        sprite_index = sPet_ItemBirdFly;
        timer = 0;
    }
}
else if (state == 1)
{
    hspeed += 0.1;
    image_speed = 0.5 / hspeed;
    
    if (x >= 416)
    {
        state = 2;
        timer = 0;
        hspeed = 0;
        x = xstart;
        y = ystart - 48;
        timerMax = scrIRandomRange(100, 800);
    }
}
else if (state == 2)
{
    if (timer >= timerMax)
    {
        state = 3;
        timer = 0;
        vspeed = 3;
    }
}
else if (state == 3)
{
    if (vspeed > 0.1)
        vspeed -= 0.1;
    
    image_speed = vspeed * 2;
    
    if (y >= ystart)
    {
        state = 0;
        timer = 0;
        vspeed = 0;
        y = ystart;
        sprite_index = sPet_ItemBird;
        timerMax = scrIRandomRange(100, 800);
    }
}
