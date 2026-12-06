event_inherited();

if (state < 0)
    exit;

if (state == 0)
{
    if (photoed)
        photoed = false;
    
    x = camera_get_view_x(view_get_camera(0)) + xPos;
    sprite_index = s46_CloudDust;
    state++;
}
else if (state == 1)
{
    if (photoed)
        photoed = false;
    
    if (t++ == 90)
    {
        t = 0;
        sprite_index = s46_eSquid;
        image_index = 1;
        image_speed = 0;
        y = 168;
        state++;
    }
}
else if (state == 2)
{
    if (photoed)
        exit;
    
    if (scrIRandomRange(0, 3) != 0 && instance_exists(oPlayer))
    {
        if (x < oPlayer.x)
            face = -1;
        else
            face = 1;
    }
    else
    {
        face = scrChoose(-1, 1);
    }
    
    image_index = 1;
    direction = 90 + (30 * face);
    speed = scrChoose(3, 4);
    state++;
}
else if (state == 3)
{
    if (photoed)
        exit;
    
    if (vspeed < 1.5)
    {
        if (speed < 2)
            image_index = 0;
        
        vspeed += 0.1;
        hspeed *= 0.99;
    }
    else
    {
        speed = 0;
        state = 2;
    }
}
