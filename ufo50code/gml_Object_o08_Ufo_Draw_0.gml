if (godmode)
    draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 48, "GOD MODE");

if (state == 0)
{
    if (fire2)
    {
        var _x = xRel + (xBeam * 2);
        var _y = yRel + (yBeam * 2);
        draw_sprite(s08_UfoAim, 0, _x, _y);
    }
    
    if (invincible > 0 && global.halfTime)
        exit;
    
    draw_sprite(sprite_index, image_index, xRel, yRel);
    exit;
}

if (state == 11)
{
    if (global.halfTime)
        exit;
    
    draw_sprite(sprite_index, 4, xRel, yRel + ySpawn);
    exit;
}
