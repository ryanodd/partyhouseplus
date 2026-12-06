draw_self();

if (state == 1 && global.halfTime)
{
    draw_sprite(sprite_index, 1, x, y - 64);
    draw_sprite(sprite_index, 2, x, y - 16);
}
