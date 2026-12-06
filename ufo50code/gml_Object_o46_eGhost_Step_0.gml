event_inherited();

if (state < 0)
    exit;

if (photoed == true)
    exit;

if (state == 0)
{
    var pp = scr46_ClosestPlayer(x, y);
    
    if (verify(pp))
    {
        if (point_distance(x, y, pp.x, pp.y) < 80)
            state++;
    }
}
else if (state == 1)
{
    if (tFlash == 0)
        tFlash = 1;
    else
        tFlash = 0;
    
    if (t < 30)
    {
        t++;
    }
    else
    {
        var pp = scr46_ClosestPlayer(x, y);
        
        if (verify(pp))
            direction = point_direction(x, y, pp.x, pp.y);
        else
            direction = scrIRandomRange(0, 359);
        
        direction = scrQuantize(direction, 10);
        speed = 1;
        image_speed = 0.1;
        invincible = 0;
        state++;
    }
}
