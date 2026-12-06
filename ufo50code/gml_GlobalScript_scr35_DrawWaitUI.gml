function scr35_DrawWaitUI()
{
    if ((inputDelay > 0 || waitCount == -1 || waitCount >= waitDelay) && !instance_exists(oTextBox))
    {
        scrSetFont(global.fontTall);
        scrDrawTextCentered(inputDelayMessage, camera_get_view_x(view_get_camera(0)), (camera_get_view_y(view_get_camera(0)) + 108) - 12, 8, 384);
        scrSetFont(global.fontDefault);
    }
    else if (gameState == UnknownEnum.Value_2 && spellPosCount == 1)
    {
        draw_line(192 - ((waitCount / waitDelay) * 96), (camera_get_view_y(view_get_camera(0)) + 216) - 26, 192 + ((waitCount / waitDelay) * 96), (camera_get_view_y(view_get_camera(0)) + 216) - 26);
    }
    
    if (descending == 0)
        draw_sprite_ext(s35_WaitClock, 5 - floor(max(0, (turnTickCount % 10) / 10) * 5), 340, 64, 1, 1, 0, merge_color(global.palette[16], global.palette[0], clamp((turnTickCount + 20) / 5, 0, 1)), 1);
}

enum UnknownEnum
{
    Value_2 = 2
}
