var _x = x;

if (move_max > 5)
    _x = x + scrChoose(2, -2);

if (up_down == 1)
{
    if ((x + (image_xscale * 16)) < camera_get_view_x(view_get_camera(0)) || x > (camera_get_view_x(view_get_camera(0)) + 384) || (y + (image_yscale * 16)) < camera_get_view_y(view_get_camera(0)) || y > (camera_get_view_y(view_get_camera(0)) + 216))
        exit;
    
    var _height = image_yscale - ((ystart - y) / 16);
    var _sidepos = y + (ystart - y);
    var _draw_start = abs(y - (ystart - (up_down * 16 * image_yscale))) > 8;
    
    if (!_draw_start)
        exit;
    
    var _draw_fin = y == to_y;
    
    if (_draw_fin)
        draw_sprite_ext(s45_as_moving_block_top, -1, x, y, image_xscale, 1, 0, c_white, 1);
    
    draw_sprite_ext(s45_as_moving_block_lside, -1, x, _sidepos, 1, _height, 0, c_white, 1);
    draw_sprite_ext(s45_as_moving_block_rside, -1, (x + (image_xscale * 16)) - 16, _sidepos, 1, _height, 0, c_white, 1);
    draw_sprite_ext(s45_as_moving_block_bot, -1, x, (y + (image_yscale * 16)) - 16, image_xscale, 1, 0, c_white, 1);
    
    if (_draw_fin)
        draw_sprite(s45_as_moving_block_toplcorner, -1, x, y);
    
    if (_draw_fin)
        draw_sprite(s45_as_moving_block_toprcorner, -1, (x + (image_xscale * 16)) - 16, y);
    
    draw_sprite(s45_as_moving_block_botlcorner, -1, x, (y + (image_yscale * 16)) - 16);
    draw_sprite(s45_as_moving_block_botrcorner, -1, (x + (image_xscale * 16)) - 16, (y + (image_yscale * 16)) - 16);
}
else
{
    if ((x - (image_xscale * 16)) > (camera_get_view_x(view_get_camera(0)) + 384) || x < camera_get_view_x(view_get_camera(0)) || (y - (image_yscale * 16)) > (camera_get_view_y(view_get_camera(0)) + 216) || y < camera_get_view_y(view_get_camera(0)))
        exit;
    
    var _height = image_yscale - ((y - ystart) / 16);
    var _draw_start = abs(y - (ystart - (up_down * 16 * image_yscale))) >= 8;
    
    if (!_draw_start)
        exit;
    
    var _draw_fin = y == to_y;
    draw_sprite_ext(s45_as_moving_block_top, -1, x - (image_xscale * 16), y - (image_yscale * 16), image_xscale, 1, 0, c_white, 1);
    draw_sprite_ext(s45_as_moving_block_lside, -1, x - (image_xscale * 16), y - (image_yscale * 16), 1, _height, 0, c_white, 1);
    draw_sprite_ext(s45_as_moving_block_rside, -1, x - 16, y - (image_yscale * 16), 1, _height, 0, c_white, 1);
    
    if (_draw_fin)
        draw_sprite_ext(s45_as_moving_block_bot, -1, x - (image_xscale * 16), y - 16, image_xscale, 1, 0, c_white, 1);
    
    draw_sprite(s45_as_moving_block_toplcorner, -1, x - (image_xscale * 16), y - (image_yscale * 16));
    draw_sprite(s45_as_moving_block_toprcorner, -1, x - 16, y - (image_yscale * 16));
    
    if (_draw_fin)
        draw_sprite(s45_as_moving_block_botlcorner, -1, x - (image_xscale * 16), y - 16);
    
    if (_draw_fin)
        draw_sprite(s45_as_moving_block_botrcorner, -1, x - 16, y - 16);
}

x = xstart;
