with (o45__Game)
{
    if (modeTransition != 0)
        exit;
}

if (blinkToggle)
    draw_sprite_ext(sprite_index, image_index, x, y, xscale, image_yscale, image_angle, image_blend, image_alpha);

if (hp > 0 && ((x < (camera_get_view_x(view_get_camera(0)) + 16) && hspd > 0) || (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 16) && hspd < 0)))
{
    if (((miscCount div 8) % 2) == 0)
        draw_sprite(s45_as_WreckingBallWarning, 0, clamp(x, camera_get_view_x(view_get_camera(0)) + 16, (camera_get_view_x(view_get_camera(0)) + 384) - 16), camera_get_view_y(view_get_camera(0)) + 108);
    else
        scrSpriteColored(s45_as_WreckingBallWarning, 0, clamp(x, camera_get_view_x(view_get_camera(0)) + 16, (camera_get_view_x(view_get_camera(0)) + 384) - 16), camera_get_view_y(view_get_camera(0)) + 108, 1, 1, global.palette[2]);
}
