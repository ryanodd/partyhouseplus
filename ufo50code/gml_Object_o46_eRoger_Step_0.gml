event_inherited();

if (photoed)
    exit;

if (state == 0)
{
    if (t++ == 40)
    {
        var pp = scr46_RandomPlayer();
        
        if (verify(pp))
            direction = round(point_direction(x, y, pp.x, pp.y) / 10) * 10;
        else
            direction = scrIRandom(35) * 10;
        
        speed = 1;
        state++;
    }
}

if (!scrOnScreenEx(16))
    instance_destroy();
