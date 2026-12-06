if (state == 0)
{
    draw_self();
    exit;
}

for (var i = 0; i < 2; i++)
{
    for (var j = 0; j < (4 - min(step - i, 4)); j++)
    {
        var ii = 16 * i;
        var jj = 16 * j;
        draw_sprite_part(sprite_index, 0, jj, ii, 16, 16, x + jj, y + ii);
    }
}
