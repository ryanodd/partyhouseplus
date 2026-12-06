if (o45__Game.modeTransition != 0)
    exit;

if ((blinkCount % 4) >= 2)
    exit;

var RESCUE = o45_rescueController;
var _mox = camera_get_view_x(view_get_camera(0)) + (4.5 * TILE_SIZE);
var _moy = camera_get_view_y(view_get_camera(0));

if (asleep > 0 && ((current_time div 50) % 20) < 10 && hp > 0)
    draw_sprite_ext(sprite_index, RESCUE.SPRITE_RESCUE_ZZZ + min(asleep, 3), _mox + (lerp(xprevious, x, 0.5) * TILE_SIZE) + (TILE_SIZE * 0.5) + xoffset, ((_moy + (lerp(yprevious, y, 0.5) * TILE_SIZE)) - 4) + yoffset, image_xscale, 1, 0, c_white, 1);
else
    draw_sprite_ext(sprite_index, ceil(image_index), _mox + (lerp(xprevious, x, 0.5) * TILE_SIZE) + (TILE_SIZE * 0.5) + xoffset, (((_moy + (lerp(yprevious, y, 0.5) * TILE_SIZE)) - 4) + yoffset) - (intro * 2), image_xscale, 1, 0, c_white, 1);

if (type == UnknownEnum.Value_1 || type == UnknownEnum.Value_9)
{
    yoffset = lengthdir_y(2, current_time * 0.1);
    xoffset = 0;
}

if (type == UnknownEnum.Value_10)
{
    if (image_index > (RESCUE.SPRITE_RESCUE_MINIGUNNER + 0.1) && (specialFrame % 6) < 3)
        draw_sprite_ext(sprite_index, 40, _mox + (lerp(xprevious, x, 0.5) * TILE_SIZE) + (TILE_SIZE * 0.5) + xoffset, (((_moy + (lerp(yprevious, y, 0.5) * TILE_SIZE)) - 4) + yoffset) - (intro * 2), image_xscale, 1, 0, c_white, 1);
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_9 = 9,
    Value_10
}
