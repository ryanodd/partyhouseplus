xx += xsp;
x = ceil(xx);

if (state == 0)
{
    if (t++ >= 20)
    {
        t = 0;
        
        if (scrIRandomRange(0, 3) == 0)
        {
            ysp = scrChoose(-2, -4);
            sprite_index = s24_eLordSpawnJump;
            image_index = 0;
            image_speed = 0;
            state++;
        }
    }
}
else if (state == 1)
{
    ysp += 0.1;
    yy += ysp;
    y = floor(yy);
    
    if (y >= yGround)
    {
        y = yGround;
        yy = y;
        sprite_index = s24_eLordSpawn;
        image_index = 0;
        image_speed = 1/3;
        state = 0;
    }
}

if (x < (camera_get_view_x(view_get_camera(0)) + 8))
    instance_destroy();
