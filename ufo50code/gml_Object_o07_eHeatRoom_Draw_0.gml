var _drawMe = true;

with (o07_eHeatRoom)
{
    if (real(id) < real(other.id))
    {
        _drawMe = false;
        break;
    }
}

if (!_drawMe)
    exit;

if (global.canDoShaders)
{
    if (o07__Game.heatAlpha > 0)
    {
        draw_set_color(merge_color(c_red, c_yellow, 0.6 + (round(lengthdir_x(1, current_time / 5)) / 6)));
        draw_set_alpha((0.19 * round(o07__Game.heatAlpha * 2)) / 2);
        gpu_set_blendmode(bm_add);
        draw_rectangle(0, 0, room_width, room_height, false);
        gpu_set_blendmode(bm_normal);
        draw_set_alpha(1);
    }
}
