event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (state == 0)
{
    if (scr46_eEnter(dSpeed, 0.9) == 1)
        state = 1;
}
else if (state == 1)
{
    var pp = scr46_ClosestPlayer(x, y);
    
    if (verify(pp))
    {
        if (t < 30)
        {
            t++;
        }
        else
        {
            t = 0;
            
            if (abs(y - pp.y) < 16)
                direction = 180;
            else if (y < pp.y)
                direction = 225;
            else
                direction = 135;
        }
    }
}
