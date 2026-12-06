if ((x > camera_get_view_x(view_get_camera(0)) && x < (camera_get_view_x(view_get_camera(0)) + 384) && y > camera_get_view_y(view_get_camera(0)) && y < (camera_get_view_y(view_get_camera(0)) + 216)) && hp > 0 && sleepCount == 0 && mode != 10)
{
    for (var _i = -1; _i < 2; _i++)
    {
        if (!place_meeting(x + lengthdir_x(12 * _i, direction + 90) + lengthdir_x(16 * abs(_i), direction), y + lengthdir_y(12 * _i, direction + 90) + lengthdir_y(16 * abs(_i), direction), obj_floor) && !place_meeting(x + lengthdir_x(12 * _i, direction + 90), y + lengthdir_y(12 * _i, direction + 90), obj_floor))
        {
            with (scrCreateBullet(o45_guin_EnemyVision, x + lengthdir_x(12 * _i, direction + 90) + lengthdir_x(16 * abs(_i), direction), y + lengthdir_y(12 * _i, direction + 90) + lengthdir_y(16 * abs(_i), direction), direction, -1, -1, 16))
                owner = other.id;
        }
    }
}

alarm[1] = floor(spotTime * 0.5);
