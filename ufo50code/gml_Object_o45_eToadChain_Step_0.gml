if (state == 0)
{
    if ((x < (camera_get_view_x(view_get_camera(0)) + 64) && image_xscale == 1) || (x > (camera_get_view_x(view_get_camera(0)) + 192) && image_xscale == -1))
        state = 1;
}
else if (state == 1)
{
    if (speed > 0)
    {
        speed -= 0.2;
    }
    else
    {
        speed = 0;
        state = 2;
        moveCount = 60 - ((image_xscale == -1) * 30);
    }
}
else if (state == 2)
{
    if (moveCount > 0)
        moveCount -= 1;
    else
        state = 3;
}
else if (state == 3)
{
    if (abs(hspeed) < 16)
        hspeed += (0.5 * image_xscale);
    
    if ((x > xstart && image_xscale == 1) || (x < xstart && image_xscale == -1))
        instance_destroy();
}
else if (state == 4)
{
    if (speed > 4)
        speed -= 0.1;
    
    if (x < (camera_get_view_x(view_get_camera(0)) + 12) && image_xscale == 1)
    {
        x = camera_get_view_x(view_get_camera(0)) + 12;
        state = 5;
    }
}
else if (state == 5)
{
    speed = 0;
    
    if (instance_number(o45_eToadChain) == 1)
    {
        var _v = scrChoose(-32, 32);
        
        with (instance_create(x, o45__pHux.y + _v, o45_eToadChain))
        {
            image_xscale = -1;
            hspeed = 4;
            depth = (o45__pHux.depth + 1) - _v;
            xstart = x - 32;
        }
    }
    
    speed = 0;
    state = 6;
}
else if (state == 6)
{
    if (instance_number(o45_eToadChain) == 1)
        state = 3;
}

with (scrCreateBullet(o45_eBullet, x, y, 90 - (image_xscale * 90), 0, 0, 32))
    visible = false;
