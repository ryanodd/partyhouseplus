sine += 5;

if (sine >= 360)
    sine -= 360;

z += (sin(degtorad(sine)) * 0.2);

if (state == 0)
{
    if (t++ == 1)
    {
        t = 0;
        x += lengthdir_x(2, dir);
        y += lengthdir_y(2, dir);
    }
    
    if (!turn)
    {
        if ((x % 16) == 0 && (y % 16) == 0)
        {
            if (x >= 0 && x <= 96 && y >= 0 && y <= 192)
            {
                if (scrIRandomRange(0, 15) == 0)
                {
                    t = 0;
                    turn = true;
                    state = 1;
                }
            }
        }
    }
}
else if (state == 1)
{
    if (t++ == 60)
    {
        t = 0;
        
        if (dir == 0 || dir == 180)
            dir = 270;
        else
            dir = scrChoose(0, 180);
        
        state = 0;
    }
}

if (place_meeting(x, y, o31_mgFloor))
    helper = false;
else
    helper = true;

if (dir == 0)
{
    if (x > 256)
        instance_destroy();
}
else if (dir == 180)
{
    if (x < -256)
        instance_destroy();
}
else if (dir == 270)
{
    if (y > 384)
        instance_destroy();
}

depth = 100 - (x / 16) - ((y / 16) * 10);
