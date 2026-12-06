if (!o45__Game.missionStatus.guin.captured && o45__Game.currWorld == 0)
{
    if ((o45__Game.sel == 2 && (o45__Game.substate == 1000 || o45__Game.substate == 1301 || o45__Game.substate == 1302 || o45__Game.substate == 1303)) || (o45__Game.substate == 1503 && o45__Game.charSelected == 2))
    {
        draw_sprite(s45_MapRoom_Characters, 3, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)));
        draw_self();
    }
    else
    {
        draw_sprite(s45_MapRoom_Characters, 2, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)));
    }
}
