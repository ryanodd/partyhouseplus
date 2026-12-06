if (state == 50)
{
    if ((t % 10) < 5)
        draw_sprite(s28_PowerupSpawn, 0, x, y);
}
else
{
    draw_self();
}
