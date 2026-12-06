if (shotCount < 20)
{
    var _l = 8 * (1 - (shotCount / 20));
    var _dir = image_angle + 90;
    draw_sprite(s10_eShotSmall, shotCount / 2, x + lengthdir_x(_l, _dir), y + lengthdir_y(_l, _dir));
}

event_inherited();
