var viewx = camera_get_view_x(view_get_camera(0));
var viewy = camera_get_view_y(view_get_camera(0));

with (o48_Game)
{
    if (state == STATE_SCROLL)
    {
        draw_sprite(s48_HUD, 1, viewx, viewy);
    }
    else if (state == STATE_INTRO || state == STATE_PLAY || state == STATE_MESSAGE || state == STATE_INTRO || state == STATE_ENDING || state == STATE_GAME_OVER)
    {
        if (array_length(theme) > 0 && instance_exists(theme[pX][pY]))
            draw_sprite(s48_HUD, theme[pX][pY].floors + 2, viewx, viewy);
    }
}
