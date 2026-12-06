if (!init)
{
    init = true;
    var enemy = instance_place(x, y, oEnemy);
    
    if (instance_exists(enemy))
    {
        with (oEnemy)
        {
            if (place_meeting(x, y, other))
            {
                if (invincible == 0)
                    scr31_eDamage(3);
            }
        }
    }
}

if (t < 1)
{
    t++;
}
else
{
    t = 0;
    
    if (step < 6)
        step++;
    else
        instance_destroy();
}
