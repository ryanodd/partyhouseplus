if (!o45__Game.missionStatus.octavio.captured && o45__Game.currWorld == 0)
{
    if ((o45__Game.sel == 0 && (o45__Game.substate == 1000 || o45__Game.substate == 1101 || o45__Game.substate == 1102 || o45__Game.substate == 1103)) || (o45__Game.substate == 1503 && o45__Game.charSelected == 0))
    {
        draw_sprite(s45_MapRoom_Characters, 1, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)));
        draw_self();
    }
    else
    {
        draw_sprite(s45_MapRoom_Characters, 0, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)));
    }
}
