if (state == 0)
{
    if (tWarn < 7)
        draw_sprite(sprite_index, 2, warnX, yP);
}

if (state < 11)
{
    draw_sprite(sprite_index, image_index, xP, yP);
}
else
{
    if (global.halfTime)
        exit;
    
    var _x = (xP + xWarp) - x;
    var _y = (yP + yWarp) - y;
    draw_sprite(sprite_index, image_index, _x, _y);
}

if (state == 0)
{
    if (direction == 180)
    {
        if (xP > (camera_get_view_x(view_get_camera(0)) + 384 + 16))
            draw_sprite(s08_Warn, global.halfTime, camera_get_view_x(view_get_camera(0)) + 368, yP);
    }
    else if (direction == 0)
    {
        if (xP < (camera_get_view_x(view_get_camera(0)) - 16))
            draw_sprite_ext(s08_Warn, global.halfTime, camera_get_view_x(view_get_camera(0)) + 16, yP, 1, 1, 180, c_white, 1);
    }
}
