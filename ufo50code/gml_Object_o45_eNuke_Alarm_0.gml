var _n = 64;

if (y < (camera_get_view_y(view_get_camera(0)) + 108))
    _n = 192;

var _mo = scrChoose(1, 2);

if (state == 4)
{
    alarm[0] = 320;
    exit;
}

for (var _i = 0; _i < 3; _i++)
{
    with (instance_create(camera_get_view_x(view_camera[0]) + 384 + 32 + (64 * _i), camera_get_view_y(view_camera[0]) + _n, o45_eDrone))
    {
        mode = _mo;
        worth = 0;
        other.droneCount++;
        
        if ((other.droneCount % 4) == 0)
            sprite_index = s45_eDroneRed;
        
        if (other.droneCount > 13)
            other.droneCount = 0;
    }
}

alarm[0] = 640;
