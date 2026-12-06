if (trail)
{
    for (var i = 5; i > 0; i--)
    {
        if (state > 0 || (i % 2) == (t % 2))
            draw_sprite(s17_EnemyShotHoming, i, round(xTrail[i * 2]), round(yTrail[i * 2]));
    }
}

draw_sprite(sprite_index, image_index, round(x), round(y));
