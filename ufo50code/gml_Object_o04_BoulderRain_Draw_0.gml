draw_self();

if (timer)
{
    for (var i = 0; i < instance_number(o04__Land); i++)
    {
        var lnd = instance_find(o04__Land, i);
        
        if (ver(lnd))
        {
            if (lnd.object_index == o04_LandSwampDried || lnd.object_index == o04_LandSwamp)
                draw_sprite(s04_RainFX, floor(timer / 8) % 3, lnd.x, lnd.y);
        }
    }
}
