function scr35_Init()
{
    scrRandomize(1035);
    global.g35_tx = camera_get_view_x(view_get_camera(0)) + 64;
    global.g35_ty = camera_get_view_y(view_get_camera(0));
    global.totalDeathCount = 0;
    global.totalFightCount = 0;
    global.totalTurnCount = 0;
    global.lowestTurnCount = 0;
    global.deepestFloor = 0;
}
