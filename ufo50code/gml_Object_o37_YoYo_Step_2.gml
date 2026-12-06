if (t++ >= 6)
{
    t = 0;
    step++;
    
    if (step == 1)
    {
        var hit = instance_create(xHit, yHit, o37_PlayerHit);
        
        if (verify(hit))
            hit.damage = damage;
        
        image_index = 1;
    }
    else if (step == 2)
    {
        image_index = 0;
    }
    else
    {
        instance_destroy();
    }
}

x = o37_Player.x + xDiff;
y = o37_Player.y + yDiff;

if (direction == 180)
    image_xscale = -1;
else if (direction == 90)
    image_yscale = -1;
