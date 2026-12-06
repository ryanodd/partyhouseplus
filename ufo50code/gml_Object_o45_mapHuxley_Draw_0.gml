if (!o45__Game.missionStatus.huxley.captured && o45__Game.currWorld == 0)
{
    if ((o45__Game.sel == 3 && (o45__Game.substate == 1000 || o45__Game.substate == 1401 || o45__Game.substate == 1402 || o45__Game.substate == 1403)) || (o45__Game.substate == 1503 && o45__Game.charSelected == 3))
    {
        draw_sprite(s45_MapRoom_Characters, 7, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)));
        draw_self();
    }
    else
    {
        draw_sprite(s45_MapRoom_Characters, 6, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)));
    }
}
