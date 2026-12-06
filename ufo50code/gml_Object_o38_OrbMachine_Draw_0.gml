if (state >= 10)
{
    draw_clear_alpha(c_black, 1);
    
    if (state == 11 || state == 12 || state == 13)
    {
        draw_sprite(s38_Cuts, 0, camera_get_view_x(view_get_camera(0)) + 48, camera_get_view_y(view_get_camera(0)) + 48);
        
        for (var i = 0; i < lights; i++)
        {
            if (state == 11 || i < (lights - 1) || (state == 12 && i == (lights - 1) && (t % 5) >= 2))
                draw_sprite(s38_CutsLight, 0, camera_get_view_x(view_get_camera(0)) + xLight[i], camera_get_view_y(view_get_camera(0)) + yLight[i]);
        }
    }
    else if (state == 14)
    {
        draw_sprite(s38_Cuts, 1, camera_get_view_x(view_get_camera(0)) + 48, camera_get_view_y(view_get_camera(0)) + 48);
    }
    else if (state == 21)
    {
        draw_sprite(s38_Cuts, 2, camera_get_view_x(view_get_camera(0)) + 48, camera_get_view_y(view_get_camera(0)) + 48);
    }
    else if (state == 22)
    {
        draw_sprite(s38_Cuts, 3, camera_get_view_x(view_get_camera(0)) + 48, camera_get_view_y(view_get_camera(0)) + 48);
    }
    else if (state == 23)
    {
        draw_sprite(s38_Cuts, 4, camera_get_view_x(view_get_camera(0)) + 48, camera_get_view_y(view_get_camera(0)) + 48);
    }
    
    exit;
}

draw_sprite(sprite_index, 2, xx, yy - 32);
draw_sprite(sprite_index, 2, xx, yy + 48);

if (state == 0)
{
    event_inherited();
}
else if (state == 1)
{
    for (var i = 0; i < 16; i++)
    {
        if (t < 90 || ((t + i) % 3) == 0)
            draw_sprite(s38_OrbShard, iShard[i], round(xShard[i]), round(yShard[i]));
    }
}

if (state > 0)
    draw_sprite_ext(pls, pli, plx, ply, plf, 1, 0, c_white, 1);
