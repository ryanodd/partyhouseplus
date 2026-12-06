function scr45_UIStageOctavio(arg0)
{
    if (verify(oTextBox))
        exit;
    
    if (!verify(o45__pAsimov))
        exit;
    
    if (modeTransition != 0)
        exit;
    
    with (o45__pAsimov)
    {
        if (place_meeting(x, y, o45_as_ElevatorDoor) && instance_place(x, y, o45_as_ElevatorDoor).image_index == 3)
            exit;
    }
    
    if (o45__pAsimov.aes_intro >= 60 && o45__pAsimov.in_cutscene < 1)
    {
        draw_sprite(s45_OwlPortraits, state - 1, camera_get_view_x(view_get_camera(0)) + 8, camera_get_view_y(view_get_camera(0)) + 8);
        
        for (var i = 0; i < hpMax; i++)
        {
            if (i >= hp)
                draw_sprite(s45_hpMark, 1, camera_get_view_x(view_get_camera(0)) + 32 + (i * 8), camera_get_view_y(view_get_camera(0)) + 8);
            else
                draw_sprite(s45_hpMark, 0, camera_get_view_x(view_get_camera(0)) + 32 + (i * 8), camera_get_view_y(view_get_camera(0)) + 8);
        }
        
        for (var i = 0; i < min(o45__pAsimov.recoveries + recoveriesExtra, 5); i++)
        {
            if (i < o45__pAsimov.recoveries)
                draw_sprite(s45_OwlMedal, 0, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + 32 + (i * 8));
            else
                draw_sprite(s45_OwlMedal, 1, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + 32 + (i * 8));
        }
        
        if ((o45__pAsimov.recoveries + recoveriesExtra) > 5)
        {
            scrSetFont(global.fontDefault);
            draw_set_halign(fa_right);
            draw_text(camera_get_view_x(view_get_camera(0)) + 24, camera_get_view_y(view_get_camera(0)) + 32 + 40, string("+{0}", (o45__pAsimov.recoveries + recoveriesExtra) - 5));
        }
        
        scrSetFont(global.fontTall);
        draw_set_halign(fa_right);
        draw_text((camera_get_view_x(view_get_camera(0)) + 384) - 8, camera_get_view_y(view_get_camera(0)) + 8, string_replace_all(string_format(arg0, 4, 0), " ", "0"));
        draw_set_halign(fa_left);
        scrSetFont(global.fontDefault);
    }
}
