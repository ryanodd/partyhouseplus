x = clamp(x, camera_get_view_x(view_get_camera(0)) + 8, (camera_get_view_x(view_get_camera(0)) + 384) - 8);
y = clamp(y, camera_get_view_y(view_get_camera(0)) + 8, (camera_get_view_y(view_get_camera(0)) + 216) - 64);

if (!verify(o45__Game))
    exit;

if (!instance_exists(o45__pEngle) || o45__Game.state != 2)
    exit;

with (o45__pEngle)
{
    if (holdingNade)
        other.sprite_index = s45_pCrosshairNade;
    else
        other.sprite_index = s45_pCrosshair;
}
