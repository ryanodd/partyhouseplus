draw_self();

if (timer && (floor(timer / 8) % 2) == 0)
{
    for (var i = 0; i < instance_number(o04__Land); i++)
    {
        var lnd = instance_find(o04__Land, i);
        
        if (ver(lnd))
        {
            if (lnd.object_index == o04_LandSwamp || lnd.object_index == o04_LandSwampDried)
            {
                gpu_set_fog(true, c_white, 0, 0);
                draw_sprite_ext(lnd.sprite_index, lnd.image_index, lnd.x, lnd.y, 1, 1, 0, c_white, 0.5);
                gpu_set_fog(false, c_white, 0, 0);
            }
        }
    }
}
