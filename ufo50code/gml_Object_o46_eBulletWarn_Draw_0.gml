var m = 1;

if ((t % 2) == 0)
    m = 0;

for (var i = m; i < 4; i += 2)
{
    var xx = round(x + lengthdir_x(6 * t, 45 + (i * 90)));
    var yy = round(y + lengthdir_y(6 * t, 45 + (i * 90)));
    draw_sprite_ext(sprite_index, image_index, xx, yy, 1, 1, 90 * i, c_white, 1);
}
