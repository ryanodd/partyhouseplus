event_inherited();

if (instance_exists(o26_BigBall) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y > (camera_get_view_y(view_get_camera(0)) + 312))
    exit;

state = 0;
player = instance_nearest(x, y, o26__Player);

if (instance_exists(player))
{
    if (player.ball != -4)
        state = 1;
}

if (state == 0)
    speed = 0;
else if (state == 1)
    move_towards_point(player.x, player.y, 1);
