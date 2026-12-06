if (flicker > 0)
{
    flicker--;
    exit;
}

draw_self();

if (flammable > 0)
{
    gpu_set_fog(true, c_black, 0, 0);
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_black, 0.5);
    gpu_set_fog(false, c_black, 0, 0);
}

if (hp < maxHP)
{
    var _yBar;
    
    if (!flying)
        _yBar = y - 10;
    else
        _yBar = y - 16;
    
    var _c = global.palette[9];
    draw_line_color(x - 8 - 1, _yBar, (x + 8) - 1, _yBar, _c, _c);
    _c = global.palette[3];
    draw_line_color(x - 8 - 1, _yBar, (x - 8 - 1) + floor(16 * (hp / maxHP)), _yBar, _c, _c);
}

if (false && o44__Game.debugDispOn)
{
    draw_text(x, y, string(speed));
    draw_text(x, y - 8, string(x) + "," + string(y));
}
