event_inherited();

if (!active)
    exit;

if (life == -1)
{
    if (tInit++ >= 30)
        life = 1;
}

if (state == 0)
{
    scrMovX(xsp);
    
    if (place_meeting(x + xsp, y, oBlockPar))
        xsp *= -1;
    
    ysp += 0.08;
    var jumptest = scrMovGrav(ysp);
    
    if (jumptest == 1)
    {
        ysp *= 0.6;
    }
    else if (jumptest == 2)
    {
        if (ysp > 0.5 || xsp > 0.5)
        {
            ysp = -(ysp * 0.4);
            xsp *= 0.4;
        }
        else
        {
            image_index = 1;
            image_speed = 0.1;
            face = scrChoose(-1, 1);
            damageValue = 1;
            state = 1;
        }
    }
}
else if (state == 1)
{
    tBlow--;
    
    if (image_index >= 3)
        image_index = 1;
    
    scrMovX(face * (1/3));
    
    if (place_meeting(x + (face * 4), y, oBlockPar))
        face *= -1;
    
    if ((x % 16) == 8)
    {
        if (!(place_meeting(x, y + 1, oBlockPar) || place_meeting(x, y + 1, oCliff)))
        {
            image_speed = 0;
            image_index = 3;
            ysp = 0;
            state++;
        }
        else if (tBlow <= 0)
        {
            image_index = 4;
            image_speed = 1/3;
            t = 0;
            state = 5;
        }
    }
}
else if (state == 2)
{
    ysp = min(ysp + 0.05, 3);
    var jumptest = scrMovGrav(ysp);
    
    if (jumptest == 2)
    {
        image_index = 1;
        image_speed = 0.1;
        state = 1;
    }
}
else if (state == 5)
{
    if (image_index >= 6 || image_index < 4)
        image_index = 4;
    
    if (t++ >= 60)
    {
        with (o38_Mas)
            scrSfx(soundGooperExplode, 50);
        
        for (var i = 0; i < 8; i++)
        {
            var b = instance_create(x, y, o38_Bullet10);
            b.damageValue = 2;
            b.speed = 1;
            b.direction = 45 * i;
            b.sprite_index = s38_Bullet12;
            b.image_speed = 0.2;
            b.depth = depth - 1;
            b.t = 150;
        }
        
        instance_destroy();
    }
}

if (place_meeting(x, y, o38_Acidpit))
{
    instance_destroy();
    exit;
}

if (x < (camera_get_view_x(view_get_camera(0)) - 32) || x > (camera_get_view_x(view_get_camera(0)) + 384 + 32))
    instance_destroy();
