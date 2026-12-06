if (!verify(o48_Game))
    exit;

if (disabled)
    exit;

event_inherited();

if (distanceTraveled >= shootDistance)
{
    scrFX(s48_EnemyDieSmall, 0.3, x, y);
    instance_destroy();
}

var hitWall = instance_place(x, y, o48__Obstacle);

if (verify(hitWall))
{
    scrFX(s48_EnemyDieSmall, 0.3, x, y);
    instance_destroy();
}

if (x <= (camera_get_view_x(view_get_camera(0)) + o48_Game.BORDER_LEFT) || x >= ((camera_get_view_x(view_get_camera(0)) + 384) - o48_Game.BORDER_RIGHT) || y <= (camera_get_view_y(view_get_camera(0)) + o48_Game.BORDER_TOP) || y >= ((camera_get_view_y(view_get_camera(0)) + 216) - o48_Game.BORDER_BOTTOM))
{
    instance_destroy();
    exit;
}
