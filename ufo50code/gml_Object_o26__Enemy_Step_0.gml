if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 16) && vspeed > 0)
    y = camera_get_view_y(view_get_camera(0)) - 16;

if (y < (camera_get_view_y(view_get_camera(0)) - 16) && vspeed < 0)
    y = camera_get_view_y(view_get_camera(0)) + 216 + 16;

player = instance_nearest(x, y, o26__Player);

if (verify(player))
{
    if (player.dead)
    {
        if (player.otherPlayer != -4)
            player = player.otherPlayer;
    }
}
