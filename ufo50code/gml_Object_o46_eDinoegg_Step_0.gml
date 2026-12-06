event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (state == 0)
{
    ysp += 0.03;
    y += ysp;
    
    if (ysp >= 0.5)
    {
        var pp = scr46_ClosestPlayer(x, y);
        
        if (verify(pp))
        {
            direction = point_direction(x, y, pp.x, pp.y);
            direction = round(direction / 10) * 10;
        }
        else
        {
            direction = 180 + (scrIRandomRange(-4, 4) * 10);
        }
        
        ysp = 0.5;
        state++;
    }
}
else if (state == 1)
{
    if (ysp > 0.1)
    {
        ysp *= 0.97;
        y += ysp;
    }
    
    if (speed < 3)
        speed = min(speed + 0.025, 3);
}

if (place_meeting(x, y, oBlockPar))
{
    worth = 0;
    soft = true;
    scr46_eDamage(99, 0);
}
