event_inherited();
depth = 1200;

if (death > 0)
    exit;

if (!enterSound)
{
    with (o47_Control)
        scrSfx(soundKingSquidEnter1, 80);
    
    enterSound = true;
}

if (spawnsequence > 0)
{
    if (spawnsequence == 1)
    {
        var ydef = 64;
        yy += clamp((ydef - yy) / 10, -0.5, 0);
        
        if (abs(yy - ydef) > 32)
            set_view(scrChoose(-1, 0, 1), scrChoose(-2, -1, 1, 2));
        else
            set_view(scrChoose(-1, 0, 0, 0, 1), scrChoose(-1, 0, 0, 0, 1));
        
        if (yy <= ydef)
        {
            with (o47_Control)
            {
                screenshake = 10;
                scrSfx(soundKingSquidEnter2, 80);
            }
            
            set_view(0, 2);
            spawnsequence = 2;
            mySon[0] = instance_create(((room_width / 7) * 1) - 14, 96, o47_Tentacle);
            mySon[1] = instance_create(((room_width / 7) * 2) - 12, 80, o47_Tentacle);
            mySon[2] = instance_create(((room_width / 7) * 3) - 10, 64, o47_Tentacle);
            mySon[3] = instance_create(((room_width / 7) * 4) + 10, 64, o47_Tentacle);
            mySon[4] = instance_create(((room_width / 7) * 5) + 12, 80, o47_Tentacle);
            mySon[5] = instance_create(((room_width / 7) * 6) + 14, 96, o47_Tentacle);
            mask_index = sprite_index;
            alarm[0] = 180;
        }
    }
    else
    {
        spawnsequence++;
        
        if (spawnsequence > 60)
            spawnsequence = 0;
    }
}
else
{
    if (shottimer >= shotinterval && !inSequence)
    {
        instance_create(x, y, o47_KingInkEmitter);
        shottimer = 0;
    }
    
    shottimer++;
    time++;
    yy = 64 + (sin(time / 40) * 8);
    xx = xstart + (sin(time / 140) * 64);
}

if (hitstun > 0)
    image_index = 1;
else
    image_index = 0;
