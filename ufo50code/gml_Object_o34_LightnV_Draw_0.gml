if (state == 1)
{
    draw_self();
}
else if (instance_exists(o34_Mas))
{
    if (o34_Mas.tLightning == 110)
        draw_sprite(sprite_index, 0, x, yy);
}
