var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

with (o32_Powerup)
{
    if (!collected)
    {
        var _y = floor((y - zHeight) + ySin);
        scr32_DrawWrapped(sprite_index, powerupType, x, _y, 1, 1, _xv, _yv);
        var _iBalloon = (powerupType * 4) + imgBalloon;
        scr32_DrawWrapped(s32_PowerupBalloon, _iBalloon, x, _y - 26, 1, 1, _xv, _yv);
    }
}
