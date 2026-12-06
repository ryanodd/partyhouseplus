event_inherited();

if (state == 0)
{
    t++;
    
    if (t == 85)
    {
        image_index = 1;
    }
    else if (t >= 90)
    {
        image_index = 0;
        t = 0;
    }
    
    if (place_meeting(x, y, oEnemy) || place_meeting(x, y, oPlayer))
    {
        with (o38_Mas)
            scrSfx(soundMineWake, 50, false, false);
        
        t = 0;
        image_index = 1;
        image_speed = 1/3;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ >= 60)
        instance_destroy();
}
