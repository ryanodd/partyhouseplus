for (var i = 0; i < 4; i++)
{
    var xx = round(x + lengthdir_x(siz[i], dir[i]));
    var yy = round(y + lengthdir_y(siz[i], dir[i]));
    draw_sprite(sprite_index, image_index, xx, yy);
}
