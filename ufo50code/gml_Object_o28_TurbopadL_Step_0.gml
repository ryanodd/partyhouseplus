if (active == false)
    exit;

if (t++ == 2)
{
    t = 0;
    
    if (place_meeting(x, y + dir, oBlockPar))
        dir *= -1;
    
    y += dir;
}
