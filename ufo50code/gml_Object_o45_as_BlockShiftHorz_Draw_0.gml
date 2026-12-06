var _y = y;

if (move_max > 5)
    _y = y + scrChoose(2, -2);

if (left_right == 1)
{
    if ((x + (image_xscale * 16)) < camera_get_view_x(view_get_camera(0)) || x > (camera_get_view_x(view_get_camera(0)) + 384) || (y + (image_yscale * 16)) < camera_get_view_y(view_get_camera(0)) || y > (camera_get_view_y(view_get_camera(0)) + 216))
        exit;
    
    var _width = image_xscale - ((xstart - x) / 16);
    var _sidepos = x + (xstart - x);
    var _draw_start = abs(x - (xstart - (left_right * 16 * image_xscale))) > 8;
    
    if (!_draw_start)
        exit;
    
    var _draw_fin = x == to_x;
    draw_sprite_ext(s45_as_moving_block_top, -1, _sidepos, _y, _width, 1, 0, c_white, 1);
    
    if (_draw_fin)
        draw_sprite_ext(s45_as_moving_block_lside, -1, x, _y, 1, image_yscale, 0, c_white, 1);
    
    draw_sprite_ext(s45_as_moving_block_rside, -1, (x + (image_xscale * 16)) - 16, _y, 1, image_yscale, 0, c_white, 1);
    draw_sprite_ext(s45_as_moving_block_bot, -1, _sidepos, (_y + (image_yscale * 16)) - 16, _width, 1, 0, c_white, 1);
    
    if (_draw_fin)
        draw_sprite(s45_as_moving_block_toplcorner, -1, x, _y);
    
    draw_sprite(s45_as_moving_block_toprcorner, -1, (x + (image_xscale * 16)) - 16, _y);
    
    if (_draw_fin)
        draw_sprite(s45_as_moving_block_botlcorner, -1, x, (_y + (image_yscale * 16)) - 16);
    
    draw_sprite(s45_as_moving_block_botrcorner, -1, (x + (image_xscale * 16)) - 16, (_y + (image_yscale * 16)) - 16);
}
else
{
    if ((x - (image_xscale * 16)) > (camera_get_view_x(view_get_camera(0)) + 384) || x < camera_get_view_x(view_get_camera(0)) || (y - (image_yscale * 16)) > (camera_get_view_y(view_get_camera(0)) + 216) || y < camera_get_view_y(view_get_camera(0)))
        exit;
    
    var _width = image_xscale - ((x - xstart) / 16);
    var _draw_start = abs(x - (xstart - (left_right * 16 * image_xscale))) > 8;
    
    if (!_draw_start)
        exit;
    
    var _draw_fin = x == to_x;
    draw_sprite_ext(s45_as_moving_block_top, -1, x - (image_xscale * 16), _y - (image_yscale * 16), _width, 1, 0, c_white, 1);
    draw_sprite_ext(s45_as_moving_block_lside, -1, x - (image_xscale * 16), _y - (image_yscale * 16), 1, image_yscale, 0, c_white, 1);
    
    if (_draw_fin)
        draw_sprite_ext(s45_as_moving_block_rside, -1, x - 16, _y - (image_yscale * 16), 1, image_yscale, 0, c_white, 1);
    
    draw_sprite_ext(s45_as_moving_block_bot, -1, x - (image_xscale * 16), _y - 16, _width, 1, 0, c_white, 1);
    draw_sprite(s45_as_moving_block_toplcorner, -1, x - (image_xscale * 16), _y - (image_yscale * 16));
    
    if (_draw_fin)
        draw_sprite(s45_as_moving_block_toprcorner, -1, x - 16, _y - (image_yscale * 16));
    
    draw_sprite(s45_as_moving_block_botlcorner, -1, x - (image_xscale * 16), _y - 16);
    
    if (_draw_fin)
        draw_sprite(s45_as_moving_block_botrcorner, -1, x - 16, _y - 16);
}
