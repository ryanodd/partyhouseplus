if (verify(oCutsceneControl) && oCutsceneControl.sceneCurr == 2)
{
    var _c = oCutsceneControl;
    draw_text(camera_get_view_x(view_camera[0]) + 120, camera_get_view_y(view_camera[0]) + 112 + 0, string(scrString("cutscene_win_summary_1"), string(_c.score_45[0])));
    draw_text(camera_get_view_x(view_camera[0]) + 120, camera_get_view_y(view_camera[0]) + 112 + 16, string(scrString("cutscene_win_summary_2"), string(_c.score_45[1])));
    draw_text(camera_get_view_x(view_camera[0]) + 120, camera_get_view_y(view_camera[0]) + 112 + 32, string(scrString("cutscene_win_summary_3"), string(_c.score_45[2])));
    draw_text(camera_get_view_x(view_camera[0]) + 120, camera_get_view_y(view_camera[0]) + 112 + 48, string(scrString("cutscene_win_summary_4"), string(_c.score_45[3])));
    draw_text(camera_get_view_x(view_camera[0]) + 120, camera_get_view_y(view_camera[0]) + 112 + 64, string(scrString("cutscene_win_summary_5"), string(_c.score_45[4])));
    draw_text(camera_get_view_x(view_camera[0]) + 120, camera_get_view_y(view_camera[0]) + 112 + 80, string(scrString("cutscene_win_summary_6"), string(_c.score_45[0] + _c.score_45[1] + _c.score_45[2] + _c.score_45[3] + _c.score_45[4])));
}
