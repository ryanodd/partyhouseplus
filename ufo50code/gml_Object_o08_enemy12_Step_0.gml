if (drawdly)
    drawdly = false;

if (state == 0)
{
    if (t++ == 60)
    {
        t = 0;
        x = xWarp;
        y = yWarp;
        
        if (instance_exists(oPlayer))
        {
            rot = point_direction(oPlayer.x, oPlayer.y, x, y);
            rot = scrQuantize(rot, 45);
        }
        
        with (warn)
            instance_destroy();
        
        xsp = 0.5;
        ysp = 0.5;
        acc = 0.025;
        msp = 1;
        state++;
    }
}
else if (state == 1)
{
    rot = scrWrap(rot - 1, 360);
    
    if (verify(oPlayer))
    {
        xAim = oPlayer.x + lengthdir_x(48, rot);
        yAim = oPlayer.y + lengthdir_y(48, rot);
    }
    
    if (x < xAim)
    {
        if (xsp < msp)
            xsp += acc;
        else
            xsp = msp;
    }
    else if (x > xAim)
    {
        if (xsp > -msp)
            xsp -= acc;
        else
            xsp = -msp;
    }
    
    if (y < yAim)
    {
        if (ysp < msp)
            ysp += acc;
        else
            ysp = msp;
    }
    else if (y > yAim)
    {
        if (ysp > -msp)
            ysp -= acc;
        else
            ysp = -msp;
    }
    
    x += xsp;
    y += ysp;
    
    if (t++ == 300)
    {
        t = 0;
        state++;
    }
}
else if (state == 2)
{
    xsp += acc;
    ysp += acc;
    x += xsp;
    y += ysp;
}

if (x < -192 || x > (room_width + 192) || y < -128 || y > (room_height + 128))
{
    instance_destroy();
    exit;
}

img += 0.1;
img = scrWrap(img, 2);
event_inherited();
image_index = floor(img);
