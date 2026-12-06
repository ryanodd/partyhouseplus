if (active)
{
    if ((x % 16) == 0)
    {
        obj = instance_position(x + 8, y + 8, o15_PlatCloud);
        
        if (instance_exists(obj))
        {
            with (obj)
                instance_destroy();
        }
        
        if (!instance_position(x + 8, y + 8, o15__Coin))
        {
            var plat = instance_create(x, y, o15_PlatCloud);
            plat.visible = true;
        }
    }
}
