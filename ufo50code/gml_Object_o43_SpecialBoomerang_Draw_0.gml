if (tInvisible)
    exit;

if (drawTrail)
{
    if ((timer % 6) < 3)
    {
        for (var i = 1; i < 3; i++)
        {
            var ii = i * 3;
            draw_sprite_ext(sprite_index, image_index, xTrail[ii], yTrail[ii] - zHeight, 1, 1, iTrail[ii], c_white, 1);
        }
    }
}

event_inherited();
