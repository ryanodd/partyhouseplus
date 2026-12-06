event_inherited();

if (!active)
    exit;

if (!init)
{
    with (o38_Mas)
        scrSfx(soundRunnerJump, 50, false, false);
    
    init = true;
}

if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        if (x > oPlayer.x)
            face = -1;
        else
            face = 1;
    }
    
    if (y < (yland + 52))
        ysp += 0.08;
    
    if (ysp < 0)
    {
        yy += ysp;
        y = ceil(yy);
    }
    else
    {
        var jumptest = scrMovGrav(ysp);
        
        if (jumptest == 1)
        {
            ysp *= 0.6;
        }
        else if (jumptest == 2)
        {
            image_index++;
            state++;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 20)
    {
        t = 0;
        sprite_index = s38_eeRunner;
        image_index = 0;
        image_speed = 0.16666666666666666;
        immobile = 1;
        damageValue = 2;
        state = 10;
    }
}

if (state == 10)
{
    if (image_index >= 3)
        image_index = 0;
    
    scrMovX(face * xsp);
    var jx = x + (24 * face);
    
    if (place_meeting(jx, y, oBlockPar) || !(position_meeting(jx, y + 16, oBlockPar) || position_meeting(jx, y + 16, oCliff)))
    {
        image_speed = 0;
        image_index = 3;
        state++;
    }
}
else if (state == 11)
{
    if (t++ >= 15)
    {
        with (o38_Mas)
            scrSfx(soundRunnerJump, 50, false, false);
        
        t = 0;
        ysp = -3;
        image_index = 2;
        immobile = 0;
        state++;
    }
}
else if (state == 12)
{
    scrMovX(face * xsp);
    
    if (place_meeting(x + face, y, oBlockPar))
        face *= -1;
    
    ysp += 0.08;
    var jumptest = scrMovGrav(ysp);
    
    if (jumptest == 1)
    {
        ysp *= 0.6;
    }
    else if (jumptest == 2)
    {
        image_index = 0;
        image_speed = 0.16666666666666666;
        immobile = 1;
        state = 10;
    }
}

if (x < (camera_get_view_x(view_get_camera(0)) - 32) || x > (camera_get_view_x(view_get_camera(0)) + 384 + 32))
    instance_destroy();
