if (state == 0)
{
    if (camera_get_view_y(view_get_camera(0)) == y)
        state = 1;
}
else if (state == 1)
{
    t = ++t % 60;
    
    if (t == 0)
        state = 2;
}
else if (state == 2)
{
    if (!instance_exists(o31_Mas))
        exit;
    
    if (num == 0)
    {
        if (instance_number(o31_eSniper) == 0)
        {
            cameraModeSet = UnknownEnum.Value_3;
            state = 3;
        }
    }
    else if (num == 1)
    {
        if (!collision_rectangle(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 324, camera_get_view_y(view_get_camera(0)) + 216, o31_BossWarp, 0, 0) && instance_number(o31_eTank) == 0 && instance_number(o31_BossDie) == 0 && instance_number(o31_CardSpawner) == 0)
        {
            cameraModeSet = UnknownEnum.Value_1;
            state = 3;
        }
    }
    else if (num == 2)
    {
        if (instance_number(o31_eNecrom) == 0 && instance_number(o31_BossDie) == 0 && instance_number(o31_CardSpawner) == 0)
        {
            cameraModeSet = UnknownEnum.Value_1;
            state = 3;
        }
    }
    else if (num == 3)
    {
        if (instance_number(o31_eGryb) == 0 && instance_number(o31_BossDie) == 0 && instance_number(o31_CardSpawner) == 0)
        {
            cameraModeSet = UnknownEnum.Value_3;
            state = 3;
        }
    }
    else if (num == 4)
    {
        if (instance_number(o31_ePlo) == 0 && instance_number(o31_BossDie) == 0 && instance_number(o31_CardSpawner) == 0)
        {
            cameraModeSet = UnknownEnum.Value_2;
            state = 3;
        }
    }
}
else if (state == 3)
{
    if (t++ >= 60)
    {
        with (o31_Mas)
        {
            cameraMode = other.cameraModeSet;
            cameraModePrevious = cameraMode;
        }
        
        instance_destroy();
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3
}
