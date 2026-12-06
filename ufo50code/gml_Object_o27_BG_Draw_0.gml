var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));
var _rank = o27__Game.rank;

if (global.language == global.LANG_JAPANESE)
{
    draw_sprite(s27_bgSideJP, _rank * 2, _xv, _yv);
    draw_sprite(s27_bgSideJP, (_rank * 2) + 1, (_xv + 384) - 96, _yv);
}
else
{
    draw_sprite(s27_bgSide, _rank * 2, _xv, _yv);
    draw_sprite(s27_bgSide, (_rank * 2) + 1, (_xv + 384) - 96, _yv);
}

draw_sprite(s27_bgTop, _rank, _xv + 96, _yv);
