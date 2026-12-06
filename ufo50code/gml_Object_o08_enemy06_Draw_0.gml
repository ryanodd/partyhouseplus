event_inherited();

if (state < 3)
{
    var iimg = floor(tWarn / 5);
    
    if (direction == 180)
    {
        if (xP > (camera_get_view_x(view_get_camera(0)) + 384 + 16))
            draw_sprite(s08_Warn, iimg, camera_get_view_x(view_get_camera(0)) + 368, yP);
    }
    else if (direction == 0)
    {
        if (xP < (camera_get_view_x(view_get_camera(0)) - 16))
            draw_sprite_ext(s08_Warn, iimg, camera_get_view_x(view_get_camera(0)) + 16, yP, 1, 1, 180, c_white, 1);
    }
}

if (state == 1)
{
    if (global.halfTime)
        draw_sprite(sWCircle, 3, xP + lengthdir_x(32, direction), yP);
}
