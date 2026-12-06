function scr39_DrawJournalText(arg0)
{
    if (global.language == global.LANG_JAPANESE)
    {
        scrSetFont(global.fontKanji12);
        draw_text(camera_get_view_x(view_get_camera(0)) + 16, (camera_get_view_y(view_get_camera(0)) + 28) - 1, scrString("journal" + string(arg0) + "_date"));
        
        if (arg0 > 0 && arg0 <= 13)
        {
            var strArr = scrStringSplit("journal" + string(arg0), 29, 9);
            
            for (var n = 0; n < 9; n++)
                draw_text(camera_get_view_x(view_get_camera(0)) + 16, (camera_get_view_y(view_get_camera(0)) + 60 + (n * 16)) - 1, strArr[n]);
        }
        else
        {
            for (var n = 0; n < 9; n++)
                draw_text(camera_get_view_x(view_get_camera(0)) + 16, (camera_get_view_y(view_get_camera(0)) + 60 + (16 * n)) - 1, scrString("journal" + string(arg0) + "_" + string(n + 1)));
        }
        
        scrSetFont(global.fontHandwriting);
    }
    else
    {
        draw_text(camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + 32, scrString("journal" + string(arg0) + "_date"));
        
        if (arg0 > 0 && arg0 <= 13)
        {
            var strArr = scrStringSplit("journal" + string(arg0), 44, 9);
            
            for (var n = 0; n < 9; n++)
                draw_text(camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + 64 + (n * 16), strArr[n]);
        }
        else
        {
            for (var n = 0; n < 9; n++)
                draw_text(camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + 64 + (16 * n), scrString("journal" + string(arg0) + "_" + string(n + 1)));
        }
    }
}
