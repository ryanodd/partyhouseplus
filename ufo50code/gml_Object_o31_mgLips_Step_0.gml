if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        var p = collision_line(x + 8, y - 32, x + 8, y + 47, oPlayer, 0, 0);
        
        if (!p)
            p = collision_line(x - 32, y + 8, x + 47, y + 8, oPlayer, 0, 0);
        
        if (!p)
            p = collision_rectangle(x - 16, y - 16, x + 31, y + 31, oPlayer, 0, 0);
        
        if (p)
        {
            if (p.state == 0)
            {
                visible = 1;
                image_index = 0;
                state++;
            }
        }
    }
}
else if (state == 1)
{
    if (t++ == 10)
    {
        t = 0;
        image_index++;
        dealDamage = true;
        state++;
    }
}
else if (state == 2)
{
    if (t++ == 10)
    {
        t = 0;
        
        if (image_index == 1)
            image_index = 2;
        else
            image_index = 1;
        
        if (step++ == 15)
        {
            t = 0;
            image_index = 0;
            image_speed = 0;
            dealDamage = false;
            state++;
        }
    }
}
else if (state == 3)
{
    if (t++ == 10)
        instance_destroy();
}
