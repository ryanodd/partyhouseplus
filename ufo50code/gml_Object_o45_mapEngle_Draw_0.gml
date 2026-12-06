if (!o45__Game.missionStatus.engle.captured && o45__Game.currWorld == 0)
{
    if ((o45__Game.sel == 1 && (o45__Game.substate == 1000 || o45__Game.substate == 1201 || o45__Game.substate == 1202 || o45__Game.substate == 1203)) || (o45__Game.substate == 1503 && o45__Game.charSelected == 1))
    {
        draw_sprite(s45_MapRoom_Characters, 5, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)));
        draw_self();
    }
    else
    {
        draw_sprite(s45_MapRoom_Characters, 4, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)));
    }
}
