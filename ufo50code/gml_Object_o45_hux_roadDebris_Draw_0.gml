if (((current_time div 20) % 2) == 0)
    draw_sprite(s45_Shadow, 0, x, y);

draw_sprite_ext(sprite_index, image_index, x, y - z, 1, 1, image_angle, c_white, 1);

if (x < (camera_get_view_x(view_get_camera(0)) + 384))
    exit;

var _y = y;

with (o45_hux_roadDebris)
{
    if (id != other.id)
    {
        if (x < (camera_get_view_x(view_get_camera(0)) + 384))
            exit;
        
        _y += y;
    }
}

_y /= max(1, instance_number(o45_hux_roadDebris));

if (((o45__Game.timer div 8) % 2) == 0)
    draw_sprite(s45_as_WreckingBallWarning, 0, (camera_get_view_x(view_get_camera(0)) + 384) - 16, _y);
else
    scrSpriteColored(s45_as_WreckingBallWarning, 0, (camera_get_view_x(view_get_camera(0)) + 384) - 16, _y, 1, 1, global.palette[2]);
