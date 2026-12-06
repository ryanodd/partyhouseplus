sprite_index = s32_GarlicGangCar;
var xp = x;
var yp = y;
draw_sprite(sprite_index, image_index, x, y - zHeight);
draw_sprite(sprite_index, image_index, xp - room_width, yp - zHeight);
draw_sprite(sprite_index, image_index, xp + room_width, yp - zHeight);
draw_sprite(sprite_index, image_index, xp, yp - room_height - zHeight);
draw_sprite(sprite_index, image_index, xp, (yp + room_height) - zHeight);

if (shotCount > thugTimer)
{
    var _aimdir;
    
    if (instance_exists(target))
    {
        _aimdir = round(point_direction(x, y, target.x, target.y) / 22.5) * 22.5;
    }
    else
    {
        _aimdir = round(current_time / 10 / 22.5) * 22.5;
        target = -4;
    }
    
    draw_line_width_color(round(x), round(y) - 3 - zHeight, round(x) + lengthdir_x(8, _aimdir), ((round(y) - 3) + lengthdir_y(8, _aimdir)) - zHeight, 2, c_black, c_black);
    draw_line_width_color(round(x) + lengthdir_x(4, _aimdir), ((round(y) - 4) + lengthdir_y(4, _aimdir)) - zHeight, round(x) + lengthdir_x(8, _aimdir), ((round(y) - 4) + lengthdir_y(8, _aimdir)) - zHeight, 2, global.palette[9], global.palette[9]);
    draw_sprite_ext(s32_GarlicGangster, round(_aimdir / 90), x, y - clamp((shotCount - thugTimer) * 0.5, 0, 2) - 1 - zHeight, 1, 1, 0, c_black, 1);
    draw_sprite(s32_GarlicGangster, round(_aimdir / 90), x, y - clamp(((shotCount - thugTimer) * 0.5) - zHeight, 0, 2));
}
