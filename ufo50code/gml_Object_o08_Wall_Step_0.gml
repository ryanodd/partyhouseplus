if (instance_exists(o08_Ufo))
{
    var dist = point_distance(x + 8, y + 8, oPlayer.x, oPlayer.y);
    
    if (dist > 64)
    {
        v = 0;
    }
    else
    {
        if (dist < 40)
            v = 2;
        else
            v = 1;
        
        scr08_perspective();
    }
}
else
{
    v = 0;
}

if (t++ >= 3)
    t = 0;
