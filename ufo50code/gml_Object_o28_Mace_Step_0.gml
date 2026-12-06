if (!instance_exists(dad))
    instance_destroy();

var ufo = instance_place(x, y, oUFO);

if (ufo)
{
    if (dad != -1 && ufo != dad)
    {
        with (ufo)
        {
            xSpeed *= 0.7;
            ySpeed *= 0.7;
            scr28_Damage();
        }
    }
}

if (mode == 1)
{
    t++;
    
    if ((t % 8) == 0)
        y++;
    
    if (t >= 240)
        instance_destroy();
}
