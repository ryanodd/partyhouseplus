scr48_SetDepth(100);

if ((timer % 6) == 0)
    imageAngle += 90;

timer++;

if (timer >= 30 && damage == 0)
    instance_destroy();

if (x <= (camera_get_view_x(view_get_camera(0)) + o48_Game.BORDER_LEFT) || x >= ((camera_get_view_x(view_get_camera(0)) + 384) - o48_Game.BORDER_RIGHT) || y <= (camera_get_view_y(view_get_camera(0)) + o48_Game.BORDER_TOP) || y >= ((camera_get_view_y(view_get_camera(0)) + 216) - o48_Game.BORDER_BOTTOM))
{
    instance_destroy();
    exit;
}
