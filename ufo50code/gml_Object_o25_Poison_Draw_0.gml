draw_self();

for (var i = 0; i < (sprite_height / 16); i++)
{
    draw_sprite(s25_PoisonPuff, animFrame, x, y + (i * 16));
    draw_sprite(s25_PoisonPuff, animFrame, x + sprite_width, y + (i * 16));
}
