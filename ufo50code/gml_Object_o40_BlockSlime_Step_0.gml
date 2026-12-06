if (state == 0)
{
    t = -delay - 60;
    state = 1;
}
else if (state == 1)
{
    if (t++ >= 120)
    {
        t = 0;
        var b = instance_create(x, y + 16, o40__Projectile);
        b.type = 2;
        b.sprite_index = s40_Slime;
        
        with (o40_Mas)
        {
            if (itemBank[ITEM_UMBRELLA])
            {
                b.dangerous = false;
                b.destroyOnTouch = true;
            }
        }
    }
}
