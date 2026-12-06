if (state == 10)
{
    x += lengthdir_x(spd, dir);
    y += lengthdir_y(spd, dir);
    var turn = false;
    
    if (dir == 0 && x > 304)
    {
        y += (x - 304);
        x = 304;
        dir = 270;
        turn = true;
    }
    else if (dir == 90 && y < 48)
    {
        x += (48 - y);
        y = 48;
        dir = 0;
        turn = true;
    }
    else if (dir == 180 && x < 64)
    {
        y -= (64 - x);
        x = 64;
        dir = 90;
        turn = true;
    }
    else if (dir == 270 && y > 176)
    {
        x -= (y - 176);
        y = 176;
        dir = 180;
        turn = true;
    }
    
    if (turn && stopTrig)
    {
        with (o31_eZalCoreMas)
            state = 10;
        
        with (o31_eZalCore)
        {
            x = scrQuantize(x, 16);
            y = scrQuantize(y, 16);
            stopTrig = false;
            state = 0;
        }
    }
}
else if (state == 50)
{
    x = lerp(x, 184, 0.02);
    y = lerp(y, 88, 0.02);
    
    if (t++ >= 120)
        instance_destroy();
}

if (type == 2)
{
    tImg = ++tImg % 3;
    
    if (tImg == 0)
        image_index = scrWrapRange(image_index + 1, 2, 4);
}
