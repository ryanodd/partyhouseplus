if (!init)
{
    init = true;
    var enemy = instance_place(x, y, oEnemy);
    
    if (enemy)
    {
        with (enemy)
            scr16_eDamage(3);
    }
}

if (t++ == 2)
{
    t = 0;
    image_index++;
    
    if (step++ == 2)
        instance_destroy();
}
