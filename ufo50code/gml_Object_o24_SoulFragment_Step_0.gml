if (state == 0)
{
    if (point_distance(x, y, xdest, ydest) > 1)
    {
        x += ((xdest - x) * 0.05);
        y += ((ydest - y) * 0.05);
    }
    else
    {
        x = xdest;
        y = ydest;
        instance_create(x, y, enemyType[enemy]);
        sprite_index = s24_SoulFragment;
        image_speed = 0.25;
        state = 1;
    }
}
else if (state == 2)
{
    if (point_distance(x, y, xstart, ystart) > 1)
    {
        x += ((xstart - x) * 0.2);
        y += ((ystart - y) * 0.2);
    }
    else
    {
        with (o24_Player)
        {
            soulFragmentCount--;
            
            repeat (3)
            {
                var _xFx = x + scrIRandomRange(-24, 24);
                var _yFx = y + scrIRandomRange(-16, 8) + 24;
                var fx = scrFX(s24_FxSparkle, 0.25, _xFx, _yFx);
                fx.depth = depth - 1;
            }
        }
        
        instance_destroy();
    }
}
